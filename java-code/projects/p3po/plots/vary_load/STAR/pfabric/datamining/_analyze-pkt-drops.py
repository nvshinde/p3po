import math
import numpy as np
import os
import fnmatch
from scipy import stats

confidence_level = 0.95
base_path = "projects/pllpifo/outputs/microbenchmark/fct/incast/"

queues = ["PIFO", "PLLPIFO50", "PLLPIFO75", "PLLPIFO85", "SIFTER", "SPPIFO"]

def get_metric_data():
    sizes = ["10KB_99.9th_packet_drops", "20KB_99.9th_packet_drops", "30KB_99.9th_packet_drops", "50KB_99.9th_packet_drops", "80KB_99.9th_packet_drops", "200KB-1MB_99.9th_packet_drops", "geq_2MB_99.9th_packet_drops"]

    sizes = ["10K", "20K", "30K", "50K", "80K", "200K-1M", ">2M"]

    mean = [[0 for _ in range(len(queues))] for _ in range(len(sizes))]
    sd = [[0 for _ in range(len(queues))] for _ in range(len(sizes))]
    sem = [[0 for _ in range(len(queues))] for _ in range(len(sizes))]

    sample_count = 0

    for root, dirs, files in os.walk(base_path):
        for dir in dirs:
            if fnmatch.fnmatch(dir, "seed_*"):
                print(dir)
                sample_count += 1

                for q, queue in enumerate(queues):
                    file = os.path.join(root, dir, queue + "/analysis/flow_completion2.statistics")
                    r = open(file, 'r')
                    lines = r.readlines()
                    for i, line in enumerate(lines):
                        if "10KB_99.9th_packet_drops" in line:
                            mean[0][q] += (float) (line.split("=")[1].split("\n")[0])
                        elif "20KB_99.9th_packet_drops" in line:
                            mean[1][q] += (float) (line.split("=")[1].split("\n")[0])
                        elif "30KB_99.9th_packet_drops" in line:
                            mean[2][q] += (float) (line.split("=")[1].split("\n")[0])
                        elif "50KB_99.9th_packet_drops" in line:
                            mean[3][q] += (float) (line.split("=")[1].split("\n")[0])
                        elif "80KB_99.9th_packet_drops" in line:
                            mean[4][q] += (float) (line.split("=")[1].split("\n")[0])
                        elif "200KB-1MB_99.9th_packet_drops" in line:
                            mean[5][q] += (float) (line.split("=")[1].split("\n")[0])
                        elif "geq_2MB_99.9th_packet_drops" in line:
                            mean[6][q] += (float) (line.split("=")[1].split("\n")[0])
                    r.close()
    
    for s, size in enumerate(sizes):
        for q, queue in enumerate(queues):
            mean[s][q] /= sample_count

    for root, dirs, files in os.walk(base_path):
        for dir in dirs:
            if fnmatch.fnmatch(dir, "seed_*"):
                for q, queue in enumerate(queues):
                    file = os.path.join(root, dir, queue + "/analysis/flow_completion2.statistics")
                    r = open(file, 'r')
                    lines = r.readlines()
                    for i, line in enumerate(lines):
                        if "10KB_99.9th_packet_drops" in line:
                            value = (float) (line.split("=")[1].split("\n")[0])
                            sd[0][q] += (value - mean[0][q]) ** 2
                        elif "20KB_99.9th_packet_drops" in line:
                            value = (float) (line.split("=")[1].split("\n")[0])
                            sd[1][q] += (value - mean[1][q]) ** 2
                        elif "30KB_99.9th_packet_drops" in line:
                            value = (float) (line.split("=")[1].split("\n")[0])
                            sd[2][q] += (value - mean[2][q]) ** 2
                        elif "50KB_99.9th_packet_drops" in line:
                            value = (float) (line.split("=")[1].split("\n")[0])
                            sd[3][q] += (value - mean[3][q]) ** 2
                        elif "80KB_99.9th_packet_drops" in line:
                            value = (float) (line.split("=")[1].split("\n")[0])
                            sd[4][q] += (value - mean[4][q]) ** 2
                        elif "200KB-1MB_99.9th_packet_drops" in line:
                            value = (float) (line.split("=")[1].split("\n")[0])
                            sd[5][q] += (value - mean[5][q]) ** 2
                        elif "geq_2MB_99.9th_packet_drops" in line:
                            value = (float) (line.split("=")[1].split("\n")[0])
                            sd[6][q] += (value - mean[6][q]) ** 2
                    r.close()
    
    for s, size in enumerate(sizes):
        for q, queue in enumerate(queues):
            sd[s][q] = math.sqrt(sd[s][q] / (sample_count - 1))
            sem[s][q] = sd[s][q] / math.sqrt(sample_count)
        
    z_value = stats.norm.ppf(1 - (1 - confidence_level)/2)

    margin_of_error = [[0 for _ in range(len(queues))] for _ in range(len(sizes))]
    for s, size in enumerate(sizes):
        for q, queue in enumerate(queues):
            margin_of_error[s][q] = z_value * sem[s][q]

    ci_lower = [[0 for _ in range(len(queues))] for _ in range(len(sizes))]
    ci_higher = [[0 for _ in range(len(queues))] for _ in range(len(sizes))]

    for s, size in enumerate(sizes):
        for q, queue in enumerate(queues):
            ci_lower[s][q] = mean[s][q] - margin_of_error[s][q]
            ci_higher[s][q] = mean[s][q] + margin_of_error[s][q]

    for q, queue in enumerate(queues):
        with open(os.path.join("projects/pllpifo/plots/microbenchmark/fct/incast/", "packet-drops-" + queue + ".dat"), 'w') as f:
            f.write(f"#size    mean    lower_ci    higher_ci\n")
            for s, size in enumerate(sizes):
                f.write(f"{size} {mean[s][q]} {ci_lower[s][q]} {ci_higher[s][q]}\n")    

if __name__ == "__main__":
    get_metric_data()
    print()