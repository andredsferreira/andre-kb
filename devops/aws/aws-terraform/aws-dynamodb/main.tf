resource "aws_dynamodb_table" "table" {
  name         = "dynamodb-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "user_id"
  range_key    = "order_id"

  attribute {
    name = "user_id"
    type = "S"
  }

  attribute {
    name = "order_id"
    type = "S"
  }

  # KMS AWS Managed Key
  server_side_encryption {
    enabled = true
    # For a CMK:
    # kms_key_arn = "" 
  }
  
  # PITR is off by default
  # point_in_time_recovery {
  #   enabled = true
  # }

  tags = {
    Name = "dynamodb-table"
  }
}
