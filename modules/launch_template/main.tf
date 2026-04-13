# data "aws_ami" "ubuntu_ami" {
#   executable_users = ["self"]
#   most_recent = true
#   owners = ["self"]

#   filter {
#     name = "name"
#     values = ["ubuntu/images/hvm-ssd/ubuntu-noble-24.04-amd64-server-*"]
#   }

#   filter {
#     name = "virtualization-type"
#     values = ["hvm"]
#   }
#   filter {
#     name = "root-device-type"
#     values = ["ebs"]
#   }
# }
# ---------------------------------
# Launch Template Creation
# ---------------------------------
resource "aws_launch_template" "lt_conf" {
  # image_id = data.aws_ami.ubuntu_ami.id
  image_id      = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
  user_data     = filebase64("${path.module}/nginx.sh")

  vpc_security_group_ids = [var.security_grp_id]

  iam_instance_profile {
    name = var.instance_profile_name
  }

  monitoring {
    enabled = true
  }

  block_device_mappings {
    device_name = "/dev/sda1"

    ebs {
      volume_size           = "8"
      volume_type           = "gp3"
      delete_on_termination = true
      encrypted             = true
    }
  }

  # EC2 instance tags
  tag_specifications {
    resource_type = var.resource_type
    tags          = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-EC2" })
  }
  # EBS volume tags
  tag_specifications {
    resource_type = "volume"
    tags          = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-EBS" })
  }


  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-LT" })
}

