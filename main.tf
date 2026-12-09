resource "aws_kendra_query_suggestions_block_list" "kendra_query_suggestions_block_lists" {
  for_each = var.kendra_query_suggestions_block_lists

  index_id    = each.value.index_id
  name        = each.value.name
  role_arn    = each.value.role_arn
  description = each.value.description
  region      = each.value.region
  tags        = each.value.tags
  tags_all    = each.value.tags_all

  source_s3_path {
    bucket = each.value.source_s3_path.bucket
    key    = each.value.source_s3_path.key
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

