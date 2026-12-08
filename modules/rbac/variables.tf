variable "scope" {
  description = "Azure resource scope"
  type        = string
}

variable "principal_id" {
  description = "Microsoft Entra principal object ID"
  type        = string
}

variable "role_definition_name" {
  description = "Azure built-in role name"
  type        = string
}