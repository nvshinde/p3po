import os
import sys
import csv

# if len(sys.argv) != 2:
#     print("Usage: python analyze_throughput.py <run_folder_path>")
#     sys.exit(1) 

# run_folder_path = sys.argv[1]
# if not os.path.exists(run_folder_path):
#     print(f"Run folder path {run_folder_path} does not exist.")
#     sys.exit(1)

def write_throughput_to_multiple_files(run_folder_path, queue):
    # Create a directory to store the output files
    output_dir = "projects/p3po/plots/microbenchmark/fairness/n3" + f"/{queue}"
    os.makedirs(output_dir, exist_ok=True)
    
    with open(run_folder_path + '/flow_throughput.csv.log') as file:
        reader = csv.reader(file)
        flow_data = {}

        for row in reader:
            if len(row) != 6:
                print(f"Row length is not 6: {row}")
                continue

            if (int(row[0]) not in flow_data):
                flow_data[int(row[0])] = []
            flow_data[int(row[0])].append(row)
        
    # Write each flow's data to a separate file
    for flow, data in flow_data.items():
        with open(f"{output_dir}/flow_{flow}_throughput.csv", 'w', newline='') as flow_file:
            for row in data:
                flow_file.write(','.join(row) + '\n')
            
queues = ["PIFO", "SPPIFO", "SIFTER", "P3PO", "PPIFO", "AIFO", "RIFO", "FIFO"]
# queues = ["PIFO", "AIFO"]
for queue in queues:
    write_throughput_to_multiple_files("projects/p3po/outputs/microbenchmark/fairness/n3" + f"/{queue}", queue)