resource "aws_iam_role" "lambda_crud_role" {
  name               = "lambda_crud_role"
  assume_role_policy = file("${path.module}/lambda_policies/assume_role_policy.json")
}

resource "aws_iam_role_policy" "lambda_crud_policy" {
  name   = "lambda_crud_policy"
  role   = aws_iam_role.lambda_crud_role.id
  policy = file("${path.module}/lambda_policies/lambda_basic_policy.json")
}

resource "aws_iam_role" "lambda_ses_role" {
  name               = "lambda_ses_role"
  assume_role_policy = file("${path.module}/lambda_policies/assume_role_policy.json")
}

resource "aws_iam_role_policy" "lambda_ses_policy" {
  name   = "lambda_ses_policy"
  role   = aws_iam_role.lambda_ses_role.id
  policy = file("${path.module}/lambda_policies/lambda_ses_policy.json")
}

