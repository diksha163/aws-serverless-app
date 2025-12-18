data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/lambda/handler.py"
  output_path = "${path.module}/lambda/lambda.zip"
}

resource "aws_lambda_function" "app" {
  function_name = "${var.app_name}-lambda"
  role = aws_iam_role.lambda_role.arn
  handler = "handler.lambda_handler"
  runtime = "python3.9"
  filename = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  environment {
    variables = {
        TABLE_NAME = aws_dynamodb_table.users.name
    }
  }
}