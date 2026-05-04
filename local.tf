# Tags

locals {
  tags = {
    environment = var.environment
    project     = var.project
    owner       = var.owner
  }
}