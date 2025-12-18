resource "aws_dynamodb_table" "users" {
    name = var.app_name
    billing_mode = "PAY_PER_REQUEST"
    hash_key = "user_id"

    attribute {
      name = "user_id"
      type = "S"
    }

    tags = {
        environment = "dev"
        project = "serverless-demo"
    }  
}