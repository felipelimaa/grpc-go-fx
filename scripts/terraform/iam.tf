# ── IAM Role ───────────────────────────────────────────────────────────────────

data "aws_iam_policy_document" "assume_role" {
  statement {
    sid     = "AllowEC2Assume"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "api_role" {
  name               = var.iam_role_name
  assume_role_policy = data.aws_iam_policy_document.assume_role.json

  tags = {
    Name        = var.iam_role_name
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

# ── DynamoDB Access Policy ─────────────────────────────────────────────────────

data "aws_iam_policy_document" "dynamodb_access" {
  statement {
    sid    = "DynamoDBProductsAccess"
    effect = "Allow"

    actions = [
      "dynamodb:GetItem",
      "dynamodb:PutItem",
      "dynamodb:UpdateItem",
      "dynamodb:DeleteItem",
      "dynamodb:Query",
      "dynamodb:Scan",
      "dynamodb:DescribeTable",
    ]

    resources = [
      aws_dynamodb_table.products.arn,
    ]
  }
}

resource "aws_iam_policy" "dynamodb_access" {
  name        = "${var.iam_role_name}-dynamodb-policy"
  description = "Grants the grpc-go-fx API access to the Products DynamoDB table."
  policy      = data.aws_iam_policy_document.dynamodb_access.json

  tags = {
    Name        = "${var.iam_role_name}-dynamodb-policy"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

# ── Attach Policy to Role ──────────────────────────────────────────────────────

resource "aws_iam_role_policy_attachment" "api_dynamodb" {
  role       = aws_iam_role.api_role.name
  policy_arn = aws_iam_policy.dynamodb_access.arn
}
