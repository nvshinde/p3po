import os
import re
import argparse

def update_seed_in_file(file_path, new_seed):
    with open(file_path, 'r') as file:
        content = file.readlines()

    new_content = []

    for line in content:
        if line.startswith('seed='):
            line = f"seed={new_seed}\n"
        elif line.startswith('run_folder_base_dir='):
            line = re.sub(r"seed_\d+", f"seed_{new_seed}", line)

        new_content.append(line)

    with open(file_path, 'w') as file:
        file.writelines(new_content)


def update_seeds_in_directory(root_dir, new_seed):
    for root, dirs, files in os.walk(root_dir):
        for file in files:
            if file.endswith(".properties"):
                file_path = os.path.join(root, file)
                update_seed_in_file(file_path, new_seed)
                print(f"Updated seed in file: {file_path}")


def main():
    parser = argparse.ArgumentParser(description="Update seed values in .properties files")
    parser.add_argument(
        "root_directory",
        help="Root directory containing .properties files"
    )
    parser.add_argument(
        "--seed",
        help="Seed value to use (defaults to SEED_VAL env var)",
        default=os.getenv("SEED_VAL")
    )

    args = parser.parse_args()

    if not args.seed:
        raise ValueError("Seed value must be provided via --seed or SEED_VAL environment variable")

    print(f"Root directory: {args.root_directory}")
    print(f"Seed val: {args.seed}")

    update_seeds_in_directory(args.root_directory, args.seed)

main()
