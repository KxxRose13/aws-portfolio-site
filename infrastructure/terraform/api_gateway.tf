resource "aws_apigatewayv2_api" "visitor_counter" {
  name                         = "PortfolioVisitorCounterAPI"
  protocol_type                = "HTTP"
  route_selection_expression   = "$request.method $request.path"
  disable_execute_api_endpoint = false
  ip_address_type              = "ipv4"

  cors_configuration {
    allow_credentials = false
    allow_headers     = ["content-type"]
    allow_methods     = ["GET"]

    allow_origins = [
      "https://dz2xvsnr4p3pt.cloudfront.net",
      "http://localhost:8000"
    ]

    expose_headers = ["no"]
    max_age        = 0
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_apigatewayv2_integration" "visitor_counter" {
  api_id = aws_apigatewayv2_api.visitor_counter.id

  integration_type       = "AWS_PROXY"
  integration_method     = "POST"
  integration_uri        = aws_lambda_function.visitor_counter.arn
  connection_type        = "INTERNET"
  payload_format_version = "2.0"
  timeout_milliseconds   = 30000
}

resource "aws_apigatewayv2_route" "visitor_counter" {
  api_id    = aws_apigatewayv2_api.visitor_counter.id
  route_key = "GET /visitor-count"

  authorization_type = "NONE"
  api_key_required   = false

  target = "integrations/${aws_apigatewayv2_integration.visitor_counter.id}"
}

resource "aws_apigatewayv2_stage" "default" {
  api_id = aws_apigatewayv2_api.visitor_counter.id
  name   = "$default"

  auto_deploy = true

  default_route_settings {
    detailed_metrics_enabled = false
  }
}

resource "aws_lambda_permission" "api_gateway" {
  statement_id  = "c1fc3bf4-ad32-5c69-9f0e-3d11e1c4896c"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.visitor_counter.function_name
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_apigatewayv2_api.visitor_counter.execution_arn}/*/*/visitor-count"
}