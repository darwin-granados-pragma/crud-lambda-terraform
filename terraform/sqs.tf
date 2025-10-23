resource "aws_sqs_queue" "notifications" {
  name                       = var.sqs_queue_name
  visibility_timeout_seconds = 30
  message_retention_seconds  = 86400
}

data "aws_iam_policy_document" "sqs_policy_doc" {
  statement {
    sid    = "Allow-Specific-Principals"
    effect = "Allow"
    actions = [
      "sqs:SendMessage",
      "sqs:ReceiveMessage",
      "sqs:DeleteMessage",
      "sqs:GetQueueAttributes"
    ]
    resources = [aws_sqs_queue.notifications.arn]
    principals {
      type = "AWS"
      identifiers = [
        aws_iam_role.lambda_crud_role.arn,
        aws_iam_role.lambda_ses_role.arn,
        data.aws_caller_identity.current.arn
      ]
    }
  }

  statement {
    sid    = "Deny-All-Others"
    effect = "Deny"
    actions = [
      "sqs:*"
    ]
    resources = [aws_sqs_queue.notifications.arn]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "ArnNotEquals"
      variable = "aws:PrincipalArn"
      values = [
        aws_iam_role.lambda_crud_role.arn,
        aws_iam_role.lambda_ses_role.arn,
        data.aws_caller_identity.current.arn
      ]
    }
  }
}

resource "aws_sqs_queue_policy" "policy" {
  queue_url = aws_sqs_queue.notifications.id
  policy    = data.aws_iam_policy_document.sqs_policy_doc.json
}
