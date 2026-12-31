variable "resource_group_location" {
  description = "Azure region for the storage account"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the storage account"
  type        = string
}

variable "storage_account_access_tier" {
  description = "Access tier for hot, cool, cold, or premium storage"
  type        = string
  default     = "Hot"

  validation {
    condition     = contains(["Hot", "Cool", "Cold", "Smart", "Premium"], var.storage_account_access_tier)
    error_message = "storage_account_access_tier must be one of: Hot, Cool, Cold, Smart, Premium"
  }
}

variable "storage_account_allow_nested_items_to_be_public" {
  description = "Whether nested blob items can be configured for public access"
  type        = bool
  default     = false
}

variable "storage_account_cross_tenant_replication_enabled" {
  description = "Whether cross-tenant replication is enabled"
  type        = bool
  default     = false
}

variable "storage_account_default_to_oauth_authentication" {
  description = "Whether Azure AD OAuth authentication is the default for data operations"
  type        = bool
  default     = true
}

variable "storage_account_https_traffic_only_enabled" {
  description = "Whether requests must use HTTPS"
  type        = bool
  default     = true
}

variable "storage_account_is_hns_enabled" {
  description = "Whether hierarchical namespace is enabled for Data Lake Storage Gen2"
  type        = bool
  default     = true
}

variable "storage_account_kind" {
  description = "Kind of storage account"
  type        = string
  default     = "StorageV2"

  validation {
    condition     = contains(["Storage", "StorageV2", "BlobStorage", "FileStorage", "BlockBlobStorage"], var.storage_account_kind)
    error_message = "storage_account_kind must be one of: Storage, StorageV2, BlobStorage, FileStorage, BlockBlobStorage"
  }
}

variable "storage_account_min_tls_version" {
  description = "Minimum supported TLS version"
  type        = string
  default     = "TLS1_2"
}

variable "storage_account_name" {
  description = "Globally unique name of the storage account"
  type        = string

  validation {
    condition     = length(var.storage_account_name) <= 24 && can(regex("^[a-z0-9]+$", var.storage_account_name))
    error_message = "storage_account_name must be at most 24 characters and contain only lowercase letters and numbers."
  }
}

variable "storage_account_public_network_access" {
  description = "Whether public network access is enabled"
  type        = string
  default     = "Disabled"

  validation {
    condition     = contains(["Enabled", "Disabled"], var.storage_account_public_network_access)
    error_message = "storage_account_public_network_access must be one of: Enabled, Disabled"
  }
}

variable "storage_account_replication_type" {
  description = "Storage account replication strategy"
  type        = string
  default     = "LRS"

  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS"], var.storage_account_replication_type)
    error_message = "storage_account_replication_type must be one of: LRS, GRS, RAGRS, ZRS, GZRS"
  }
}

variable "storage_account_shared_access_key_enabled" {
  description = "Whether shared access keys are enabled"
  type        = bool
  default     = false
}

variable "storage_account_tier" {
  description = "Performance tier of the storage account"
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Standard", "Premium"], var.storage_account_tier)
    error_message = "storage_account_tier must be one of: Standard, Premium"
  }
}

variable "tags" {
  description = "Tags applied to the storage account"
  type        = map(string)
  default     = {}
}