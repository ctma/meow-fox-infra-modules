provider "azurerm" {
  features {}
}

variables {
  resource_group_location = "eastus"
  storage_account_tier    = "Standard"

  tags = {
    Environment = "integration-test"
    ManagedBy   = "Terraform"
  }
}

run "integration_test_storage_account_creation" {
  command = apply

  assert {
    condition     = azurerm_storage_account.main.id != ""
    error_message = "Storage account should be created with a valid ID"
  }

  assert {
    condition     = azurerm_storage_account.main.name == var.storage_account_name
    error_message = "Storage account name should match the integration test input"
  }

  assert {
    condition     = azurerm_storage_account.main.primary_blob_endpoint != ""
    error_message = "Storage account should expose a primary blob endpoint"
  }

  assert {
    condition     = azurerm_storage_account.main.tags["Environment"] == "integration-test"
    error_message = "Integration test environment tag should be applied"
  }

  assert {
    condition     = azurerm_storage_account.main.https_traffic_only_enabled == true
    error_message = "Integration test storage account should enforce HTTPS"
  }

  assert {
    condition     = azurerm_storage_account.main.public_network_access == "Disabled"
    error_message = "Integration test storage account should disable public network access"
  }
}
