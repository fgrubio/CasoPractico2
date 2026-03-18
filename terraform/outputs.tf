output "private_key" {
  value = tls_private_key.ssh_key.private_key_pem
  sensitive = true
}

output "container_registry_login_server" {
  value = azurerm_container_registry.myACR.login_server
}

output "kube_config" {
  value     = azurerm_kubernetes_cluster.myAKS.kube_config_raw
  sensitive = true
}

output "acr_admin_username" {
  value = azurerm_container_registry.myACR.admin_username
}

output "acr_admin_password" {
  value     = azurerm_container_registry.myACR.admin_password
  sensitive = true
}