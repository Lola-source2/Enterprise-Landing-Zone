
variable "budget_name" {
  type    = string
  default = "caf-project-usage-budget"
}

variable "subscription_id" {
  type      = string
  sensitive = true
}

variable "budget_amount" {
  type    = number
  default = 1000
}

variable "budget_time_grain" {
  type    = string
  default = "Monthly"
}

variable "budget_enabled" {
  type    = bool
  default = true
}

variable "budget_start_date" {
  type    = string
  default = "2026-04-01T00:00:00Z"
}

variable "budget_end_date" {
  type    = string
  default = "2027-01-01T00:00:00Z"
}

variable "budget_notification_threshold" {
  type    = number
  default = 80
}

variable "budget_notification_threshold_50" {
  type    = number
  default = 50
}

variable "budget_notification_operator" {
  type    = string
  default = "GreaterThan"
}

variable "budget_notification_threshold_type" {
  type    = string
  default = "Actual"
}

variable "budget_notification_contact_emails" {
  type    = list(string)
  default = ["oomowon@outlook.com", "omolo@outlook.com"]
}

variable "tags" {
    type        = map(string)
    default     = {}
}