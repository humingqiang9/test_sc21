# Terraform Configuration for Public IP Output

This Terraform configuration defines an output for a public IP address and saves it to a file with a random name.

## Files

- `main.tf`: Main Terraform configuration
- `terraform.tfvars`: Variable definitions
- Generated files: `public_ip_<random_string>.txt` containing the public IP

## Usage

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Plan the deployment:
   ```bash
   terraform plan
   ```

3. Apply the configuration:
   ```bash
   terraform apply
   ```

4. Check the output:
   ```bash
   terraform output public_ip
   ```

The public IP will be saved to a file with a name like `public_ip_abcd1234.txt` in the workspace directory.