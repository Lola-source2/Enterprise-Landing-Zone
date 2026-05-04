
variable "rg-hub-spoke" {
  type    = string
  default = "rg-hub-spoke"
}

variable "location" {
  type    = string
  default = "North Europe"
}

# variables.tf
variable "environment" {
  type    = string
  default = "dev"
}

variable "project" {
  type    = string
  default = "CAF Hub Spoke Hybrid Connectivity"
}

variable "owner" {
  type    = string
  default = "Omolola"
}

variable "subscription_id" {
  type      = string
  sensitive = true
}