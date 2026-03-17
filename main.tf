resource "azurerm_resource_group" "main" {
  name     = "${var.label_prefix}-h09-rg"
  location = var.region
}

resource "azurerm_kubernetes_cluster" "app" {
  name                = "${var.label_prefix}-aks"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  dns_prefix          = "${var.label_prefix}-aks"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_B2s"

    enable_auto_scaling = true
    min_count           = 1
    max_count           = 3
  }

  identity {
    type = "SystemAssigned"
  }
}