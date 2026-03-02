#simply dynamodb table (PAY_PER_REQUEST)

resource "aws_dynamodb_table" "user_on_demand" {
  name         = "${var.project_name}-dynamodb-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "userID"

  attribute {
    name = "userID"
    type = "S"
  }

  tags = {
    name        = "${var.project_name}-dynamodb-demo-table"
    environment = terraform.workspace
    managedBy   = "Terraform"
  }
}

resource "aws_dynamodb_table" "orders_provisioned" {
  name           = "dynamodb-demo-table"
  billing_mode   = "PROVISIONED"
  read_capacity  = 10
  write_capacity = 5
  hash_key       = "orderID"

  attribute {
    name = "orderID"
    type = "S"
  }

  tags = {
    name        = "dynamodb-demo-table"
    environment = terraform.workspace
    managedBy   = "Terraform"
  }
}
