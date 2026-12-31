output "bucket_name" {          # a value printed after apply
  value = aws_s3_bucket.demo.id # the bucket's full name, including the random suffix
}
