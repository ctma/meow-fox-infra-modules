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

run "test_storage_account_name_at_max_length" {
  command = plan

  variables {
    storage_account_name = "abcdefghijklmnopqrstuvwx"
  }

  assert {
    condition     = azurerm_storage_account.main.name == "abcdefghijklmnopqrstuvwx"
    error_message = "A 24-character lowercase alphanumeric storage account name should be accepted"
  }
}

run "test_storage_account_name_too_long" {
  command = plan

  variables {
    storage_account_name = "abcdefghijklmnopqrstuvwxy"
  }

  expect_failures = [
    var.storage_account_name
  ]
}

run "test_storage_account_name_uppercase" {
  command = plan

  variables {
    storage_account_name = "Teststorage123"
  }

  expect_failures = [
    var.storage_account_name
  ]
}

run "test_storage_account_name_non_alphanumeric" {
  command = plan

  variables {
    storage_account_name = "test-storage123"
  }

  expect_failures = [
    var.storage_account_name
  ]
}
