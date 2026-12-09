resource "aws_servicecatalog_organizations_access" "servicecatalog_organizations_accesses" {
  for_each = var.servicecatalog_organizations_accesses

  enabled = each.value.enabled

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

