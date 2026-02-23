import math
import numpy as np
import os
import fnmatch
from scipy import stats

confidence_level = 0.95
base_path = "projects/p3po/outputs/vary_load/STAR/pfabric/websearch/"

queues = ["PIFO", "P3PO", "PPIFO", "SIFTER", "SPPIFO", "AIFO", "RIFO", "FIFO"]

def get_metric_data():
    sizes = ["10KB_throughput_mean_Gbps", "20KB_throughput_mean_Gbps", "30KB_throughput_mean_Gbps", "50KB_throughput_mean_Gbps", "80KB_throughput_mean_Gbps", "200KB-1MB_throughput_mean_Gbps", "geq_2MB_throughput_mean_Gbps"]

    loads = ["10", "30", "50", "70", "90"]
    sizes = ["10K", "20K", "30K", "50K", "80K", "200K-1M", ">2M"]

    mean = [[[0 for _ in range(len(queues))] for _ in range(len(sizes))] for _ in range(len(loads))]
    sd = [[[0 for _ in range(len(queues))] for _ in range(len(sizes))] for _ in range(len(loads))]
    sem = [[[0 for _ in range(len(queues))] for _ in range(len(sizes))] for _ in range(len(loads))]

    sample_count = 0

    for root, dirs, files in os.walk(base_path):
        for dir in dirs:
            if fnmatch.fnmatch(dir, "seed_*"):
                print(dir)
                sample_count += 1
                for l, load in enumerate(loads):
                    for q, queue in enumerate(queues):
                        file = os.path.join(root, dir, load, queue + "/analysis/flow_completion.statistics")
                        r = open(file, 'r')
                        lines = r.readlines()
                        for i, line in enumerate(lines):
                            if "10KB_throughput_mean_Gbps" in line:
                                mean[l][0][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "20KB_throughput_mean_Gbps" in line:
                                mean[l][1][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "30KB_throughput_mean_Gbps" in line:
                                mean[l][2][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "50KB_throughput_mean_Gbps" in line:
                                mean[l][3][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "80KB_throughput_mean_Gbps" in line:
                                mean[l][4][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "200KB-1MB_throughput_mean_Gbps" in line:
                                mean[l][5][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "geq_2MB_throughput_mean_Gbps" in line:
                                mean[l][6][q] += (float) (line.split("=")[1].split("\n")[0])
                        r.close()
    
    for l, load in enumerate(loads):
        for s, size in enumerate(sizes):
            for q, queue in enumerate(queues):
                mean[l][s][q] /= sample_count

    for root, dirs, files in os.walk(base_path):
        for dir in dirs:
            if fnmatch.fnmatch(dir, "seed_*"):
                for l, load in enumerate(loads):
                    for q, queue in enumerate(queues):
                        file = os.path.join(root, dir, load, queue + "/analysis/flow_completion.statistics")
                        r = open(file, 'r')
                        lines = r.readlines()
                        for i, line in enumerate(lines):
                            if "10KB_throughput_mean_Gbps" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][0][q] += (value - mean[l][0][q]) ** 2
                            elif "20KB_throughput_mean_Gbps" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][1][q] += (value - mean[l][1][q]) ** 2
                            elif "30KB_throughput_mean_Gbps" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][2][q] += (value - mean[l][2][q]) ** 2
                            elif "50KB_throughput_mean_Gbps" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][3][q] += (value - mean[l][3][q]) ** 2
                            elif "80KB_throughput_mean_Gbps" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][4][q] += (value - mean[l][4][q]) ** 2
                            elif "200KB-1MB_throughput_mean_Gbps" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][5][q] += (value - mean[l][5][q]) ** 2
                            elif "geq_2MB_throughput_mean_Gbps" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][6][q] += (value - mean[l][6][q]) ** 2
                        r.close()
    
    for l, load in enumerate(loads):
        for s, size in enumerate(sizes):
            for q, queue in enumerate(queues):
                sd[l][s][q] = math.sqrt(sd[l][s][q] / (sample_count - 1))
                sem[l][s][q] = sd[l][s][q] / math.sqrt(sample_count)
        
    z_value = stats.norm.ppf(1 - (1 - confidence_level)/2)

    margin_of_error = [[[0 for _ in range(len(queues))] for _ in range(len(sizes))] for _ in range(len(loads))]
    for l, load in enumerate(loads):
        for s, size in enumerate(sizes):
            for q, queue in enumerate(queues):
                margin_of_error[l][s][q] = z_value * sem[l][s][q]

    ci_lower = [[[0 for _ in range(len(queues))] for _ in range(len(sizes))] for _ in range(len(loads))]
    ci_higher = [[[0 for _ in range(len(queues))] for _ in range(len(sizes))] for _ in range(len(loads))]

    for l, load in enumerate(loads):
        for s, size in enumerate(sizes):
            for q, queue in enumerate(queues):
                ci_lower[l][s][q] = mean[l][s][q] - margin_of_error[l][s][q]
                ci_higher[l][s][q] = mean[l][s][q] + margin_of_error[l][s][q]

    for l, load in enumerate(loads):
        for q, queue in enumerate(queues):
            with open(os.path.join("projects/p3po/plots/vary_load/STAR/pfabric/websearch/format2/", load, "throughput-" + queue + ".dat"), 'w') as f:
                f.write(f"#size    mean    lower_ci    higher_ci\n")
                for s, size in enumerate(sizes):
                    f.write(f"{size} {mean[l][s][q]} {ci_lower[l][s][q]} {ci_higher[l][s][q]}\n")    

if __name__ == "__main__":
    get_metric_data()
    print()