resource "aws_sns_topic" "drift_alerts" {
  name = "terraform-drift-alerts-${var.environment}"
}

resource "aws_sns_topic_subscription" "drift_email" {
  topic_arn = aws_sns_topic.drift_alerts.arn
  protocol  = "email"
  endpoint  = "inder0610@gmail.com"
}

resource "aws_iam_role_policy" "allow_drift_publish" {
  name = "allow-drift-sns-publish"
  role = "Workloadaws"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "sns:Publish"
      Resource = aws_sns_topic.drift_alerts.arn
    }]
  })
}