output "role_arn" {              # a value printed after apply
  value = aws_iam_role.hello.arn # the ARN, the full unique name of the role in AWS
}
