data "archive_file" "get_python" {
  type        = "zip"
  source_dir  = var.lambda_get_python_path
  output_path = "${var.lambda_zip_dir}/get_python.zip"
}

data "archive_file" "get_node" {
  type        = "zip"
  source_dir  = var.lambda_get_node_path
  output_path = "${var.lambda_zip_dir}/get_node.zip"
}

data "archive_file" "post_python" {
  type        = "zip"
  source_dir  = var.lambda_post_python_path
  output_path = "${var.lambda_zip_dir}/post_python.zip"
}

data "archive_file" "post_node" {
  type        = "zip"
  source_dir  = var.lambda_post_node_path
  output_path = "${var.lambda_zip_dir}/pst_nd_main.zip"
}

data "archive_file" "put_python" {
  type        = "zip"
  source_dir  = var.lambda_put_python_path
  output_path = "${var.lambda_zip_dir}/put_python.zip"
}

data "archive_file" "put_node" {
  type        = "zip"
  source_dir  = var.lambda_put_node_path
  output_path = "${var.lambda_zip_dir}/put_node.zip"
}

data "archive_file" "delete_python" {
  type        = "zip"
  source_dir  = var.lambda_delete_python_path
  output_path = "${var.lambda_zip_dir}/delete_python.zip"
}

data "archive_file" "delete_node" {
  type        = "zip"
  source_dir  = var.lambda_delete_node_path
  output_path = "${var.lambda_zip_dir}/delete_node.zip"
}

data "archive_file" "lambda_ses" {
  type        = "zip"
  source_dir  = var.lambda_ses_path
  output_path = "${var.lambda_zip_dir}/lambda_ses.zip"
}