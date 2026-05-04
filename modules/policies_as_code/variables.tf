# Policy Variables

variable "policy_name" {
  type    = string
  default = "Deny-Public_IP-to_VMs"
}

variable "policy_type" {
  type    = string
  default = "Custom"
}

variable "mode" {
  type    = string
  default = "All"
}

variable "display_name" {
  type    = string
  default = "Deny Public IP to Virtual Machines"
}

variable "field_public_ip" {
  type    = string
  default = "type"
}

variable "equals_false" {
  type    = string
  default = "Microsoft.Network/publicIPAddresses"
}

variable "effect_deny" {
  type    = string
  default = "Deny"
}

variable "policy_name_vm_sizes" {
  type    = string
  default = "allowed-vm-sizes"
}

variable "display_name_vm_sizes" {
  type    = string
  default = "Allow only approved VM sizes"
}

variable "field_vm_size" {
  type    = string
  default = "Microsoft.Compute/virtualMachines/sku.name"
}

variable "allowed_vm_sizes_list" {
  type    = list(string)
  default = ["Standard_B1s", "Standard_B2s"]
}

variable "resource_group_spoke_finance_id" {
  type = string
}

variable "resource_group_spoke_marketing_id" {
  type = string
}

variable "rg-hub-spoke" {
  type    = string
  default = "rg-hub-spoke"

}


variable "location" {
  type    = string
  default = "North Europe"
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}