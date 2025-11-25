variable "vnet_name" {
  type        = string
  description = "Name of the virtual network"
  default     = "Sandbox-vnet"
}

variable "resource_group_name" {
  type        = string
  description = "The name of an existing resource group where the storage account lives. When no storage account name is given than the resource group name must be in the Sogeti naming format."
}

variable "location" {
  type = string
}

variable "addressSpace" {
  type    = list(any)
  default = ["10.0.0.0/16"]
}

variable "vnet_dns_servers" {
  type        = list(any)
  description = "DNS for virtual network"
  default     = []
}

variable "tags" {
  type        = map(any)
  description = "A mapping of tags to assign to the resources."
  default     = {}
}
variable "subnets" {
  type = list(object({
    name                                          = string
    address_prefixes                              = string
 }))
}   