mock_provider "azurerm" {
  mock_resource "azurerm_subnet" {
    defaults = {
      id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-rg/providers/Microsoft.Network/virtualNetworks/test-vnet/subnets/snet-test01"
      name = "snet-test01"
    }
  }
}

override_resource {
  target = azurerm_subnet.main

  values = {
    id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-rg/providers/Microsoft.Network/virtualNetworks/test-vnet/subnets/snet-test01"
    name = "snet-test01"
  }

  override_during = plan
}

variables {
  address_prefixes     = ["10.0.1.0/24"]
  name                 = "snet-test01"
  resource_group_name  = "test-rg"
  virtual_network_name = "test-vnet"
}

run "test_subnet_configuration" {
  command = plan

  assert {
    condition     = azurerm_subnet.main.name == "snet-test01"
    error_message = "Subnet name should match the name input"
  }

  assert {
    condition = (
      azurerm_subnet.main.resource_group_name == "test-rg" &&
      azurerm_subnet.main.virtual_network_name == "test-vnet"
    )
    error_message = "Subnet should use the provided resource group and virtual network"
  }

  assert {
    condition = (
      length(azurerm_subnet.main.address_prefixes) == 1 &&
      contains(azurerm_subnet.main.address_prefixes, "10.0.1.0/24")
    )
    error_message = "Subnet should use the provided address prefixes"
  }
}

run "test_outputs" {
  command = plan

  assert {
    condition     = output.id != ""
    error_message = "Subnet ID output should not be empty"
  }

  assert {
    condition     = output.name == "snet-test01"
    error_message = "Subnet name output should match the mocked resource"
  }
}
