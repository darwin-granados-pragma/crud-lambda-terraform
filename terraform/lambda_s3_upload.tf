resource "aws_s3_object" "get_python_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "get_python.zip"
  source = data.archive_file.get_python.output_path
  etag   = filemd5(data.archive_file.get_python.output_path)
}

resource "aws_s3_object" "get_node_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "get_node.zip"
  source = data.archive_file.get_node.output_path
  etag   = filemd5(data.archive_file.get_node.output_path)
}

resource "aws_s3_object" "post_python_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "post_python.zip"
  source = data.archive_file.post_python.output_path
  etag   = filemd5(data.archive_file.post_python.output_path)
}

resource "aws_s3_object" "post_node_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "post_node.zip"
  source = data.archive_file.post_node.output_path
  etag   = filemd5(data.archive_file.post_node.output_path)
}

resource "aws_s3_object" "put_python_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "put_python.zip"
  source = data.archive_file.put_python.output_path
  etag   = filemd5(data.archive_file.put_python.output_path)
}

resource "aws_s3_object" "put_node_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "put_node.zip"
  source = data.archive_file.put_node.output_path
  etag   = filemd5(data.archive_file.put_node.output_path)
}

resource "aws_s3_object" "delete_python_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "delete_python.zip"
  source = data.archive_file.delete_python.output_path
  etag   = filemd5(data.archive_file.delete_python.output_path)
}

resource "aws_s3_object" "delete_node_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "delete_node.zip"
  source = data.archive_file.delete_node.output_path
  etag   = filemd5(data.archive_file.delete_node.output_path)
}

resource "aws_s3_object" "lambda_ses_zip" {
  bucket = aws_s3_bucket.lambda_bucket.id
  key    = "lambda_ses.zip"
  source = data.archive_file.lambda_ses.output_path
  etag   = filemd5(data.archive_file.lambda_ses.output_path)
}