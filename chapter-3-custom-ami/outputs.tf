output "ami_id" {                       # a value printed after apply
  value = aws_ami_from_instance.demo.id # the ID AWS gave our AMI
}
