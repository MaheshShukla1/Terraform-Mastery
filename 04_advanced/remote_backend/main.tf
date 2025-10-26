# Example resource using remote backend
resource "aws_s3_bucket" "state_example" {
  bucket = "remote-state-example"
}