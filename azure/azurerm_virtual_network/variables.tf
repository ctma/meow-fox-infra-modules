variable "address_space" {
  description = "Address prefixes for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]

  validation {
    condition = length(var.address_space) > 0 && alltrue([
      for cidr in var.address_space : can(cidrhost(cidr, 0))
    ])
    error_message = "Address space must contain at least one valid IPv4 CIDR block."
  }
}

variable "dns_servers" {
  description = "Custom DNS server addresses for the virtual network"
  type        = list(string)
  default     = []
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "region" {
  description = "Azure region for the virtual network"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the virtual network"
  type        = string
}

variable "tags" {
  description = "Tags applied to the virtual network"
  type        = map(string)
  default     = {}
}

variable "workload" {
  description = "Name of the workload deployed in the virtual network"
  type        = string
  default     = "default"
}

variable "name" {
  description = "Name of the virtual network"
  type        = string

  validation {
    condition = (
      can(regex("^[a-zA-Z0-9]+(-[a-zA-Z0-9]+)*$", var.workload)) &&
      can(regex("^[a-zA-Z0-9]+(-[a-zA-Z0-9]+)*$", var.environment)) &&
      can(regex("^[a-zA-Z0-9]+(-[a-zA-Z0-9]+)*$", var.region)) &&
      startswith(var.name, "vnet-${var.workload}-${var.environment}-${var.region}-") &&
      can(regex(
        "^[a-zA-Z0-9]+$",
        trimprefix(var.name, "vnet-${var.workload}-${var.environment}-${var.region}-")
      ))
    )
    error_message = "Virtual network name must follow vnet-<workload>-<environment>-<region>-<instance>, using alphanumeric components separated by hyphens."
  }
}
