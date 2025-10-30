# Define a simple output for a public IP
# In a real scenario, this would reference an actual resource like aws_instance
output "public_ip" {
  value = var.public_ip_address
  description = "The public IP address"
}

# Define variable for the public IP
variable "public_ip_address" {
  type = string
  default = "1.2.3.4"  # Default value for demonstration
}