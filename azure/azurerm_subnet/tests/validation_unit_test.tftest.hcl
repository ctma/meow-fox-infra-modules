mock_provider "azurerm" {}

variables {
  address_prefixes     = ["10.0.1.0/24"]
  name                 = "snet-test01"
  resource_group_name  = "test-rg"
  virtual_network_name = "test-vnet"
}

run "test_invalid_address_prefix" {
  command = plan

  variables {
    address_prefixes = ["not-a-cidr"]
  }

  expect_failures = [
    var.address_prefixes
  ]
}

run "test_invalid_subnet_name_missing_prefix" {
  command = plan

  variables {
    name = "test01"
  }

  expect_failures = [
    var.name
  ]
}

run "test_invalid_subnet_name_missing_instance" {
  command = plan

  variables {
    name = "snet-test"
  }

  expect_failures = [
    var.name
  ]
}

run "test_valid_subnet_name" {
  command = plan

  variables {
    name = "snet-test01"
  }
}

run "test_valid_gateway_subnet_name" {
  command = plan

  variables {
    name = "GatewaySubnet"
  }
}

run "test_valid_azure_firewall_subnet_name" {
  command = plan

  variables {
    name = "AzureFirewallSubnet"
  }
}

run "test_valid_azure_firewall_management_subnet_name" {
  command = plan

  variables {
    name = "AzureFirewallManagementSubnet"
  }
}

run "test_valid_azure_bastion_subnet_name" {
  command = plan

  variables {
    name = "AzureBastionSubnet"
  }
}

run "test_valid_route_server_subnet_name" {
  command = plan

  variables {
    name = "RouteServerSubnet"
  }
}

run "test_empty_address_prefixes" {
  command = plan

  variables {
    address_prefixes = []
  }

  expect_failures = [
    var.address_prefixes
  ]
}
