import math
import numpy as np
import os
import fnmatch
from scipy import stats

confidence_level = 0.95
base_path = "projects/p3po/outputs/microbenchmark/comparisons/n3/wfq/websearch/"

queues = ["PIFO", "P3PO", "PPIFO"]
loads = ["10", "30", "50", "70", "90"]

def get_metric_data():
    sizes = ["10KB_mean_packet_comparisons", "20KB_mean_packet_comparisons", "30KB_mean_packet_comparisons", "50KB_mean_packet_comparisons", "80KB_mean_packet_comparisons", "200KB-1MB_mean_packet_comparisons", "geq_2MB_mean_packet_comparisons"]

    # sizes = ["10K", "20K", "30K", "50K", "80K", "200K-1M", ">2M"]
    sizes = ["10K", "20K", "30K", "50K", "80K", "200K-1M", ">1M-2M", ">2M-5M", ">5M-10M", ">10-15M", ">15M"]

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
                            if "10KB_mean_packet_comparisons" in line:
                                mean[l][0][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "20KB_mean_packet_comparisons" in line:
                                mean[l][1][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "30KB_mean_packet_comparisons" in line:
                                mean[l][2][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "50KB_mean_packet_comparisons" in line:
                                mean[l][3][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "80KB_mean_packet_comparisons" in line:
                                mean[l][4][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "200KB-1MB_mean_packet_comparisons" in line:
                                mean[l][5][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "gt_1MB-2MB_mean_packet_comparisons" in line:
                                mean[l][6][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "gt_2MB-5MB_mean_packet_comparisons" in line:
                                mean[l][7][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "gt_5MB-10MB_mean_packet_comparisons" in line:
                                mean[l][8][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "gt_10MB-15MB_mean_packet_comparisons" in line:
                                mean[l][9][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "gt_15MB_mean_packet_comparisons" in line:
                                mean[l][10][q] += (float) (line.split("=")[1].split("\n")[0])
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
                            if "10KB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][0][q] += (value - mean[l][0][q]) ** 2
                            elif "20KB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][1][q] += (value - mean[l][1][q]) ** 2
                            elif "30KB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][2][q] += (value - mean[l][2][q]) ** 2
                            elif "50KB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][3][q] += (value - mean[l][3][q]) ** 2
                            elif "80KB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][4][q] += (value - mean[l][4][q]) ** 2
                            elif "200KB-1MB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][5][q] += (value - mean[l][5][q]) ** 2
                            elif "gt_1MB-2MB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][6][q] += (value - mean[l][6][q]) ** 2
                            elif "gt_2MB-5MB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][7][q] += (value - mean[l][7][q]) ** 2
                            elif "gt_5MB-10MB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][8][q] += (value - mean[l][8][q]) ** 2
                            elif "gt_10MB-15MB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][9][q] += (value - mean[l][9][q]) ** 2
                            elif "gt_15MB_mean_packet_comparisons" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][10][q] += (value - mean[l][10][q]) ** 2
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
            with open(os.path.join("projects/p3po/plots/microbenchmark/comparisons/n3/wfq/websearch", load, "packet-comparisons-" + queue + ".dat"), 'w') as f:
                f.write(f"#size    mean    lower_ci    higher_ci\n")
                for s, size in enumerate(sizes):
                    f.write(f"{size} {mean[l][s][q]} {ci_lower[l][s][q]} {ci_higher[l][s][q]}\n")    

if __name__ == "__main__":
    get_metric_data()
    print()