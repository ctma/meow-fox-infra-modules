mock_provider "azurerm" {
  mock_resource "azurerm_virtual_network" {
    defaults = {
      id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-rg/providers/Microsoft.Network/virtualNetworks/vnet-test-eastus"
      name = "vnet-test-test-eastus-001"
    }
  }
}

override_resource {
  target = azurerm_virtual_network.main

  values = {
    id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-rg/providers/Microsoft.Network/virtualNetworks/vnet-test-eastus"
    name = "vnet-test-test-eastus-001"
  }

  override_during = plan
}

variables {
  environment         = "test"
  region              = "eastus"
  resource_group_name = "test-rg"
  workload            = "test"
  name                = "vnet-test-test-eastus-001"
  tags = {
    ManagedBy = "Terraform"
  }
}

run "test_defaults" {
  command = plan

  assert {
    condition     = length(azurerm_virtual_network.main.address_space) == 1 && contains(azurerm_virtual_network.main.address_space, "10.0.0.0/16")
    error_message = "Virtual network should use 10.0.0.0/16 as the default address space"
  }

  assert {
    condition     = length(azurerm_virtual_network.main.dns_servers) == 0
    error_message = "Virtual network should not configure custom DNS servers by default"
  }

  assert {
    condition     = azurerm_virtual_network.main.location == "eastus"
    error_message = "Virtual network location should match the region input"
  }

  assert {
    condition     = azurerm_virtual_network.main.resource_group_name == "test-rg"
    error_message = "Virtual network should use the resource group input"
  }

  assert {
    condition     = azurerm_virtual_network.main.name == "vnet-test-test-eastus-001"
    error_message = "Virtual network name should follow the required naming convention"
  }

  assert {
    condition     = azurerm_virtual_network.main.tags["environment"] == "test"
    error_message = "Environment tag should be set from the environment input"
  }

  assert {
    condition     = azurerm_virtual_network.main.tags["ManagedBy"] == "Terraform"
    error_message = "Caller tags should be preserved"
  }
}

run "test_outputs" {
  command = plan

  assert {
    condition     = output.id != ""
    error_message = "Virtual network ID output should not be empty"
  }

  assert {
    condition     = output.name == "vnet-test-test-eastus-001"
    error_message = "Virtual network name output should match the mocked resource"
  }
}
