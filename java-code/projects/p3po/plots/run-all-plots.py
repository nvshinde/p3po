import os
import subprocess

ROOT_DIR = "projects/p3po/plots"

for root, _, files in os.walk(ROOT_DIR):
    for file in files:
        if file.endswith(".gnuplot"):
            file_path = os.path.join(root, file)
            print(f"Running: {file_path}")
            subprocess.run(["gnuplot", file_path])
