output "vm_public_ip" {
  value = azurerm_public_ip.vm.ip_address
}

output "vm_ssh_private_key" {
  value     = tls_private_key.vm.private_key_openssh
  sensitive = true # Never print by default. `terraform output -raw vm_ssh_private_key` shows it.
}

output "ssh_command" {
  value = "ssh -i vm_key.pem ${var.admin_username}@${azurerm_public_ip.vm.ip_address}"
}
