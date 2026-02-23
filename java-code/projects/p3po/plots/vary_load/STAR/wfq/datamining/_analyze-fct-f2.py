import math
import numpy as np
import os
import fnmatch
from scipy import stats

confidence_level = 0.95
base_path = "projects/p3po/outputs/vary_load/STAR/wfq/datamining/"


def get_metric_data():
    sizes = ["0.2K", "0.5K", "0.9K", "1K", "2K", "3K", "10K"]
    loads = ["10", "30", "50", "70", "90"]
    queues = ["PIFO", "P3PO", "PPIFO", "SIFTER", "SPPIFO", "AIFO", "RIFO", "FIFO"]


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
                        print(file)
                        lines = r.readlines()
                        for i, line in enumerate(lines):
                            if "0.2KB_mean_fct_ms" in line:
                                mean[l][0][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "0.5KB_mean_fct_ms" in line:
                                mean[l][1][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "0.9KB_mean_fct_ms" in line:
                                mean[l][2][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "1KB_mean_fct_ms" in line:
                                mean[l][3][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "2KB_mean_fct_ms" in line:
                                mean[l][4][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "3KB_mean_fct_ms" in line:
                                mean[l][5][q] += (float) (line.split("=")[1].split("\n")[0])
                            elif "10KB_mean_fct_ms" in line:
                                mean[l][6][q] += (float) (line.split("=")[1].split("\n")[0])
                                print(f"{load}, {queue}: {mean[l][6][q]}")
                        r.close()
    
    for l, load in enumerate(loads):    
        for s, size in enumerate(sizes):
            for q, queue in enumerate(queues):
                mean[l][s][q] /= sample_count
                print(f"{l}-{load}, {s}-{size}, {q}-{queue}: {mean[l][s][q]}")

    for root, dirs, files in os.walk(base_path):
        for dir in dirs:
            if fnmatch.fnmatch(dir, "seed_*"):
                for l, load in enumerate(loads):
                    for q, queue in enumerate(queues):
                        file = os.path.join(root, dir, load, queue + "/analysis/flow_completion.statistics")
                        r = open(file, 'r')
                        lines = r.readlines()
                        for i, line in enumerate(lines):
                            if "0.2KB_mean_fct_ms" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][0][q] += (value - mean[l][0][q]) ** 2
                            elif "0.5KB_mean_fct_ms" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][1][q] += (value - mean[l][1][q]) ** 2
                            elif "0.9KB_mean_fct_ms" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][2][q] += (value - mean[l][2][q]) ** 2
                            elif "1KB_mean_fct_ms" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][3][q] += (value - mean[l][3][q]) ** 2
                            elif "2KB_mean_fct_ms" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][4][q] += (value - mean[l][4][q]) ** 2
                            elif "3KB-1MB_mean_fct_ms" in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][5][q] += (value - mean[l][5][q]) ** 2
                            elif "10KB_mean_fct_ms" in line:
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
            with open(os.path.join("projects/p3po/plots/vary_load/STAR/wfq/datamining/format2/", load, "fct-" + queue + ".dat"), 'w') as f:
                f.write(f"#size    mean    lower_ci    higher_ci\n")
                for s, size in enumerate(sizes):
                    f.write(f"{size} {mean[l][s][q]} {ci_lower[l][s][q]} {ci_higher[l][s][q]}\n")    

if __name__ == "__main__":
    # metrics = ["10KB_mean_fct_ms", "10KB_mean_end_to_end_delay_ns", "20KB_mean_fct_ms", "20KB_mean_end_to_end_delay_ns", "30KB_mean_fct_ms", "30KB_mean_end_to_end_delay_ns", "50KB_mean_fct_ms", "50KB_mean_end_to_end_delay_ns", "80KB_mean_fct_ms", "80KB_mean_end_to_end_delay_ns", "200KB-1MB_mean_fct_ms", "200KB-1MB_mean_end_to_end_delay_ns", "geq_2MB_mean_fct_ms", "geq_2MB_mean_end_to_end_delay_ns"]
    # for metric in metrics:
    get_metric_data()
    print()