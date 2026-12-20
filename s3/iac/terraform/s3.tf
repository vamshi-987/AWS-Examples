# "my_bucket" is only Terraform's internal label for this resource.
# The real S3 bucket name is set by bucket / bucket_prefix below.
resource "aws_s3_bucket" "my_bucket" {
  # Bucket names are global across all AWS accounts, so let Terraform
  # append a random suffix to keep the name unique.
  bucket_prefix = "my-tf-test-bucket-12345"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}
