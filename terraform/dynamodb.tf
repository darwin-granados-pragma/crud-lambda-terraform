resource "aws_dynamodb_table" "users" {
  name         = var.dynamodb_table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Name  = var.dynamodb_table_name
    Stage = var.stage
  }
}

data "aws_iam_policy_document" "crud_dynamodb_policy" {
  statement {
    actions = [
      "dynamodb:*"
    ]
    resources = [aws_dynamodb_table.users.arn]
    effect    = "Allow"
  }
}

resource "aws_iam_role_policy" "crud_role_dynamodb" {
  name   = "crud-role-dynamodb-${var.stage}"
  role   = aws_iam_role.lambda_crud_role.id
  policy = data.aws_iam_policy_document.crud_dynamodb_policy.json
}

data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "table_resource_policy" {
  statement {
    sid    = "DenyAccessToEveryoneExceptLambda"
    effect = "Deny"
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    actions = [
      "dynamodb:*"
    ]
    resources = [
      aws_dynamodb_table.users.arn,
      "${aws_dynamodb_table.users.arn}/*"
    ]

    condition {
      test     = "StringNotEquals"
      variable = "aws:PrincipalArn"
      values = [
        aws_iam_role.lambda_crud_role.arn,
        data.aws_caller_identity.current.arn
      ]
    }
  }
}

resource "aws_dynamodb_resource_policy" "users_table_policy" {
  resource_arn = aws_dynamodb_table.users.arn
  policy       = data.aws_iam_policy_document.table_resource_policy.json
}