# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example provider - in real usage you'd specify your cloud provider
    # such as aws, azure, google, etc.
  }
}

# Example virtual machine resource (generic example)
resource "null_resource" "virtual_machine" {
  # This is a placeholder - in a real scenario you would use 
  # a specific provider resource like aws_instance, azurerm_virtual_machine, etc.
  
  triggers = {
    always_run = "${timestamp()}"
  }
  
  # Example of what might be in a VM resource
  connection {
    type = "ssh"
    user = "admin"
    host = "10.0.0.1"
  }
  
  provisioner "remote-exec" {
    inline = [
      "echo 'Virtual machine setup'",
      "apt-get update"
    ]
  }
}

# Output the VM details
output "vm_id" {
  value = null_resource.virtual_machine.id
  description = "The ID of the virtual machine"
}