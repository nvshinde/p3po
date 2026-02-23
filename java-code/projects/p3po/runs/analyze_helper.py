import os
import fnmatch
import subprocess
import argparse

queues = ["PIFO", "FIFO"]

def run_analysis(base_path):
    for root, dirs, files in os.walk(base_path):
        for dir in dirs:
            if fnmatch.fnmatch(dir, "seed_*"):
                print(dir)

                for queue in queues:
                    print(queue)
                    run_folder = os.path.join(root, dir, queue)
                    subprocess.run(
                        ["python3", "projects/p3po/runs/problem/analyze.py", run_folder],
                        check=False
                    )

def main():
    parser = argparse.ArgumentParser(description="Run analysis for all seed_* folders")
    parser.add_argument(
        "base_path",
        help="Base directory containing seed_* output folders"
    )

    args = parser.parse_args()
    run_analysis(args.base_path)

if __name__ == "__main__":
    main()
