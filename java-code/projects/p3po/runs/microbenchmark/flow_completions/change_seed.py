import os
import re

def update_seed_in_file(file_path, new_seed):
    # Read the content of the file
    with open(file_path, 'r') as file:
        content = file.readlines()

    new_content = []
    
    for line in content:
        # Update the 'seed' line
        if line.startswith('seed='):
            line = f"seed={new_seed}\n"
        
        # Update the 'run_folder_base_dir' line
        elif line.startswith('run_folder_base_dir='):
            # Find and replace the seed in the run_folder_base_dir
            line = re.sub(r"seed_\d+", f"seed_{new_seed}", line)
        
        # Append the updated or unchanged line
        new_content.append(line)
    
    # Write the updated content back to the file
    with open(file_path, 'w') as file:
        file.writelines(new_content)

def update_seeds_in_directory(root_dir, new_seed):
    # Walk through the directory and look for .properties files
    for root, dirs, files in os.walk(root_dir):
        for file in files:
            if file.endswith(".properties"):
                file_path = os.path.join(root, file)
                print(file)
                update_seed_in_file(file_path, new_seed)
                print(f"Updated seed in file: {file_path}")

# Define the directory containing the properties files
root_directory = "projects/p3po/runs/microbenchmark/flow_completions"  # Replace with the path to your directory
new_seed_value = os.getenv("SEED_VAL")
print(f"Seed val: {new_seed_value}")
update_seeds_in_directory(root_directory, new_seed_value)

# Update seeds in all
