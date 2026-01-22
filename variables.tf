variable "name" {
  description = "Storage account name (3-24 chars, lowercase letters + numbers only). Must be globally unique."
  type        = string
}

variable "resource_group_name" {
  description = "Target resource group name."
  type        = string
}

variable "location" {
  description = "Azure region (e.g., eastus)."
  type        = string
}

variable "account_tier" {
  description = "Storage tier."
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Standard", "Premium"], var.account_tier)
    error_message = "account_tier must be Standard or Premium."
  }
}

variable "replication_type" {
  description = "Replication type."
  type        = string
  default     = "LRS"
  validation {
    condition     = contains(["LRS", "ZRS", "GRS", "GZRS", "RAGRS", "RAGZRS"], var.replication_type)
    error_message = "replication_type must be a valid Azure replication option."
  }
}

variable "tags" {
  description = "Common tags applied to resources."
  type        = map(string)
  default     = {}
}

# Optional: diagnostics to Log Analytics
variable "log_analytics_workspace_id" {
  description = "If set, enables diagnostic settings to this Log Analytics workspace."
  type        = string
  default     = null
}

# Optional: private endpoint for blob
variable "enable_private_endpoint" {
  description = "If true, creates a private endpoint for the blob subresource and disables public network access."
  type        = bool
  default     = false
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID for the private endpoint (required if enable_private_endpoint = true)."
  type        = string
  default     = null
}

variable "private_dns_zone_id_blob" {
  description = "Private DNS zone ID for privatelink.blob.core.windows.net (required if enable_private_endpoint = true)."
  type        = string
  default     = null
}
