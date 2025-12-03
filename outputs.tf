# output "app_gateway_public_ip" {
#   value = azurerm_public_ip.pip_appgw.ip_address
# }

output "vm_db_private_ip" {
  value = azurerm_network_interface.nic_db.private_ip_address
}

output "key_vault_uri" {
  value = azurerm_key_vault.kv.vault_uri
}

output "resource_group_id" {
  value = azurerm_resource_group.rg.id
}

output "front_vm_public_ip" {
  value = azurerm_public_ip.pip_front_01.ip_address
}
