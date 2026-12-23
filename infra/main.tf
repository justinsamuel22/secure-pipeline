resource "azurerm_storage_account" "bad" {
  name = "jaylabbadstorage01"
  resource_group_name = "rg-lab"
  location = "uksouth"
  account_tier = "Standard"
  account_replication_type = "LRS"
  allow_nested_item_to_be_public = true
  min_tls_version = "TLS1_0"
  public_network_access_enabled = true
}
