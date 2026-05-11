resource "azurerm_resource_group" "artstore_rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_storage_account" "artstorestorage" {
  name                     = "artstorestorage123"
  resource_group_name      = azurerm_resource_group.artstore_rg.name
  location                 = azurerm_resource_group.artstore_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}