variable "peering_name" {
  description = "Name of the VNet peering"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group of the local VNet"
  type        = string
}

variable "local_vnet_name" {
  description = "Local Virtual Network name"
  type        = string
}

variable "remote_vnet_id" {
  description = "ID of the remote Virtual Network"
  type        = string
}