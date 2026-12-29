# 💻 Chapter 2: EC2

Creates one EC2 instance, which is a server you rent from AWS. The server is empty: it starts Linux and does nothing else.

**This costs money while it is running**: you pay for the server, its disk and its public IP address. Run `terraform destroy` when you are done.

| Resource | What it is |
|---|---|
| `aws_instance.demo` | A small `t3.micro` server with Amazon Linux |

The code is in [main.tf](main.tf).

## 🚀 Make it work

First finish [chapter 0](../chapter-0-setup/README.md). Then run these one by one, starting in the main folder of this repo:

```sh
cd chapter-2-ec2-ami          # go into this chapter's folder
aws sts get-caller-identity   # check you are signed in, if it fails run: aws login
terraform init                # download the AWS provider, needed only the first time
terraform plan                # preview, should end with "1 to add, 0 to change, 0 to destroy"
terraform apply               # create the server, type yes to confirm
```

Check that it worked:

```sh
# ask AWS for the state of the server
aws ec2 describe-instances --region eu-north-1 \
  --instance-ids "$(terraform output -raw instance_id)" \
  --query 'Reservations[].Instances[].State.Name' --output text
```

The last command should print `running`. You can also see the server in the AWS console, under EC2, in the region Stockholm (`eu-north-1`).

## 🔮 What does `terraform plan` do?

It shows what `apply` would do, but changes nothing in AWS. Use it to check your code before you create or change something.

Each line in the plan starts with a symbol: create (`+`), delete (`-`), change (`~`), or delete and create again (`-/+`).

**Example:** change `Name` in `main.tf` and run `terraform plan`. It shows `~` and `0 to add, 1 to change, 0 to destroy`. Your server still has the old name until you run `apply`.

`apply` shows the same preview before it asks for your yes. `plan` is for when you only want to look.

## 🧰 Other useful commands

These do not change anything in AWS:

| Command | What it does |
|---|---|
| `terraform fmt` | Tidies up the spacing in your `.tf` files |
| `terraform state list` | Shows only the names of what Terraform created |
| `terraform plan -destroy` | Shows what `destroy` would delete |

## 💿 What is an AMI?

It is the system image a server starts from, here Amazon Linux. Each image has an ID, such as `ami-0a925b514f77b3e1e`.

The ID is different in every region, and AWS often publishes newer images. In this chapter we simply write one ID in the code. In [chapter 3](../chapter-3-data/README.md), Terraform finds the latest one for us.

## 🧹 Clean up

```sh
terraform destroy   # delete the server and its disk, type yes to confirm
```

Next: [Chapter 3, data](../chapter-3-data/README.md)
