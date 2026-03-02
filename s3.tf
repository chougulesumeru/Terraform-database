# configure s3 bucket for remote backend
resource "aws_s3_bucket" "remote_backend" {
  bucket = "terraform-state-lock"

  tags = {
    name        = "terraform-state-lock"
    environment = terraform.workspace
  }
}
