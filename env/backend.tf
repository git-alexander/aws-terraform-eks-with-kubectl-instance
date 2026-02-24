terraform {
  backend "s3" {
    bucket         = "vijaydurai-terraform-state-bucket"
    key            = "aws-eks/terraform.tfstate" # Terraform will create this path
    region         = "us-west-2"
    encrypt        = true
    dynamodb_table = "terraform-lock" # This enables state locking
  }
}

