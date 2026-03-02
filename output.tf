#configure terraform output file
output "users_table_name" {
  description = "name of the users dynamodb table"
  value       = aws_dynamodb_table.user_on_demand.name
}

output "users_table_arn" {
  description = "ARN number of the dynamodb table"
  value       = aws_dynamodb_table.user_on_demand.arn
}
