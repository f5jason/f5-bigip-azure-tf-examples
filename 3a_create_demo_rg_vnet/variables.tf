# Variables

# Tags
variable "tags" {
  description = "Environment tags for objects"
  type        = map(string)
  default = {
    "owner"       = "f5email"
    "application" = "f5app"
    "environment" = "f5env"
    "costcenter"  = "f5costcenter"
    "group"       = "f5group"
  }
}

# Prefix for objects being created
variable "prefix" {
  description = "This value is inserted at the beginning of each Azure object (alpha-numeric, no special character)"
  type        = string
  default     = "f5tfdemo"
}

# Location
variable "location" {
  description = "Azure location"
  type        = string
  default     = ""
}

# Networking
variable "vnet_name" {
  description = "Existing virtual network name"
  default     = "demo_vnet"
}

# VNets
variable "vnet_cidrs" {
  description = "VNet subnets (CIDR)"
  type        = map(map(string))
  default = {
    main_vnet = {
      "vnet"        = "10.1.0.0/16"
      "management"  = "10.1.1.0/24"
      "external"    = "10.1.10.0/24"
      "internal"    = "10.1.20.0/24"
      "application" = "10.1.30.0/24"
    }

  }
}
