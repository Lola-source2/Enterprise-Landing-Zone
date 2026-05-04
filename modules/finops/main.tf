# Cost Management Budget for the subscription


resource "azurerm_consumption_budget_subscription" "caf_project_budget" {
  name            = var.budget_name
  subscription_id = var.subscription_id

  amount     = var.budget_amount
  time_grain = var.budget_time_grain

  time_period {
    start_date = var.budget_start_date
    end_date   = var.budget_end_date
  }

  # Threshold notification greater than 50% of the budget
  notification {
    enabled        = var.budget_enabled
    threshold      = var.budget_notification_threshold_50
    operator       = var.budget_notification_operator
    threshold_type = var.budget_notification_threshold_type

    contact_emails = var.budget_notification_contact_emails
  }

  # Threshold notification greater than 80% of the budget

  notification {
    enabled        = var.budget_enabled
    threshold      = var.budget_notification_threshold
    operator       = var.budget_notification_operator
    threshold_type = var.budget_notification_threshold_type

    contact_emails = var.budget_notification_contact_emails
  }
}
