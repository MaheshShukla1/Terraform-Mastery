terraform {
  backend "s3" {
    bucket         = "terraform-state-bucket"  # Create this S3 bucket first
    key            = "global/state/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"  # Create DynamoDB table with Partition Key: LockID (String)
    encrypt        = true
  }
}