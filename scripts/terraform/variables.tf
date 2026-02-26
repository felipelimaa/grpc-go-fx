variable "aws_region" {
  description = "AWS region to deploy resources into."
  type        = string
  default     = "us-east-1"
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB Products table."
  type        = string
  default     = "products"
}

variable "environment" {
  description = "Deployment environment label (e.g. local, staging, production)."
  type        = string
  default     = "local"
}

variable "iam_role_name" {
  description = "Name of the IAM role used by the grpc-go-fx API."
  type        = string
  default     = "grpc-go-fx-api-role"
}
