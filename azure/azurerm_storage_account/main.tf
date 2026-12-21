resource "azurerm_storage_account" "azure_storage_account" {
  name                             = var.storage_account_name
  resource_group_name              = var.resource_group_name
  location                         = var.resource_group_location
  account_tier                     = var.storage_account_tier
  account_replication_type         = var.storage_account_replication_type
  account_kind                     = var.storage_account_kind
  cross_tenant_replication_enabled = var.storage_account_cross_tenant_replication_enabled
  https_traffic_only_enabled       = var.storage_account_https_traffic_only_enabled
  access_tier                      = var.storage_account_access_tier
  min_tls_version                  = var.storage_account_min_tls_version
  tags                             = var.tags
  allow_nested_items_to_be_public  = var.storage_account_allow_nested_items_to_be_public
  shared_access_key_enabled        = var.storage_account_shared_access_key_enabled
  public_network_access            = var.storage_account_public_network_access
  default_to_oauth_authentication  = var.storage_account_default_to_oauth_authentication
  is_hns_enabled                   = var.storage_account_is_hns_enabled
}
