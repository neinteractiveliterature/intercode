terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = ">= 4.0"
    }
  }
}

data "aws_region" "current" {}
data "aws_caller_identity" "current" {}

# ---------------------------------------------------------------------------
# SQS queues (consumed by Shoryuken for background job processing)
# ---------------------------------------------------------------------------

resource "aws_sqs_queue" "dead_letter" {
  name             = "${var.name}_dead_letter"
  max_message_size = 1048576
}

resource "aws_sqs_queue" "default" {
  name = "${var.name}_default"
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dead_letter.arn
    maxReceiveCount     = 1
  })
}

resource "aws_sqs_queue" "mailers" {
  name = "${var.name}_mailers"
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dead_letter.arn
    maxReceiveCount     = 1
  })
}

resource "aws_sqs_queue" "ahoy" {
  name = "${var.name}_ahoy"
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dead_letter.arn
    maxReceiveCount     = 1
  })
}

# ---------------------------------------------------------------------------
# CloudWatch alarm — fires when the oldest message in any of this deployment's queues is > 10 min
# ---------------------------------------------------------------------------

resource "aws_sns_topic" "alarms" {
  name = "${var.name}-alarms"
}

resource "aws_sns_topic_subscription" "alarms_email" {
  for_each = var.alarm_email_destinations

  topic_arn = aws_sns_topic.alarms.arn
  protocol  = "email"
  endpoint  = each.value
}

locals {
  # The queues that Shoryuken works, keyed by their ids in the queue backup alarm
  worked_queue_names = {
    default = aws_sqs_queue.default.name
    mailers = aws_sqs_queue.mailers.name
    ahoy    = aws_sqs_queue.ahoy.name
    # Created by the app's release task rather than here
    cloudwatch_scheduler = "${var.name}_cloudwatch_scheduler"
  }
}

resource "aws_cloudwatch_metric_alarm" "queue_backup" {
  alarm_name          = "${var.name} queue backup"
  alarm_description   = "Oldest message in ${var.name} SQS queue is older than 10 minutes."
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 5
  datapoints_to_alarm = 5
  threshold           = 600

  alarm_actions = [aws_sns_topic.alarms.arn]

  metric_query {
    id          = "oldest"
    label       = "Oldest message age in queue"
    expression  = "MAX([${join(", ", keys(local.worked_queue_names))}])"
    return_data = true
  }

  # Each queue is listed by name because other deployments in the same AWS account have queues of their own
  dynamic "metric_query" {
    for_each = local.worked_queue_names

    content {
      id = metric_query.key

      metric {
        namespace   = "AWS/SQS"
        metric_name = "ApproximateAgeOfOldestMessage"
        dimensions  = { QueueName = metric_query.value }
        stat        = "Maximum"
        period      = 300
      }
    }
  }
}

# Jobs land here after a single failed attempt unless they retry themselves, and SQS discards them after a few days
resource "aws_cloudwatch_metric_alarm" "dead_letter" {
  alarm_name          = "${var.name} dead letter queue"
  alarm_description   = "There are failed jobs in the ${aws_sqs_queue.dead_letter.name} SQS queue."
  namespace           = "AWS/SQS"
  metric_name         = "ApproximateNumberOfMessagesVisible"
  dimensions          = { QueueName = aws_sqs_queue.dead_letter.name }
  statistic           = "Maximum"
  period              = 300
  evaluation_periods  = 1
  comparison_operator = "GreaterThanThreshold"
  threshold           = 0
  # SQS stops publishing metrics for a queue that has been idle for a while
  treat_missing_data = "notBreaching"

  alarm_actions = [aws_sns_topic.alarms.arn]
}

# ---------------------------------------------------------------------------
# S3 bucket for uploaded CMS content and product images
# ---------------------------------------------------------------------------

resource "aws_s3_bucket" "uploads" {
  bucket = var.s3_bucket_name
}

# New buckets refuse ACLs until their ownership controls allow them
resource "aws_s3_bucket_ownership_controls" "uploads" {
  bucket = aws_s3_bucket.uploads.bucket

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "uploads" {
  bucket = aws_s3_bucket.uploads.bucket
  acl    = "private"

  depends_on = [aws_s3_bucket_ownership_controls.uploads]
}

resource "aws_s3_bucket_cors_configuration" "uploads" {
  bucket = aws_s3_bucket.uploads.bucket

  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["GET", "PUT"]
    allowed_origins = ["*"]
    expose_headers = [
      "Origin",
      "Content-Type",
      "Content-MD5",
      "Content-Disposition",
    ]
    max_age_seconds = 3000
  }
}
