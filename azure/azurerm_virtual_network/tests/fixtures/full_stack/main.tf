terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }
}

resource "azurerm_resource_group" "main" {
  name     = "tf-test-vnet-integration"
  location = "eastus"

  tags = {
    Environment = "integration-test"
    ManagedBy   = "Terraform"
  }
}

module "virtual_network" {
  source = "../../.."

  address_space       = ["10.50.0.0/16"]
  dns_servers         = ["10.50.0.4", "10.50.0.5"]
  environment         = "integration-test"
  region              = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  workload            = "integration"
  name                = "vnet-integration-integration-test-eastus-001"
  tags = {
    ManagedBy = "Terraform"
  }
}

output "resource_group_id" {
  description = "ID of the temporary resource group"
  value       = azurerm_resource_group.main.id
}

output "virtual_network_id" {
  description = "ID of the virtual network"
  value       = module.virtual_network.id
}

output "virtual_network_name" {
  description = "Name of the virtual network"
  value       = module.virtual_network.name
}
