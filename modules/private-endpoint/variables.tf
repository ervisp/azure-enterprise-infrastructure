variable "private_endpoint_name" {
  description = "Private Endpoint name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subnet_id" {
  description = "Subnet resource ID"
  type        = string
}

variable "private_connection_resource_id" {
  description = "Target Azure resource ID"
  type        = string
}

variable "subresource_names" {
  description = "Target service subresources"
  type        = list(string)
}

variable "private_dns_zone_ids" {
  description = "Private DNS Zone IDs"
  type        = list(string)
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}