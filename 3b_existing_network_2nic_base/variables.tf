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

# Existing Resource Group

variable "rg_name" {
  description = "Existing resource group name"
  default     = "demo_rg"
}


# Existing Vnet

variable "vnet_name" {
  description = "Existing virtual network name"
  default = "vnet"
}

variable "subnets" {
  description = "Existing subnet names"  
  type = set(string)
  default = ["management", "external"]
}


# BIG-IP admin user name
# Lab admin password is randomly generated and stored in local.admin_password.
variable "admin_username" {
  type    = string
  default = "azureuser"
}
