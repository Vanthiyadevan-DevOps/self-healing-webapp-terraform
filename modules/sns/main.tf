# ---------------------------------------------
# SNS Topic Creation for cloudwatch metrics
# ---------------------------------------------
resource "aws_sns_topic" "metric_thres_topic" {
  name = var.asg_metric_thres_topic

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.asg_metric_thres_topic}" })
}

# ---------------------------------------------
# SNS Subcriptions 
# ---------------------------------------------
resource "aws_sns_topic_subscription" "metri_thres_topic_subc" {
  topic_arn = aws_sns_topic.metric_thres_topic.arn
  protocol  = "email"
  endpoint  = var.sns_email_endpoint
}