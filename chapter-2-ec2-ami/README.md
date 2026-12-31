# 💻 Chapter 2: EC2

Creates one EC2 instance, which is a server you rent from AWS. The server is empty: it starts Linux and does nothing else.

**This costs money while it is running**: you pay for the server, its disk and its public IP address. Run `terraform destroy` when you are done.

| Resource | What it is |
|---|---|
| `aws_instance.demo` | A small `t3.micro` server with Amazon Linux |

The main code is in [main.tf](main.tf). See [why there are several files](../chapter-1-s3/README.md#-why-are-there-several-tf-files) in chapter 1.

## 🚀 Make it work

First finish [chapter 0](../chapter-0-setup/README.md). Then run these one by one, starting in the main folder of this repo:

```sh
cd chapter-2-ec2-ami          # go into this chapter's folder
aws sts get-caller-identity   # check you are signed in, if it fails run: aws login
terraform init                # download the AWS provider, needed only the first time
terraform plan                # preview, should end with "1 to add, 0 to change, 0 to destroy"
terraform apply               # create the server, type yes to confirm
```

Check that it worked: open the AWS console, go to EC2, and pick the region Stockholm (`eu-north-1`). The server should have the state `Running`.

## 👆 How to create the same in the AWS console

1. Open [EC2](https://console.aws.amazon.com/ec2/) and pick the region Stockholm (`eu-north-1`).
2. Choose **Launch instance**.
3. Choose these options and keep the defaults for the rest:
   - **Name**: `terraform-prac-demo`
   - **Image (AMI)**: Amazon Linux 2023
   - **Instance type**: `t3.micro`
   - **Key pair**: proceed without a key pair
   - **Firewall**: select existing security group, then `default`
4. Choose **Launch instance**.

**This server also costs money**, and `terraform destroy` does not delete it. Select it under **Instances**, then choose **Instance state** and **Terminate (delete) instance**.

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

The ID is different in every region, and AWS often publishes newer images. In this chapter we simply write one ID in the code. In [chapter 3](../chapter-3-custom-ami/README.md), we make our own image.

## 🧹 Clean up

```sh
terraform destroy   # delete the server and its disk, type yes to confirm
```

Next: [Chapter 3, your own AMI](../chapter-3-custom-ami/README.md)
