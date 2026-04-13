# -----------------------------------------
# Cloudwatch Metric CPU High Creation 
# -----------------------------------------
resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  alarm_name          = "${var.project}-${var.environment}-${var.region}-${var.cpu_high_alram_name}"
  alarm_description   = var.alram_high_description
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 2
  threshold           = var.thresh
  statistic           = "Average"
  period              = 60
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/EC2"
  metric_name = "CPUUtilization"

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }


  alarm_actions = [var.step_out_policy_arn, var.topic_arn]

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.cpu_high_alram_name}" })
}


# -----------------------------------------
# Cloudwatch Metric CPU Low Creation 
# -----------------------------------------
resource "aws_cloudwatch_metric_alarm" "cpu_low" {
  alarm_name          = "${var.project}-${var.environment}-${var.region}-${var.cpu_low_alram_name}"
  alarm_description   = var.alram_low_description
  comparison_operator = "LessThanThreshold"
  threshold           = 30
  evaluation_periods  = 2
  period              = 60
  statistic           = "Average"
  treat_missing_data  = "notBreaching"

  namespace   = "AWs/EC2"
  metric_name = "CPUUtilization"

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }

  alarm_actions = [var.step_out_policy_arn, var.topic_arn]

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.cpu_high_alram_name}" })

}