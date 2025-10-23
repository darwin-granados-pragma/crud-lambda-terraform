resource "aws_cloudwatch_log_group" "lambda_get_python" {
  name              = "/aws/lambda/get-python"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "lambda_post_python" {
  name              = "/aws/lambda/post-python"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "lambda_put_python" {
  name              = "/aws/lambda/put-python"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "lambda_delete_python" {
  name              = "/aws/lambda/delete-python"
  retention_in_days = 14
}