resource "azurerm_storage_mover_project" "storage_mover_projects" {
  for_each = var.storage_mover_projects

  name             = each.value.name
  storage_mover_id = each.value.storage_mover_id
  description      = each.value.description

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

