import os
import re
import argparse

def update_line_in_file(file_path):
    with open(file_path, 'r') as file:
        content = file.readlines()

    new_content = []

    for line in content:
        if line.startswith('scenario_topology_file='):
            line = re.sub(r"scenario_topology_file=example/topologies/leaf_spine/pFabric_9leaf_4spine_16servers.topology", f"scenario_topology_file=example/topologies/simple/star.topology", line)

        new_content.append(line)

    with open(file_path, 'w') as file:
        file.writelines(new_content)


def update_line_in_directory(root_dir):
    for root, dirs, files in os.walk(root_dir):
        for file in files:
            if file.endswith(".properties"):
                file_path = os.path.join(root, file)
                update_line_in_file(file_path)
                print(f"Updated line in file: {file_path}")


def main():
    parser = argparse.ArgumentParser(description="Update line in .properties files")
    parser.add_argument(
        "root_directory",
        help="Root directory containing .properties files"
    )

    args = parser.parse_args()

    print(f"Root directory: {args.root_directory}")

    update_line_in_directory(args.root_directory)

main()
