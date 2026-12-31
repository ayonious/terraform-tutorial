# 🪣 Chapter 1: S3

Creates a private S3 bucket (a place to store files in AWS) and uploads one text file to it. It costs practically nothing.

| Resource | What it is |
|---|---|
| `aws_s3_bucket.demo` | A bucket named `terraform-prac-<random suffix>`. AWS blocks public access and encrypts new buckets by default. |
| `aws_s3_object.hello` | A small file, `hello.txt`, inside that bucket |

The main code is in [main.tf](main.tf). See [why there are several files](#-why-are-there-several-tf-files). The code refers to the bucket (`aws_s3_bucket.demo.id`), so Terraform knows to create the bucket first.

## 🚀 Make it work

First finish [chapter 0](../chapter-0-setup/README.md), so that Terraform is installed and you are signed in. Then run these one by one, starting in the main folder of this repo:

```sh
cd chapter-1-s3               # go into this chapter's folder
aws sts get-caller-identity   # check you are signed in, if it fails run: aws login
terraform init                # download the AWS provider, needed only the first time
terraform apply               # shows "2 to add, 0 to change, 0 to destroy", type yes to create them
```

Check that it worked:

```sh
terraform output       # shows the bucket name
terraform state list   # shows the bucket and the file

# print the file from the bucket ("-" means show it here, do not save it)
aws s3 cp "s3://$(terraform output -raw bucket_name)/hello.txt" -
```

The last command should print `Hello from Terraform!`.

## 👆 How to create the same in the AWS console

1. Open [S3](https://console.aws.amazon.com/s3/) and pick the region Stockholm (`eu-north-1`).
2. Choose **Create bucket**.
3. For **Bucket name**, enter `terraform-prac-` and some random numbers. Keep the defaults for the rest.
4. Choose **Create bucket**.
5. Open the bucket, choose **Upload**, and add a file named `hello.txt`.

`terraform destroy` does not delete this bucket. Select it in the list, then choose **Empty** and **Delete**.

## 🧠 What is `terraform.tfstate`?

It is Terraform's memory. The first `terraform apply` creates it, and Terraform keeps it up to date.

It links the names in your code to the real things in AWS:

| In `main.tf` | In `terraform.tfstate` |
|---|---|
| `aws_s3_bucket.demo` | The real bucket, `terraform-prac-<random suffix>` |
| `aws_s3_object.hello` | The real file, `hello.txt` in that bucket |

On every `apply`, Terraform compares your code, this file and what is really in AWS. That is how it knows what to create, change or delete.

- **Do not edit it by hand.** To look inside, use `terraform state list` or `terraform show`.
- **Do not delete it while the bucket exists.** Terraform would forget the bucket. The next `apply` would create a second one.

## 🔐 What is `.terraform.lock.hcl`?

It remembers which version of the AWS provider you use. `terraform init` creates it.

Our code says "any 6.x version is fine". Terraform picks one and writes it here.

Do not edit it by hand. If you want a newer version, run `terraform init -upgrade`.

## 📁 What is the `.terraform` folder?

It is Terraform's download folder. `terraform init` creates it and puts the AWS provider in it, the plugin that [talks to AWS](#-what-is-the-aws-provider). It can be several hundred MB.

These three names look alike, but only `.terraform/` is safe to delete:

| Name | What it is | Commit to git? | Safe to delete? |
|---|---|---|---|
| `.terraform/` | Downloaded plugins | No, it is too big | Yes, then run `terraform init` |
| `.terraform.lock.hcl` | The exact plugin version | Yes, so everyone gets the same version | Better not, you may get a different version |
| `terraform.tfstate` | Memory of what exists in AWS | No, it can contain sensitive values | **No**, not while the resources exist |

## 🗂️ Why are there several `.tf` files?

Only to keep the code tidy. Terraform reads all `.tf` files in the folder as if they were one file.

| File | What is in it |
|---|---|
| `main.tf` | The resources, the things you create. Start reading here. |
| `versions.tf` | Which versions of Terraform and the AWS provider you need |
| `providers.tf` | Settings for the AWS provider, such as the region |
| `variables.tf` | Settings you can change, only in this chapter |
| `outputs.tf` | Values printed after `apply` |

The file names are a habit, not a rule. You can move a block to another file in the same folder, and `terraform plan` shows no changes.

### ❓ What happens if I run `apply` again?

If nothing changed, nothing happens. You do not get a second bucket.

This is because Terraform is **declarative**: your code does not say "create a bucket", it says "one bucket should exist". Each `apply` compares that goal with what already exists, using `terraform.tfstate` and AWS, and only makes up the difference.

**Example 1: you change the text in** `content`**.** The bucket still matches the code, but the file does not. Terraform updates only the file, and shows it as `0 to add, 1 to change, 0 to destroy`.

Some things cannot be changed in place. A bucket cannot be renamed, so if you change `bucket_prefix`, Terraform deletes the bucket and creates a new one. Terraform marks this with `-/+`, so look for that before you type yes.

### ❓ What is the AWS provider?

The **AWS provider** is a plugin that teaches Terraform how to create, change and delete things in AWS. The **AWS CLI** is the `aws` command that you type in the terminal.

| | AWS provider | AWS CLI |
|---|---|---|
| Who uses it | Terraform | You |
| How you get it | `terraform init` downloads it | `brew install awscli` |
| Example | `resource "aws_s3_bucket" "demo"` | `aws s3 ls` |

They share your login: you sign in with `aws login`, and the provider uses it too.

### ❓ What exactly does `terraform destroy` delete?

Only the things this chapter created: the file `hello.txt` and the bucket.

Terraform looks in `terraform.tfstate` and deletes what is listed there. It works backwards: first the file, then the bucket. Your code, other chapters and everything else in your AWS account stay.

Important: It does not destroy anything that is not mentioned in `terraform.tfstate`.

## 🧹 Clean up

```sh
terraform destroy   # delete the bucket and file, type yes to confirm
```

If you added your own files to the bucket, remove them first. See [what exactly it deletes](#-what-exactly-does-terraform-destroy-delete).

Next: [Chapter 2, EC2](../chapter-2-ec2-ami/README.md)
