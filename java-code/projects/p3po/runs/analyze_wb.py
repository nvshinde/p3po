import numpy as np
import csv
import sys
import os
import bisect


##################################
# Setup
#

print("NetBench python analysis tool v0.01")

# Usage print
def print_usage():
    print("Usage: python analyze.py /path/to/run/folder")

# Check length of arguments
if len(sys.argv) != 2:
    print("Number of arguments must be exactly two: analyze.py and /path/to/run/folder.")
    print_usage()
    exit()

# Check run folder path given as first argument
run_folder_path = sys.argv[1]
if not os.path.isdir(run_folder_path):
    print("The run folder path does not exist: " + run_folder_path)
    print_usage()
    exit()

# Create analysis folder
analysis_folder_path = run_folder_path + '/analysis'
if not os.path.exists(analysis_folder_path):
    os.makedirs(analysis_folder_path)


##################################
# Analyze flow completion
#
avg_flow_delays = {}
packet_drops = {}
packet_comparisons = {}

def cumulative_counts_fft(data, interval=1000):
    per_list_counts = []
    all_intervals = set()

    # Compute per-list cumulative counts
    for sub in data:
        sub_sorted = sorted(sub)
        counts = {}

        if sub_sorted:
            max_ts = sub_sorted[-1]
            boundary = interval

            while boundary <= max_ts:
                counts[boundary] = bisect.bisect_left(sub_sorted, boundary)
                all_intervals.add(boundary)
                boundary += interval

        per_list_counts.append(counts)

    # Sort intervals globally
    all_intervals = sorted(all_intervals)

    return all_intervals, per_list_counts

def analyze_flow_completion():
    with open(run_folder_path + '/flow_completion.csv.log') as file:
        reader = csv.reader(file)

        # To enable preliminary read to determine size:
        # data = list(reader)
        # row_count = len(data)

        # Column lists
        flow_ids = []
        source_ids = []
        target_ids = []
        sent_bytes = []
        total_size_bytes = []
        start_time = []
        end_time = []
        duration = []
        completed = []

        print("Reading in flow completion log file...")

        # Read in column lists
        for row in reader:
            flow_ids.append(float(row[0]))
            source_ids.append(float(row[1]))
            target_ids.append(float(row[2]))
            sent_bytes.append(float(row[3]))
            total_size_bytes.append(float(row[4]))
            start_time.append(float(row[5]))
            end_time.append(float(row[6]))
            duration.append(float(row[7]))
            completed.append(row[8] == 'TRUE')

            if len(row) != 11:
                print("Invalid row: ", row)
                exit()

        print("Calculating statistics...")

        statistics = {
            'general_num_flows': len(flow_ids),
            'general_num_unique_sources': len(set(source_ids)),
            'general_num_unique_targets': len(set(target_ids)),
            'general_flow_size_bytes_mean': np.mean(total_size_bytes),
            'general_flow_size_bytes_std': np.std(total_size_bytes)
        }

        range_low =                     [-1,            10000,      20000,        30000,      50000,    80000,       200000,      1000001,        2000001,       5000001,          10000001,       15000001]
        range_high =                    [-1,            10000,      20000,        30000,      50000,    80000,      1000000,      2000000,        5000000,      10000000,          15000000,             -1]
        range_name =                    ["all",         "10KB",     "20KB",      "30KB",     "50KB",   "80KB",  "200KB-1MB", "gt_1MB-2MB",   "gt_2MB-5MB",  "gt_5MB-10MB",   "gt_10MB-15MB",      "gt_15MB"]
        range_completed_duration =      [[],            [],            [],           [],         [],       [],           [],           [],            [],              [],               [],             []]
        range_completed_throughput =    [[],            [],            [],           [],         [],       [],           [],           [],            [],              [],               [],             []]
        range_num_finished_flows =      [0,             0,             0,             0,          0,        0,            0,            0,             0,               0,                0,              0]
        range_num_unfinished_flows =    [0,             0,             0,             0,          0,        0,            0,            0,             0,               0,                0,              0]
        range_low_eq =                  [0,             1,             1,             1,          1,        1,            1,            1,             1,               1,                1,              1]
        range_high_eq =                 [0,             1,             1,             1,          1,        1,            1,            1,             1,               1,                1,              0]
        range_end_to_end_delay =        [[],            [],            [],           [],         [],       [],           [],           [],            [],              [],               [],             []]
        range_packet_drops     =        [[],            [],            [],           [],         [],       [],           [],           [],            [],              [],               [],             []]
        range_total_packet_drops =      [0,             0,             0,            0,          0,        0,            0,            0,              0,               0,                0,              0]
        range_packet_comps =            [[],            [],            [],           [],         [],       [],           [],           [],            [],              [],               [],             []]
        range_total_packet_comps =      [0,             0,             0,            0,          0,        0,            0,            0,              0,               0,                0,              0]
        range_finished_flows_times =    [[],            [],            [],           [],         [],       [],           [],           [],            [],              [],               [],             []]


        # Go over all flows
        for i in range(0, len(flow_ids)):

            # Range-specific
            for j in range(0, len(range_name)):
                if (
                        (range_low[j] == -1 or (range_low_eq[j] == 0 and total_size_bytes[i] > range_low[j]) or (range_low_eq[j] == 1 and total_size_bytes[i] >= range_low[j])) and
                        (range_high[j] == -1 or (range_high_eq[j] == 0 and total_size_bytes[i] < range_high[j]) or (range_high_eq[j] == 1 and total_size_bytes[i] <= range_high[j]))
                ):
                    if completed[i]:
                        range_num_finished_flows[j] += 1
                        range_completed_duration[j].append(duration[i])
                        range_completed_throughput[j].append(total_size_bytes[i] * 8 / duration[i])
                        
                        try:
                            range_end_to_end_delay[j].append(avg_flow_delays[i])
                        except:
                            range_end_to_end_delay[j].append(0)
                        
                        try:
                            range_total_packet_drops[j] += packet_drops[i]
                            range_packet_drops[j].append(packet_drops[i])
                        except:
                            range_packet_drops[j].append(0)

                        try:
                            range_total_packet_comps[j] += packet_comparisons[i]
                            range_packet_comps[j].append(packet_comparisons[i])
                        except:
                            range_packet_comps[j].append(0)
                        
                        range_finished_flows_times[j].append(end_time[i])

                else:
                    range_num_unfinished_flows[j] += 1

        for j, delays in enumerate(range_end_to_end_delay):
            if not all(isinstance(d, (int, float)) for d in delays):
                print(f"Issue in range end to end delay[{j}]:", delays)

        
        # for r in range_total_packet_comps:
        #     print(r)
        #     print()

        # Ranges statistics
        for j in range(0, len(range_name)):

            # Number of finished flows
            statistics[range_name[j] + '_num_flows'] = range_num_finished_flows[j] + range_num_unfinished_flows[j]
            statistics[range_name[j] + '_num_finished_flows'] = range_num_finished_flows[j]
            statistics[range_name[j] + '_num_unfinished_flows'] = range_num_unfinished_flows[j]
            total = (range_num_finished_flows[j] + range_num_unfinished_flows[j])
            if range_num_finished_flows[j] != 0:
                statistics[range_name[j] + '_flows_completed_fraction'] = float(range_num_finished_flows[j]) / float(total)
                statistics[range_name[j] + '_mean_fct_ns'] = np.mean(range_completed_duration[j])
                statistics[range_name[j] + '_median_fct_ns'] = np.median(range_completed_duration[j])
                statistics[range_name[j] + '_99th_fct_ns'] = np.percentile(range_completed_duration[j], 99)
                statistics[range_name[j] + '_99.9th_fct_ns'] = np.percentile(range_completed_duration[j], 99.9)
                statistics[range_name[j] + '_mean_fct_ms'] = statistics[range_name[j] + '_mean_fct_ns'] / 1000000
                statistics[range_name[j] + '_median_fct_ms'] = statistics[range_name[j] + '_median_fct_ns'] / 1000000
                statistics[range_name[j] + '_99th_fct_ms'] = statistics[range_name[j] + '_99th_fct_ns'] / 1000000
                statistics[range_name[j] + '_99.9th_fct_ms'] = statistics[range_name[j] + '_99.9th_fct_ns'] / 1000000
                statistics[range_name[j] + '_throughput_mean_Gbps'] = np.mean(range_completed_throughput[j])
                statistics[range_name[j] + '_throughput_median_Gbps'] = np.median(range_completed_throughput[j])
                statistics[range_name[j] + '_throughput_99th_Gbps'] = np.percentile(range_completed_throughput[j], 99)
                statistics[range_name[j] + '_throughput_99.9th_Gbps'] = np.percentile(range_completed_throughput[j], 99.9)
                statistics[range_name[j] + '_throughput_1th_Gbps'] = np.percentile(range_completed_throughput[j], 1)
                statistics[range_name[j] + '_throughput_0.1th_Gbps'] = np.percentile(range_completed_throughput[j], 0.1)
                statistics[range_name[j] + '_mean_end_to_end_delay_ns'] = np.mean(range_end_to_end_delay[j])
                statistics[range_name[j] + '_median_end_to_end_delay_ns'] = np.median(range_end_to_end_delay[j])
                statistics[range_name[j] + '_99th_end_to_end_delay_ns'] = np.percentile(range_end_to_end_delay[j], 99)
                statistics[range_name[j] + '_99.9th_end_to_end_delay_ns'] = np.percentile(range_end_to_end_delay[j], 99.9)
                statistics[range_name[j] + '_mean_packet_drops'] = np.mean(range_packet_drops[j])
                statistics[range_name[j] + '_median_packet_drops'] = np.median(range_packet_drops[j])
                statistics[range_name[j] + '_99th_packet_drops'] = np.percentile(range_packet_drops[j], 99)
                statistics[range_name[j] + '_99.9th_packet_drops'] = np.percentile(range_packet_drops[j], 99.9)
                statistics[range_name[j] + '_total_packet_drops'] = range_total_packet_drops[j]
                statistics[range_name[j] + '_mean_packet_comparisons'] = np.mean(range_packet_comps[j])
                statistics[range_name[j] + '_median_packet_comparisons'] = np.median(range_packet_comps[j])
                statistics[range_name[j] + '_99th_packet_comparisons'] = np.percentile(range_packet_comps[j], 99)
                statistics[range_name[j] + '_99.9th_packet_comparisons'] = np.percentile(range_packet_comps[j], 99.9)
                statistics[range_name[j] + '_total_packet_comparisons'] = range_total_packet_comps[j]
            else:
                statistics[range_name[j] + '_flows_completed_fraction'] = 0

        # Print raw results
        print('Writing to result file flow_completion.statistics...')
        with open(analysis_folder_path + '/flow_completion.statistics', 'w+') as outfile:
            for key, value in sorted(statistics.items()):
                outfile.write(str(key) + "=" + str(value) + "\n")

        # flow finish times
        intervals, counts_per_range = cumulative_counts_fft(range_finished_flows_times, 1000)

        with open(analysis_folder_path + '/flow_finish_times.statistics', 'w+') as outfile:
            writer = csv.writer(outfile)

            header = ["interval"] + [f"{name}" for name in range_name]
            writer.writerow(header)

            for inv in intervals:
                row = [inv]

                for counts in counts_per_range:
                    row.append(counts.get(inv, 0))
                writer.writerow(row)

def analyze_end_to_end_delay():
    if not os.path.exists(run_folder_path + '/end_to_end_delay.log'):
        print("ERROR: No end to end file")
        # exit
        return
    
    with open(run_folder_path + '/end_to_end_delay.log', 'r') as file:
        for line in file:
            flowId, delay = line.strip().split(",")            
            avg_flow_delays[int(flowId)] = float(delay)

def analyze_packet_drops():
    if not os.path.exists(run_folder_path + '/flow_packet_drops.log'):
        print("Error: No packet drops file")
        # exit
        return
    
    with open(run_folder_path + '/flow_packet_drops.log', 'r') as file:
        for line in file:
            flowId, drops = line.strip().split(",")
            packet_drops[int(flowId)] = int(drops)

def analyze_packet_comparisons():
    if not os.path.exists(run_folder_path + '/per_flow_comparisons.log'):
        print("Error: No comparisons file")
        # exit
        return
    
    with open(run_folder_path + '/per_flow_comparisons.log', 'r') as file:
        for line in file:
            flowId, comps = line.strip().split(",")
            # print(flowId, comps)
            packet_comparisons[int(flowId)] = int(comps)

# Call analysis functions
analyze_end_to_end_delay()
analyze_packet_drops()
analyze_packet_comparisons()
analyze_flow_completion()
