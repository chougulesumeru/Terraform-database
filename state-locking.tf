# create a dynaodb table for state locking

resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-state-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    name        = "terraform-state-lock"
    environment = terraform.workspace
    managedBy   = "Terraform"
  }
}
