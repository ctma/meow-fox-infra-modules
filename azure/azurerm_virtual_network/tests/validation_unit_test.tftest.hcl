mock_provider "azurerm" {}

variables {
  environment         = "test"
  region              = "eastus"
  resource_group_name = "test-rg"
  workload            = "test"
  name                = "vnet-test-test-eastus-001"
}

run "test_invalid_name" {
  command = plan

  variables {
    name = "vnet-test-test-eastus"
  }

  expect_failures = [
    var.name
  ]
}

run "test_name_with_hyphenated_environment" {
  command = plan

  variables {
    environment = "integration-test"
    name        = "vnet-test-integration-test-eastus-001"
  }

  assert {
    condition     = azurerm_virtual_network.main.name == "vnet-test-integration-test-eastus-001"
    error_message = "Virtual network names should allow hyphens within the environment component"
  }
}

run "test_invalid_address_space" {
  command = plan

  variables {
    address_space = ["not-a-cidr"]
  }

  expect_failures = [
    var.address_space
  ]
}

run "test_empty_address_space" {
  command = plan

  variables {
    address_space = []
  }

  expect_failures = [
    var.address_space
  ]
}

run "test_custom_dns_servers" {
  command = plan

  variables {
    address_space = ["10.20.0.0/16"]
    dns_servers   = ["10.20.0.4", "10.20.0.5"]
  }

  assert {
    condition     = length(azurerm_virtual_network.main.address_space) == 1 && contains(azurerm_virtual_network.main.address_space, "10.20.0.0/16")
    error_message = "Virtual network should use the custom address space"
  }

  assert {
    condition = (
      length(azurerm_virtual_network.main.dns_servers) == 2 &&
      contains(azurerm_virtual_network.main.dns_servers, "10.20.0.4") &&
      contains(azurerm_virtual_network.main.dns_servers, "10.20.0.5")
    )
    error_message = "Virtual network should use the custom DNS servers"
  }
}
