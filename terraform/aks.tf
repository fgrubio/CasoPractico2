resource "azurerm_kubernetes_cluster" "myAKS" {
  location            = azurerm_resource_group.rg.location
  name                = "myUnirAKS"
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "uniraks"

  identity {
    type = "SystemAssigned"
  }

  default_node_pool {
    name       = "agentpool"
    vm_size    = var.aks_vm_size
    node_count = var.node_count
  }

  network_profile {
    network_plugin    = "kubenet"
    load_balancer_sku = "standard"
  }

  tags = {      
        environment = "casopractico2"
  }
}

# Permisos de ACRPull para el clúster de Kubernetes de AKS
resource "azurerm_role_assignment" "ra-perm" {
    principal_id = azurerm_kubernetes_cluster.myAKS.identity[0].principal_id
    role_definition_name = "AcrPull"
    scope = azurerm_container_registry.myACR.id
}