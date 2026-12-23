resource "azurerm_storage_account" "lab" {
  name = "jaylabgoodstorage01"
  resource_group_name = "rg-lab"
  location = "uksouth"
  account_tier = "Standard"
  account_replication_type = "GRS"
  allow_nested_items_to_be_public = false
  min_tls_version = "TLS1_0"
  public_network_access_enabled = false
  shared_access_key_enabled = false
  #checkov:skip=CKV2_AZURE_33:No VNET present, public access already off
  #checkov:skip=CKV_AZURE_33:No queues or logs required here
  #checkov:skip=CKV2_AZURE_41:Shared key auth disabled, so key-based SAS links cannot be created
  #checkov:skip=CKV2_AZURE_38:Lab data not critical, recovery not needed
  #checkov:skip=CKV2_AZURE_1:No need for our own key, as Microsoft-managed encryption is on by default
}
