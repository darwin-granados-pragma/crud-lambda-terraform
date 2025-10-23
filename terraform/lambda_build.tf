# === CRUD PYTHON ===
resource "aws_lambda_function" "get_python" {
  function_name = "get-python"
  role          = aws_iam_role.lambda_crud_role.arn
  handler       = "get_handler.main"
  runtime       = "python3.12"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.get_python_zip.key

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
    }
  }
}

resource "aws_lambda_function" "post_python" {
  function_name = "post-python"
  role          = aws_iam_role.lambda_crud_role.arn
  handler       = "post_handler.main"
  runtime       = "python3.12"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.post_python_zip.key

  environment {
    variables = {
      TABLE_NAME    = var.dynamodb_table_name
      SQS_QUEUE_URL = aws_sqs_queue.notifications.id
    }
  }
}

resource "aws_lambda_function" "put_python" {
  function_name = "put-python"
  role          = aws_iam_role.lambda_crud_role.arn
  handler       = "put_handler.main"
  runtime       = "python3.12"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.put_python_zip.key

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
    }
  }
}

resource "aws_lambda_function" "delete_python" {
  function_name = "delete-python"
  role          = aws_iam_role.lambda_crud_role.arn
  handler       = "delete_handler.main"
  runtime       = "python3.12"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.delete_python_zip.key

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
    }
  }
}

# === CRUD NODE ===
resource "aws_lambda_function" "get_node" {
  function_name = "get-node"
  role          = aws_iam_role.lambda_crud_role.arn
  handler       = "get_handler.main"
  runtime       = "nodejs20.x"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.get_node_zip.key

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
    }
  }
}

resource "aws_lambda_function" "post_node" {
  function_name = "post-node"
  role          = aws_iam_role.lambda_crud_role.arn
  handler       = "main.handler"
  runtime       = "nodejs20.x"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.post_node_zip.key

  environment {
    variables = {
      TABLE_NAME    = var.dynamodb_table_name
      SQS_QUEUE_URL = aws_sqs_queue.notifications.id
    }
  }
}

resource "aws_lambda_function" "put_node" {
  function_name = "put-node"
  role          = aws_iam_role.lambda_crud_role.arn
  handler       = "put_handler.main"
  runtime       = "nodejs20.x"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.put_node_zip.key

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
    }
  }
}

resource "aws_lambda_function" "delete_node" {
  function_name = "delete-node"
  role          = aws_iam_role.lambda_crud_role.arn
  handler       = "delete_handler.main"
  runtime       = "nodejs20.x"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.delete_node_zip.key

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
    }
  }
}

# === Lambda SES ===
resource "aws_lambda_function" "lambda_ses" {
  function_name = "lambda-ses"
  role          = aws_iam_role.lambda_ses_role.arn
  handler       = "handler.main"
  runtime       = "python3.12"

  s3_bucket = aws_s3_bucket.lambda_bucket.id
  s3_key    = aws_s3_object.lambda_ses_zip.key

  environment {
    variables = {
      SENDER_EMAIL = var.sender_email
    }
  }
}

resource "aws_lambda_event_source_mapping" "sqs_to_worker" {
  event_source_arn = aws_sqs_queue.notifications.arn
  function_name    = aws_lambda_function.lambda_ses.arn
  enabled          = true
}