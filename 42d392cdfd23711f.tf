# Terraform configuration for a virtual machine
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# AWS Virtual Machine (EC2 Instance) resource
resource "aws_instance" "web_server" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI (us-west-2 region)
  instance_type = "t2.micro"
  
  tags = {
    Name = "web-server-vm"
  }
  
  # Optional: Add key pair for SSH access
  # key_name = "your-key-pair-name"
  
  # Optional: Configure security group
  # vpc_security_group_ids = [aws_security_group.web_server_sg.id]
}

# Output the VM details
output "instance_id" {
  value = aws_instance.web_server.id
  description = "ID of the virtual machine instance"
}

output "instance_public_ip" {
  value = aws_instance.web_server.public_ip
  description = "Public IP address of the virtual machine"
}
