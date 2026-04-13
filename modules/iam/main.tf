# -----------------------------------------
# Instance IAM Role Creation for SSM 
# -----------------------------------------
resource "aws_iam_role" "instance_role" {
  name = "${var.project}-${var.environment}-${var.region}-${var.instance_role_name}"
  assume_role_policy = jsonencode(
    {
      Version = "2012-10-17",
      Statement = [{
        Effect = "Allow",
        Principal = {
          Service = "ec2.amazonaws.com"
        },
        Action = "sts:AssumeRole"
      }]
    }
  )

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.instance_role_name}" })
}

# -----------------------------------------
# Instance IAM Role policy Attachment
# -----------------------------------------
resource "aws_iam_role_policy_attachment" "policy_attachment" {
  role       = aws_iam_role.instance_role.id
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}


# -----------------------------------------
# Instance Profile Creation
# -----------------------------------------
resource "aws_iam_instance_profile" "instance_profile" {
  name = "${var.project}-${var.environment}-${var.region}-${var.instance_profile_name}"
  role = aws_iam_role.instance_role.name
}
