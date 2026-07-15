resource "aws_key_pair" "mykp" {
  key_name   = "my-key"
  public_key = file("~/.ssh/mejit.pub")
}