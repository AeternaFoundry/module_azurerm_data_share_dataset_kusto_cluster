resource "azurerm_data_share_dataset_kusto_cluster" "data_share_dataset_kusto_clusters" {
  for_each = var.data_share_dataset_kusto_clusters

  kusto_cluster_id = each.value.kusto_cluster_id
  name             = each.value.name
  share_id         = each.value.share_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

