resource "aws_api_gateway_rest_api" "crud_api" {
  name        = "crud-api-multilang"
  description = "API Gateway para lambdas CRUD en Python y NodeJS"
}

# Recurso base /dev
resource "aws_api_gateway_resource" "dev" {
  rest_api_id = aws_api_gateway_rest_api.crud_api.id
  parent_id   = aws_api_gateway_rest_api.crud_api.root_resource_id
  path_part   = "dev"
}

# ruta /dev/python/users
resource "aws_api_gateway_resource" "python" {
  rest_api_id = aws_api_gateway_rest_api.crud_api.id
  parent_id   = aws_api_gateway_resource.dev.id
  path_part   = "python"
}

resource "aws_api_gateway_resource" "users_python" {
  rest_api_id = aws_api_gateway_rest_api.crud_api.id
  parent_id   = aws_api_gateway_resource.python.id
  path_part   = "users"
}

# ruta /dev/node/users
resource "aws_api_gateway_resource" "node" {
  rest_api_id = aws_api_gateway_rest_api.crud_api.id
  parent_id   = aws_api_gateway_resource.dev.id
  path_part   = "node"
}

resource "aws_api_gateway_resource" "users_node" {
  rest_api_id = aws_api_gateway_rest_api.crud_api.id
  parent_id   = aws_api_gateway_resource.node.id
  path_part   = "users"
}

# ruta python y node con path {id}
resource "aws_api_gateway_resource" "users_id_python" {
  rest_api_id = aws_api_gateway_rest_api.crud_api.id
  parent_id   = aws_api_gateway_resource.users_python.id
  path_part   = "{id}"
}

resource "aws_api_gateway_resource" "users_id_node" {
  rest_api_id = aws_api_gateway_rest_api.crud_api.id
  parent_id   = aws_api_gateway_resource.users_node.id
  path_part   = "{id}"
}

# Integrations
# --- GET /dev/python/users ---
resource "aws_api_gateway_method" "get_python" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  resource_id   = aws_api_gateway_resource.users_python.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_python_integration" {
  rest_api_id             = aws_api_gateway_rest_api.crud_api.id
  resource_id             = aws_api_gateway_resource.users_python.id
  http_method             = aws_api_gateway_method.get_python.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.get_python.invoke_arn
}

# --- GET /dev/node/users ---
resource "aws_api_gateway_method" "get_node" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  resource_id   = aws_api_gateway_resource.users_node.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_node_integration" {
  rest_api_id             = aws_api_gateway_rest_api.crud_api.id
  resource_id             = aws_api_gateway_resource.users_node.id
  http_method             = aws_api_gateway_method.get_node.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.get_node.invoke_arn
}

# --- POST /dev/python/users ---
resource "aws_api_gateway_method" "post_python" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  resource_id   = aws_api_gateway_resource.users_python.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "post_python_integration" {
  rest_api_id             = aws_api_gateway_rest_api.crud_api.id
  resource_id             = aws_api_gateway_resource.users_python.id
  http_method             = aws_api_gateway_method.post_python.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.post_python.invoke_arn
}

# --- POST /dev/node/users ---
resource "aws_api_gateway_method" "post_node" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  resource_id   = aws_api_gateway_resource.users_node.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "post_node_integration" {
  rest_api_id             = aws_api_gateway_rest_api.crud_api.id
  resource_id             = aws_api_gateway_resource.users_node.id
  http_method             = aws_api_gateway_method.post_node.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.post_node.invoke_arn
}

# --- PUT /dev/python/users/{id} ---
resource "aws_api_gateway_method" "put_python" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  resource_id   = aws_api_gateway_resource.users_id_python.id
  http_method   = "PUT"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "put_python_integration" {
  rest_api_id             = aws_api_gateway_rest_api.crud_api.id
  resource_id             = aws_api_gateway_resource.users_id_python.id
  http_method             = aws_api_gateway_method.put_python.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.put_python.invoke_arn
}

# --- PUT /dev/node/users/{id} ---
resource "aws_api_gateway_method" "put_node" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  resource_id   = aws_api_gateway_resource.users_id_node.id
  http_method   = "PUT"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "put_node_integration" {
  rest_api_id             = aws_api_gateway_rest_api.crud_api.id
  resource_id             = aws_api_gateway_resource.users_id_node.id
  http_method             = aws_api_gateway_method.put_node.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.put_node.invoke_arn
}

# --- DELETE /dev/python/users/{id} ---
resource "aws_api_gateway_method" "delete_python" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  resource_id   = aws_api_gateway_resource.users_id_python.id
  http_method   = "DELETE"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "delete_python_integration" {
  rest_api_id             = aws_api_gateway_rest_api.crud_api.id
  resource_id             = aws_api_gateway_resource.users_id_python.id
  http_method             = aws_api_gateway_method.delete_python.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.delete_python.invoke_arn
}

# --- DELETE /dev/node/users/{id} ---
resource "aws_api_gateway_method" "delete_node" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  resource_id   = aws_api_gateway_resource.users_id_node.id
  http_method   = "DELETE"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "delete_node_integration" {
  rest_api_id             = aws_api_gateway_rest_api.crud_api.id
  resource_id             = aws_api_gateway_resource.users_id_node.id
  http_method             = aws_api_gateway_method.delete_node.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.delete_node.invoke_arn
}

# Allow invocations from API Gateway to Lambda functions
resource "aws_lambda_permission" "api_permissions" {
  for_each = {
    get_python    = aws_lambda_function.get_python.function_name
    get_node      = aws_lambda_function.get_node.function_name
    post_python   = aws_lambda_function.post_python.function_name
    post_node     = aws_lambda_function.post_node.function_name
    put_python    = aws_lambda_function.put_python.function_name
    put_node      = aws_lambda_function.put_node.function_name
    delete_python = aws_lambda_function.delete_python.function_name
    delete_node   = aws_lambda_function.delete_node.function_name
  }

  statement_id  = "AllowAPIGatewayInvoke-${each.key}"
  action        = "lambda:InvokeFunction"
  function_name = each.value
  principal     = "apigateway.amazonaws.com"
  source_arn = "${aws_api_gateway_rest_api.crud_api.execution_arn}/*/*"
}

# Deploy API Gateway
resource "aws_api_gateway_deployment" "crud_deployment" {
  depends_on = [
    aws_api_gateway_integration.get_python_integration,
    aws_api_gateway_integration.get_node_integration,
    aws_api_gateway_integration.post_python_integration,
    aws_api_gateway_integration.post_node_integration,
    aws_api_gateway_integration.put_python_integration,
    aws_api_gateway_integration.put_node_integration,
    aws_api_gateway_integration.delete_python_integration,
    aws_api_gateway_integration.delete_node_integration
  ]

  rest_api_id = aws_api_gateway_rest_api.crud_api.id

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_integration.get_python_integration.id,
      aws_api_gateway_integration.get_node_integration.id,
      aws_api_gateway_integration.post_python_integration.id,
      aws_api_gateway_integration.post_node_integration.id,
      aws_api_gateway_integration.put_python_integration.id,
      aws_api_gateway_integration.put_node_integration.id,
      aws_api_gateway_integration.delete_python_integration.id,
      aws_api_gateway_integration.delete_node_integration.id
    ]))
  }

  lifecycle {
    create_before_destroy = true
  }
}

# Stage
resource "aws_api_gateway_stage" "crud_stage" {
  rest_api_id   = aws_api_gateway_rest_api.crud_api.id
  deployment_id = aws_api_gateway_deployment.crud_deployment.id
  stage_name    = var.stage

  xray_tracing_enabled = false
  description          = "Stage ${var.stage} para CRUD multilenguaje"
}

