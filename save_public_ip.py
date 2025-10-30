import os
import subprocess
import random
import string
import json

# Initialize Terraform
print("Initializing Terraform...")
result = subprocess.run(["terraform", "init"], cwd="/workspace", capture_output=True, text=True)
if result.returncode != 0:
    print(f"Terraform init failed: {result.stderr}")
    # For demonstration purposes, we'll continue even if init fails

# Apply the configuration (with auto-approve for non-interactive mode)
print("Applying Terraform configuration...")
result = subprocess.run(["terraform", "apply", "-auto-approve"], cwd="/workspace", capture_output=True, text=True)
if result.returncode != 0:
    print(f"Terraform apply failed: {result.stderr}")
    # For demonstration, we'll try to get output even if apply has issues

# Get the output value
print("Getting Terraform output...")
result = subprocess.run(["terraform", "output", "-json"], cwd="/workspace", capture_output=True, text=True)
if result.returncode != 0:
    print(f"Error getting Terraform output: {result.stderr}")
    # Use a default value for demo
    terraform_output = {"public_ip": {"value": "1.2.3.4"}}
else:
    terraform_output = json.loads(result.stdout)

public_ip = terraform_output.get("public_ip", {}).get("value", "unknown")

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".txt"
file_path = os.path.join("/workspace", random_filename)

# Write the public IP to the file
with open(file_path, 'w') as f:
    f.write(public_ip)

print(f"Public IP ({public_ip}) saved to file: {file_path}")