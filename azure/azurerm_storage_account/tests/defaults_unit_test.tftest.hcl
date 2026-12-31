mock_provider "azurerm" {
  mock_resource "azurerm_storage_account" {
    defaults = {
      id                    = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-rg/providers/Microsoft.Storage/storageAccounts/tfteststorage"
      name                  = "tfteststorage"
      primary_blob_endpoint = "https://tfteststorage.blob.core.windows.net/"
    }
  }
}

override_resource {
  target = azurerm_storage_account.main

  values = {
    id                    = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-rg/providers/Microsoft.Storage/storageAccounts/tfteststorage"
    name                  = "tfteststorage"
    primary_blob_endpoint = "https://tfteststorage.blob.core.windows.net/"
  }

  override_during = plan
}

variables {
  resource_group_location = "eastus"
  resource_group_name     = "test-rg"
  storage_account_name    = "tfteststorage"
  tags = {
    Environment = "test"
  }
}

run "test_defaults" {
  command = plan

  assert {
    condition     = azurerm_storage_account.main.account_tier == "Standard"
    error_message = "Storage account should use the Standard tier by default"
  }

  assert {
    condition     = azurerm_storage_account.main.account_replication_type == "LRS"
    error_message = "Storage account should use LRS replication by default"
  }

  assert {
    condition     = azurerm_storage_account.main.account_kind == "StorageV2"
    error_message = "Storage account should use StorageV2 by default"
  }

  assert {
    condition     = azurerm_storage_account.main.https_traffic_only_enabled == true
    error_message = "HTTPS-only traffic should be enabled by default"
  }

  assert {
    condition     = azurerm_storage_account.main.min_tls_version == "TLS1_2"
    error_message = "Minimum TLS version should be TLS1_2 by default"
  }

  assert {
    condition     = azurerm_storage_account.main.shared_access_key_enabled == false
    error_message = "Shared access keys should be disabled by default"
  }

  assert {
    condition     = azurerm_storage_account.main.public_network_access == "Disabled"
    error_message = "Public network access should be disabled by default"
  }

  assert {
    condition     = azurerm_storage_account.main.allow_nested_items_to_be_public == false
    error_message = "Public nested items should be disabled by default"
  }

  assert {
    condition     = azurerm_storage_account.main.tags["Environment"] == "test"
    error_message = "The Environment tag should be applied to the storage account"
  }
}

run "test_outputs" {
  command = plan

  assert {
    condition     = output.id != ""
    error_message = "Storage account ID output should not be empty"
  }

  assert {
    condition     = output.name == "tfteststorage"
    error_message = "Storage account name output should match the input"
  }

  assert {
    condition     = can(regex("^https://", output.primary_blob_endpoint))
    error_message = "Primary blob endpoint should be an HTTPS URL"
  }
}
