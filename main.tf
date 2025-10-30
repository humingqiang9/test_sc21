# Define a Terraform output for the public IP
output "public_ip" {
  value       = var.public_ip_address
  description = "The public IP address"
  sensitive   = false
}

# Define a variable for the public IP address
variable "public_ip_address" {
  type        = string
  description = "The public IP address to output"
  default     = "127.0.0.1"
}

# Generate a random string for the filename
resource "random_string" "filename" {
  length  = var.filename_length
  special = false
  upper   = false
}

# Create a local file with a random name containing the public IP
resource "local_file" "public_ip_file" {
  filename = "/workspace/public_ip_${random_string.filename.result}.txt"
  content  = var.public_ip_address
}

# Define a variable for the random string resource
variable "filename_length" {
  type        = number
  description = "Length of the random filename"
  default     = 10
}

# Terraform configuration block
terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# Initialize the random provider
provider "random" {}