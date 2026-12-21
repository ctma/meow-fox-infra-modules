variable "storage_account_name" {
  type = string
}

variable "storage_naming_standard" {
  type = string
}

variable "storage_account_tier" {
  type    = string
  default = "Standard"

  validation {
    condition     = contains(["Standard", "Premium"], var.storage_account_tier)
    error_message = "storage_account_tier must be one of: Standard, Premium"
  }
}

variable "storage_account_replication_type" {
  type    = string
  default = "LRS"

  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS"], var.storage_account_replication_type)
    error_message = "storage_account_replication_type must be one of: LRS, GRS, RAGRS, ZRS, GZRS"
  }
}

variable "tags" {
  type = map(string)
}

variable "resource_group_name" {
  type = string
}

variable "resource_group_location" {
  type = string
}

variable "storage_account_kind" {
  type    = string
  default = "StorageV2"

  validation {
    condition     = contains(["Storage", "StorageV2", "BlobStorage", "FileStorage", "BlockBlobStorage"], var.storage_account_kind)
    error_message = "storage_account_kind must be one of: Storage, StorageV2, BlobStorage, FileStorage, BlockBlobStorage"
  }
}

variable "storage_account_cross_tenant_replication_enabled" {
  type    = bool
  default = false
}

variable "storage_account_https_traffic_only_enabled" {
  type    = bool
  default = true
}

variable "storage_account_allow_blob_public_access" {
  type    = bool
  default = false
}

variable "storage_account_min_tls_version" {
  type    = string
  default = "TLS1_2"
}

variable "storage_account_access_tier" {
  type    = string
  default = "Hot"

  validation {
    condition     = contains(["Hot", "Cool", "Cold", "Smart", "Premium"], var.storage_account_access_tier)
    error_message = "storage_account_access_tier must be one of: Hot, Cool, Cold, Smart, Premium"
  }
}

variable "storage_account_allow_nested_items_to_be_public" {
  type    = bool
  default = false
}

variable "storage_account_shared_access_key_enabled" {
  type    = bool
  default = false
}

variable "storage_account_public_network_access" {
  type    = string
  default = "Disabled"

  validation {
    condition     = contains(["Enabled", "Disabled"], var.storage_account_public_network_access)
    error_message = "storage_account_public_network_access must be one of: Enabled, Disabled"
  }
}

variable "storage_account_default_to_oauth_authentication" {
  type    = bool
  default = true
}

variable "storage_account_is_hns_enabled" {
  type        = bool
  default     = true
  description = "Hierarchical namespace (HNS) enabled for the storage account. Required for Data Lake Storage Gen2. Only support StorageV2 or BlockBlobStorage account kind."
}