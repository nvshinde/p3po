import math
import numpy as np
import os
import fnmatch
from scipy import stats

confidence_level = 0.95
base_path = "projects/p3po/outputs/vary_load/STAR/wfq"

data_mining_lambdas = ["60000", "120000", "240000", "360000", "500000"]
web_search_lambdas = ["10", "30", "50", "70", "90"]

queues = ["PIFO", "P3PO", "PPIFO", "SIFTER", "SPPIFO", "AIFO", "RIFO", "FIFO"]

def get_metric_data(metric, workload):
    if workload == "data_mining_workload":
        lambdas = data_mining_lambdas
    else:
        lambdas = web_search_lambdas

    mean = [[0 for _ in range(len(queues))] for _ in range(len(lambdas))]
    sd = [[0 for _ in range(len(queues))] for _ in range(len(lambdas))]
    sem = [[0 for _ in range(len(queues))] for _ in range(len(lambdas))]

    sample_count = 0

    for root, dirs, files in os.walk(base_path):
        for dir in dirs:
            if fnmatch.fnmatch(dir, "seed_*"):
                print(dir)
                sample_count += 1

                for l, lambda_ in enumerate(lambdas):
                    for q, queue in enumerate(queues):
                        file = os.path.join(root, dir, lambda_, queue + "/analysis/flow_completion.statistics")
                        r = open(file, 'r')
                        lines = r.readlines()
                        for i, line in enumerate(lines):
                            if metric in line:
                                mean[l][q] += (float) (line.split("=")[1].split("\n")[0])
                                break
                        r.close()
    
    for l, lambda_ in enumerate(lambdas):
        for q, queue in enumerate(queues):
            mean[l][q] /= sample_count

    for root, dirs, files in os.walk(base_path):
        for dir in dirs:
            if fnmatch.fnmatch(dir, "seed_*"):
                for l, lambda_ in enumerate(lambdas):
                    for q, queue in enumerate(queues):
                        file = os.path.join(root, dir, lambda_, queue + "/analysis/flow_completion.statistics")
                        r = open(file, 'r')
                        lines = r.readlines()
                        for i, line in enumerate(lines):
                            if metric in line:
                                value = (float) (line.split("=")[1].split("\n")[0])
                                sd[l][q] += (value - mean[l][q]) ** 2
                                break
                        r.close()
    
    for l, lambda_ in enumerate(lambdas):
        for q, queue in enumerate(queues):
            sd[l][q] = math.sqrt(sd[l][q] / (sample_count - 1))
            sem[l][q] = sd[l][q] / math.sqrt(sample_count)
        
    z_value = stats.norm.ppf(1 - (1 - confidence_level)/2)

    margin_of_error = [[0 for _ in range(len(queues))] for _ in range(len(lambdas))]
    for l, lambda_ in enumerate(lambdas):
        for q, queue in enumerate(queues):
            margin_of_error[l][q] = z_value * sem[l][q]

    ci_lower = [[0 for _ in range(len(queues))] for _ in range(len(lambdas))]
    ci_higher = [[0 for _ in range(len(queues))] for _ in range(len(lambdas))]

    for l, lambda_ in enumerate(lambdas):
        for q, queue in enumerate(queues):
            ci_lower[l][q] = mean[l][q] - margin_of_error[l][q]
            ci_higher[l][q] = mean[l][q] + margin_of_error[l][q]

    for q, queue in enumerate(queues):
        with open(os.path.join("projects/p3po/plots/vary_load/STAR/wfq/", workload, metric + "_" + queue + ".dat"), 'w') as f:
            f.write(f"#lambda    mean    lower_ci    higher_ci\n")
            for l, lambda_ in enumerate(lambdas):
                f.write(f"{lambda_} {mean[l][q]} {ci_lower[l][q]} {ci_higher[l][q]}\n")    

if __name__ == "__main__":
    metrics = ["10KB_mean_end_to_end_delay_ns", "10KB_mean_fct_ms", "10KB_median_end_to_end_delay_ns", "10KB_median_fct_ms", "10KB_throughput_mean_Gbps", "10KB_throughput_median_Gbps", 
    "20KB_mean_end_to_end_delay_ns", "20KB_mean_fct_ms", "20KB_median_end_to_end_delay_ns", "20KB_median_fct_ms", "20KB_throughput_mean_Gbps", "20KB_throughput_median_Gbps", 
    "30KB_mean_end_to_end_delay_ns", "30KB_mean_fct_ms", "30KB_median_end_to_end_delay_ns", "30KB_median_fct_ms", "30KB_throughput_mean_Gbps", "30KB_throughput_median_Gbps", 
    "50KB_mean_end_to_end_delay_ns", "50KB_mean_fct_ms", "50KB_median_end_to_end_delay_ns", "50KB_median_fct_ms", "50KB_throughput_mean_Gbps", "50KB_throughput_median_Gbps", 
    "80KB_mean_end_to_end_delay_ns", "80KB_mean_fct_ms", "80KB_median_end_to_end_delay_ns", "80KB_median_fct_ms", "80KB_throughput_mean_Gbps", "80KB_throughput_median_Gbps", 
    "200KB-1MB_mean_end_to_end_delay_ns", "200KB-1MB_mean_fct_ms", "200KB-1MB_median_end_to_end_delay_ns", "200KB-1MB_median_fct_ms", "200KB-1MB_throughput_mean_Gbps", "200KB-1MB_throughput_median_Gbps", 
    "all_mean_end_to_end_delay_ns", "all_mean_fct_ms", "all_median_end_to_end_delay_ns", "all_median_fct_ms", "all_throughput_mean_Gbps", "all_throughput_median_Gbps",
    "gt_1MB-2MB_mean_end_to_end_delay_ns", "gt_1MB-2MB_mean_fct_ms", "gt_1MB-2MB_median_end_to_end_delay_ns", "gt_1MB-2MB_median_fct_ms", "gt_1MB-2MB_throughput_mean_Gbps", "gt_1MB-2MB_throughput_median_Gbps",
    "gt_2MB-5MB_mean_end_to_end_delay_ns", "gt_2MB-5MB_mean_fct_ms", "gt_2MB-5MB_median_end_to_end_delay_ns", "gt_2MB-5MB_median_fct_ms", "gt_2MB-5MB_throughput_mean_Gbps", "gt_2MB-5MB_throughput_median_Gbps",
    "gt_5MB-10MB_mean_end_to_end_delay_ns", "gt_5MB-10MB_mean_fct_ms", "gt_5MB-10MB_median_end_to_end_delay_ns", "gt_5MB-10MB_median_fct_ms", "gt_5MB-10MB_throughput_mean_Gbps", "gt_5MB-10MB_throughput_median_Gbps"]
    for metric in metrics:
        for workload in ["websearch"]:
            get_metric_data(metric, workload)
            print()