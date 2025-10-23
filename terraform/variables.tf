variable "aws_region" {
  description = "Región de AWS"
  default     = "us-east-1"
}
# directorio donde se almacenarán los ZIPs de las lambdas
variable "lambda_zip_dir" {
  description = "Directorio donde se almacenarán los ZIPs de las lambdas"
  default     = "./build"
}

variable "lambda_get_python_path" {
  default = "../crud-api-multilang-get/python"
}

variable "lambda_get_node_path" {
  default = "../crud-api-multilang-get/nodejs"
}

variable "lambda_post_python_path" {
  default = "../crud-api-multilang-post/python"
}

variable "lambda_post_node_path" {
  default = "../crud-api-multilang-post/nodejs"
}

variable "lambda_put_python_path" {
  default = "../crud-api-multilang-put/python"
}

variable "lambda_put_node_path" {
  default = "../crud-api-multilang-put/nodejs"
}

variable "lambda_delete_python_path" {
  default = "../crud-api-multilang-delete/python"
}

variable "lambda_delete_node_path" {
  default = "../crud-api-multilang-delete/nodejs"
}

variable "lambda_ses_path" {
  default = "../lambda-sends-messages"
}

variable "dynamodb_table_name" {
  type    = string
  default = "users-table"
}

variable "sqs_queue_name" {
  type    = string
  default = "user-notification-queue"
}

variable "sender_email" {
  type    = string
}

variable "stage" {
  type    = string
}