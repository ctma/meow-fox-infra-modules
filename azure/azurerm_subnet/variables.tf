variable "address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)

  validation {
    condition = length(var.address_prefixes) > 0 && alltrue([
      for prefix in var.address_prefixes : can(cidrhost(prefix, 0))
    ])
    error_message = "Address prefixes must contain at least one valid CIDR block."
  }
}

variable "name" {
  description = "Name of the subnet"
  type        = string

  validation {
    condition     = can(regex("^snet-[a-zA-Z0-9]+[0-9]+$", var.name))
    error_message = "Subnet name must follow the format snet-<function>-<instance>, where the instance is numeric."
  }
}

variable "resource_group_name" {
  description = "Name of the resource group containing the subnet"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the virtual network containing the subnet"
  type        = string
}
