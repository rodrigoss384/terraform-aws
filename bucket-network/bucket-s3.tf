resource "aws_s3_bucket" "bucket_terraform-remote-state" {
  bucket = "bucket-terraform-remote-state-rodrigo-estudante384"
}

resource "aws_s3_bucket_versioning" "bucket_terraform-remote-state" {
  bucket = aws_s3_bucket.bucket_terraform-remote-state.id

  versioning_configuration {
    status = "Enabled"
  }
}