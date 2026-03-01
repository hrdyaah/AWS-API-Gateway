resource "aws_api_gateway_rest_api" "api" {
  name = "level2-api"
}

resource "aws_api_gateway_resource" "countries" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "countries"
}

resource "aws_api_gateway_resource" "country_name" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_resource.countries.id
  path_part   = "{name}"
}

resource "aws_api_gateway_method" "countries_get" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.country_name.id
  http_method   = "GET"
  authorization = "NONE"

  request_parameters = {
    "method.request.path.name" = true
  }
}

resource "aws_api_gateway_integration" "countries_integration" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.country_name.id
  http_method = aws_api_gateway_method.countries_get.http_method

  integration_http_method = "GET"
  type                    = "HTTP"
  uri                     = "https://restcountries.com/v3.1/name/{name}"

  request_parameters = {
    "integration.request.path.name" = "method.request.path.name"
  }
}

resource "aws_api_gateway_deployment" "deployment" {
  rest_api_id = aws_api_gateway_rest_api.api.id

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.countries.id,
      aws_api_gateway_resource.country_name.id,
      aws_api_gateway_method.countries_get.id,
      aws_api_gateway_integration.countries_integration.id,
      aws_api_gateway_resource.json.id,
      aws_api_gateway_resource.json_todo.id,
      aws_api_gateway_method.json_get.id,
      aws_api_gateway_integration.json_integration.id,
      aws_api_gateway_resource.weather.id,
      aws_api_gateway_method.weather_get.id,
      aws_api_gateway_integration.weather_integration.id
    ]))
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "v1" {
  stage_name    = "v1"
  rest_api_id   = aws_api_gateway_rest_api.api.id
  deployment_id = aws_api_gateway_deployment.deployment.id
}

resource "aws_api_gateway_resource" "json" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "json"
}

resource "aws_api_gateway_resource" "json_todo" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_resource.json.id
  path_part = "{proxy+}"
}

resource "aws_api_gateway_method" "json_get" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.json_todo.id
  http_method   = "GET"
  authorization = "NONE"

  request_parameters = {
    "method.request.path.proxy" = true
  }
}

resource "aws_api_gateway_integration" "json_integration" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.json_todo.id
  http_method = aws_api_gateway_method.json_get.http_method

  integration_http_method = "GET"
  type                    = "HTTP"
  uri                     = "https://jsonplaceholder.typicode.com/{proxy}"

  request_parameters = {
   "integration.request.path.proxy" = "method.request.path.proxy"
  }
}

resource "aws_api_gateway_resource" "weather" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "weather"
}

resource "aws_api_gateway_method" "weather_get" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.weather.id
  http_method   = "GET"
  authorization = "NONE"

  request_parameters = {
  "method.request.querystring.latitude"  = true
  "method.request.querystring.longitude" = true
  "method.request.querystring.hourly"    = false
 }
}

resource "aws_api_gateway_integration" "weather_integration" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.weather.id
  http_method = aws_api_gateway_method.weather_get.http_method

  integration_http_method = "GET"
  type                    = "HTTP"
  uri                     = "https://api.open-meteo.com/v1/forecast"

  request_parameters = {
  "integration.request.querystring.latitude"  = "method.request.querystring.latitude"
  "integration.request.querystring.longitude" = "method.request.querystring.longitude"
  "integration.request.querystring.hourly"    = "method.request.querystring.hourly"
}
}

resource "aws_api_gateway_method_response" "countries_200" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.country_name.id
  http_method = aws_api_gateway_method.countries_get.http_method
  status_code = "200"

  response_models = {
    "application/json" = "Empty"
  }
}

resource "aws_api_gateway_integration_response" "countries_200" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.country_name.id
  http_method = aws_api_gateway_method.countries_get.http_method
  status_code = aws_api_gateway_method_response.countries_200.status_code
}

resource "aws_api_gateway_method_response" "json_200" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.json_todo.id
  http_method = aws_api_gateway_method.json_get.http_method
  status_code = "200"

  response_models = {
    "application/json" = "Empty"
  }
}

resource "aws_api_gateway_method_response" "weather_200" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.weather.id
  http_method = aws_api_gateway_method.weather_get.http_method
  status_code = "200"

  response_models = {
    "application/json" = "Empty"
  }
}

resource "aws_api_gateway_integration_response" "json_200" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.json_todo.id
  http_method = aws_api_gateway_method.json_get.http_method
  status_code = aws_api_gateway_method_response.json_200.status_code
}

resource "aws_api_gateway_integration_response" "weather_200" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.weather.id
  http_method = aws_api_gateway_method.weather_get.http_method
  status_code = aws_api_gateway_method_response.weather_200.status_code
}

