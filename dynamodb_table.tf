#simply dynamodb table (PAY_PER_REQUEST)

resource "aws_dynamodb_table" "user_on_demand" {
    name= "dynamodb-demo-table"
    billing_mode= "PAY_PER_REQUEST"
    hash_key = "userID"

    attribute {
        name= "userID"
        type="S"
    }

    tags= {
        name= "dynamodb-demo-table"
        environment= terraform.workspace
        managedBy= "Terraform"
    }
}