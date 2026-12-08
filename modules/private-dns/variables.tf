variable "zone_name" {
  description = "Private DNS Zone name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "virtual_network_id" {
  description = "Virtual Network resource ID"
  type        = string
}

variable "link_name" {
  description = "Virtual Network link name"
  type        = string
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}