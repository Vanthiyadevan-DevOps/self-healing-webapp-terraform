# output "ubuntu_ami_id" {
#   value = data.aws_ami.ubuntu_ami.id
# }

output "launch_template_id" {
  value = aws_launch_template.lt_conf.id
}
output "launch_template_name" {
  value = aws_launch_template.lt_conf.name
}
output "launch_template_version" {
  value = aws_launch_template.lt_conf.latest_version
}
