# import pandas as pd
# import numpy as np
# import glob
# import matplotlib.pyplot as plt

# # Load all 8 flow files
# file_pattern = "projects/pllpifo/plots/microbenchmark/flow_convergence/PIFO/flow_*_throughput.csv"
# files = sorted(glob.glob(file_pattern))

# # Set time resolution (e.g. 1ms in nanoseconds)
# time_resolution_ns = 1_000_000  # 1ms = 1 million ns
# max_time_ns = 40_000_000  # 40 ms in ns, adjust as needed

# timeline = np.arange(0, max_time_ns, time_resolution_ns)
# flow_throughputs = []

# for file in files:
#     df = pd.read_csv(file, header=None, names=["flowId", "src", "dst", "bytes", "start", "end"])
#     throughput = np.zeros_like(timeline, dtype=float)
#     for _, row in df.iterrows():
#         start, end = row["start"], row["end"]
#         duration_ns = end - start
#         if duration_ns > 0:
#             # Convert to throughput in KBps
#             throughput_kbps = (row["bytes"] / 1000) / (duration_ns / 1e9)
#             idxs = (timeline >= start) & (timeline < end)
#             throughput[idxs] += throughput_kbps
#     flow_throughputs.append(throughput)

# # flow_throughputs = np.array(flow_throughputs)
# # numerator = np.square(np.sum(flow_throughputs, axis=0))
# # denominator = flow_throughputs.shape[0] * np.sum(np.square(flow_throughputs), axis=0)
# # jain_index = np.where(denominator > 0, numerator / denominator, 0)

# flow_throughputs = np.array(flow_throughputs)  # shape: (n_flows, time_points)
# jain_index = np.zeros(flow_throughputs.shape[1])

# for t in range(flow_throughputs.shape[1]):
#     x = flow_throughputs[:, t]
#     active = x > 0
#     if np.any(active):
#         x_active = x[active]
#         numerator = np.square(np.sum(x_active))
#         denominator = len(x_active) * np.sum(np.square(x_active))
#         jain_index[t] = numerator / denominator
#     else:
#         jain_index[t] = 0  # or np.nan if you prefer


# # Plotting Jain's Fairness Index
# plt.figure(figsize=(10, 6))
# plt.plot(timeline / 1e6, jain_index, color='black')  # convert ns to ms
# plt.xlabel("Time (ms)")
# plt.ylabel("Jain's Fairness Index")
# plt.title("Fairness over Time")
# plt.grid(True)
# plt.ylim(0, 1.05)
# plt.tight_layout()
# plt.savefig("jain_fairness.pdf")
# plt.show()

# import pandas as pd
# import numpy as np
# import glob
# import matplotlib.pyplot as plt

# # --- Load flow completion info ---
# flow_info = pd.DataFrame([
#     [0, 2_000_000, 33_065_386],
#     [1, 4_000_000, 30_712_175],
#     [2, 6_000_000, 28_187_798],
#     [3, 8_000_000, 26_012_643],
#     [4, 10_000_000, 23_838_650],
#     [5, 12_000_000, 21_924_068],
#     [6, 14_000_000, 19_749_697],
#     [7, 16_000_000, 18_097_427],
# ], columns=["flow_id", "start", "end"])

# # --- Timeline (in nanoseconds) ---
# time_resolution_ns = 1_000_000  # 1ms
# max_time_ns = 40_000_000
# timeline = np.arange(0, max_time_ns, time_resolution_ns)

# # --- Load throughput data ---
# file_pattern = "projects/pllpifo/plots/microbenchmark/flow_convergence/PIFO/flow_*_throughput.csv"
# files = sorted(glob.glob(file_pattern))
# flow_throughputs = []

# for file in files:
#     df = pd.read_csv(file, header=None, names=["flowId", "src", "dst", "bytes", "start", "end"])
#     throughput = np.zeros_like(timeline, dtype=float)
#     for _, row in df.iterrows():
#         start, end = row["start"], row["end"]
#         duration_ns = end - start
#         if duration_ns > 0:
#             # Throughput in KBps
#             kbps = (row["bytes"] / 1000) / (duration_ns / 1e9)
#             active_idxs = (timeline >= start) & (timeline < end)
#             throughput[active_idxs] += kbps
#     flow_throughputs.append(throughput)

# flow_throughputs = np.array(flow_throughputs)

# # --- Compute Jain's Index using flow active times from completion log ---
# jain_index = np.zeros_like(timeline, dtype=float)

# for t_idx, t_ns in enumerate(timeline):
#     active_flows = []
#     for i, row in flow_info.iterrows():
#         if row["start"] <= t_ns < row["end"]:
#             active_flows.append(i)
#     if active_flows:
#         throughputs = flow_throughputs[active_flows, t_idx]
#         numerator = np.square(np.sum(throughputs))
#         denominator = len(throughputs) * np.sum(np.square(throughputs))
#         jain_index[t_idx] = numerator / denominator if denominator > 0 else 0
#     else:
#         jain_index[t_idx] = 0  # No flows active

# # --- Plot ---
# plt.figure(figsize=(10, 6))
# plt.plot(timeline / 1e6, jain_index, color='black')  # time in ms
# plt.xlabel("Time (ms)")
# plt.ylabel("Jain's Fairness Index")
# plt.title("Fairness over Time")
# plt.grid(True)
# plt.ylim(0, 1.05)
# plt.tight_layout()
# plt.savefig("jain_fairness_corrected.pdf")
# plt.show()


import pandas as pd
import numpy as np
import os

DIR = 'projects/p3po/plots/microbenchmark/fairness/n3/SPPIFO'
FLOW_COUNT = 8
# INTERVAL_NS = 1_000_000  # 1ms in ns
INTERVAL_NS = 50_000 # 50 us in ns

# Collect all data
flow_data = []
for i in range(FLOW_COUNT):
    df = pd.read_csv(os.path.join(DIR, f"flow_{i}_throughput.csv"), header=None)
    df.columns = ['flowId', 'src', 'dst', 'bytes', 'start_ns', 'end_ns']
    df['flow'] = i
    flow_data.append(df)

# Combine all flows into a single DataFrame
all_data = pd.concat(flow_data)

# Get global time range
min_time = all_data['start_ns'].min()
max_time = all_data['end_ns'].max()

# Define time bins
bins = np.arange(min_time, max_time + INTERVAL_NS, INTERVAL_NS)

# Bin throughput per flow
throughput_matrix = np.zeros((len(bins) - 1, FLOW_COUNT))

for i in range(FLOW_COUNT):
    df = flow_data[i]
    for _, row in df.iterrows():
        start = row['start_ns']
        end = row['end_ns']
        bytes_transferred = row['bytes']

        # Determine which bins the sample spans
        indices = np.where((bins[:-1] < end) & (bins[1:] > start))[0]
        for idx in indices:
            bin_start = bins[idx]
            bin_end = bins[idx + 1]
            overlap_start = max(start, bin_start)
            overlap_end = min(end, bin_end)
            overlap_duration = overlap_end - overlap_start
            if overlap_duration > 0:
                rate = (bytes_transferred * overlap_duration) / (end - start)
                throughput_matrix[idx][i] += rate

# Convert throughput to KBps
throughput_matrix = throughput_matrix * (1e9 / INTERVAL_NS) / 1000  # KBps

# # Calculate Jain's Fairness Index per interval
# jfi_values = []
# for row in throughput_matrix:
#     sum_sq = np.sum(row**2)
#     sum_val = np.sum(row)
#     if sum_sq == 0:
#         jfi = 0
#     else:
#         jfi = (sum_val ** 2) / (FLOW_COUNT * sum_sq)
#     jfi_values.append(jfi)

# Calculate Jain's Fairness Index considering only active flows
jfi_values = []
time_ms = []

for t_idx, row in enumerate(throughput_matrix):
    # Identify active flows: those whose throughput is non-zero *or* whose flow is active in this interval
    t_start = bins[t_idx]
    t_end = bins[t_idx + 1]
    
    # Check for each flow if it is active during this interval
    active_indices = []
    for i in range(FLOW_COUNT):
        flow_start = flow_data[i]['start_ns'].min()
        flow_end = flow_data[i]['end_ns'].max()
        if not (t_end < flow_start or t_start > flow_end):
            active_indices.append(i)
    
    active_throughput = row[active_indices]

    if len(active_throughput) == 0 or np.sum(active_throughput) == 0:
        jfi = 0  # No active flows or zero throughput
    else:
        sum_sq = np.sum(active_throughput ** 2)
        sum_val = np.sum(active_throughput)
        jfi = (sum_val ** 2) / (len(active_throughput) * sum_sq)
    
    jfi_values.append(jfi)
    time_ms.append((t_start - min_time) / 1e6)


# Output to CSV
output_df = pd.DataFrame({
    'time_ms': (bins[:-1] - min_time) / 1e6,
    'jfi': jfi_values
})
output_df.to_csv(os.path.join(DIR, "jains_fairness_index.csv"), index=False)

