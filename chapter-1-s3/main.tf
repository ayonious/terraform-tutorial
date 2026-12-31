# Bucket names are globally unique, so AWS gets a prefix and Terraform adds a random suffix.
resource "aws_s3_bucket" "demo" {   # "demo" is our name for it, used only inside this code
  bucket_prefix = "terraform-prac-" # start of the bucket name
}

resource "aws_s3_object" "hello" {         # a file inside the bucket
  bucket       = aws_s3_bucket.demo.id     # which bucket to put it in
  key          = "hello.txt"               # file name in the bucket
  content      = "Hello from Terraform!\n" # the text in the file, \n is a line break
  content_type = "text/plain"              # tells browsers it is plain text
}
