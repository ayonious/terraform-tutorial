resource "aws_iam_role" "hello" {      # an identity with its own permissions
  name = "terraform-practice-iam-role" # the name shown in the AWS console

  assume_role_policy = jsonencode({                 # who may use the role, jsonencode turns this into JSON text
    Version = "2012-10-17"                          # version of the policy language, not a date you change
    Statement = [{                                  # the list of rules, here only one
      Effect    = "Allow"                           # allow what is written below
      Action    = "sts:AssumeRole"                  # "assume" means use the role
      Principal = { Service = "ec2.amazonaws.com" } # who: only EC2 instances
    }]
  })
}

resource "aws_iam_role_policy" "list_buckets" { # the permissions of the role
  name = "list-buckets"                         # the name shown in the AWS console
  role = aws_iam_role.hello.id                  # which role gets these permissions

  policy = jsonencode({                # what the role may do
    Version = "2012-10-17"             # version of the policy language
    Statement = [{                     # the list of rules, here only one
      Effect   = "Allow"               # allow what is written below
      Action   = "s3:ListAllMyBuckets" # see the names of the S3 buckets
      Resource = "*"                   # this action only works with "*", which means everything
    }]
  })
}
