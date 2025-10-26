resource "aws_iam_user" "example_user" {
  name = "terraform-user"
  tags = {
    Description = "User created via Terraform"
  }
}