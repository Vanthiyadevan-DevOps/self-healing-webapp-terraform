output "tg_arn" {
  value = aws_lb_target_group.lb_tg.arn
}
output "tg_name" {
  value = aws_lb_target_group.lb_tg.name
}
output "target_id" {
  value = aws_lb_target_group.lb_tg.id
}

output "lb_tg_grp_arn_suffix" {
  value = aws_lb_target_group.lb_tg.arn_suffix
}