# Example backend. Do not use in this repo.
# Replace placeholders when adapting.
terraform {
  backend "s3" {
    bucket         = "terraform-state-<your_bucket>"
    key            = "infra-portfolio/prod/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
    kms_key_id     = "arn:aws:kms:us-east-1:<account_id>:key/<key_id>"
  }
}

