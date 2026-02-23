import os
import subprocess
import sys

ROOT_DIR = "projects/p3po/plots2"

for root, _, files in os.walk(ROOT_DIR):
    for file in files:
        if file.endswith(".py"):
            file_path = os.path.join(root, file)

            print(f"Running: {file_path}")

            result = subprocess.run(
                [sys.executable, file_path],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True
            )

            if result.returncode == 0:
                print("  Success")
            else:
                print("  Failed")
                print("  Error output:")
                print(result.stderr)
