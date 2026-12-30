mock_provider "azurerm" {}

variables {
  resource_group_location = "eastus"
  resource_group_name     = "test-rg"
  storage_account_name    = "tfteststorage"
}

run "test_invalid_tier" {
  command = plan

  variables {
    storage_account_tier = "Basic"
  }

  expect_failures = [
    var.storage_account_tier
  ]
}

run "test_invalid_replication_type" {
  command = plan

  variables {
    storage_account_replication_type = "INVALID"
  }

  expect_failures = [
    var.storage_account_replication_type
  ]
}

run "test_invalid_account_kind" {
  command = plan

  variables {
    storage_account_kind = "InvalidKind"
  }

  expect_failures = [
    var.storage_account_kind
  ]
}

run "test_invalid_access_tier" {
  command = plan

  variables {
    storage_account_access_tier = "Archive"
  }

  expect_failures = [
    var.storage_account_access_tier
  ]
}

run "test_invalid_public_network_access" {
  command = plan

  variables {
    storage_account_public_network_access = "Unknown"
  }

  expect_failures = [
    var.storage_account_public_network_access
  ]
}
