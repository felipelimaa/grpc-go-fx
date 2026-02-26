output "dynamodb_table_name" {
  description = "Name of the DynamoDB Products table."
  value       = aws_dynamodb_table.products.name
}

output "dynamodb_table_arn" {
  description = "ARN of the DynamoDB Products table."
  value       = aws_dynamodb_table.products.arn
}

output "iam_role_name" {
  description = "Name of the IAM role used by the API."
  value       = aws_iam_role.api_role.name
}

output "iam_role_arn" {
  description = "ARN of the IAM role used by the API."
  value       = aws_iam_role.api_role.arn
}
