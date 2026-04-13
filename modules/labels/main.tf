locals {
  parts = compact(concat([var.project, var.environment, var.name], var.attributes))

  full_name = join(var.delimiter, locals.parts)

  merged_tags = merge(var.tags, var.extra_tags, { (var.name_tag_key) = locals.full_name })
}

