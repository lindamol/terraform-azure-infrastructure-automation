resource "null_resource" "display_linux_hostname" {
  for_each = azurerm_linux_virtual_machine.linux_vm

  depends_on = [
    azurerm_linux_virtual_machine.linux_vm
  ]

  connection {
    type        = "ssh"
    user        = var.admin_username
    private_key = file(var.ssh_private_key_path)
    host        = azurerm_public_ip.linux_pip[each.key].ip_address
    timeout     = "10m"
  }

  provisioner "remote-exec" {
    inline = [
      "hostname"
    ]
  }
}
