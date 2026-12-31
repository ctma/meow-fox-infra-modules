provider "azurerm" {
  features {}
}

run "integration_test_virtual_network_creation" {
  command = apply

  module {
    source = "./tests/fixtures/full_stack"
  }

  assert {
    condition     = output.resource_group_id != ""
    error_message = "Temporary resource group should be created"
  }

  assert {
    condition     = output.virtual_network_id != ""
    error_message = "Virtual network should be created with a valid ID"
  }

  assert {
    condition     = output.virtual_network_name == "vnet-integration-integration-test-eastus"
    error_message = "Virtual network name should match the integration fixture inputs"
  }
}
