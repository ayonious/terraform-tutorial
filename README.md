# 🚀 Terraform Quickstart

Learn the basics of Terraform on AWS in small chapters, by writing and running real code.

## 💡 Why this repo?

I got fed up with looking for short learning material on Terraform. There are plenty of websites, video tutorials and paid courses, but I learn best by practicing with code, one small step at a time.

I don't need a 20-minute video on why running `terraform apply` twice doesn't create everything twice. I need [a few lines of text](chapter-1-s3/README.md#-what-happens-if-i-run-apply-again) that explain it. If you feel the same way, this is for you.

Each chapter adds something new to the one before, but stays small enough to grasp in one go. I don't claim this is the best course out there, but if you want to learn the basics, I believe it's an amazing place to start.

## 📚 Chapters

| Chapter | What it creates | What you learn | Cost |
|---|---|---|---|
| [0. Setup](chapter-0-setup/README.md) | Nothing | Installing the tools and signing in to AWS | Free |
| [1. S3](chapter-1-s3/README.md) | A private bucket with one text file | The basic commands, running `apply` again, and the files Terraform creates | Practically nothing |
| [2. EC2](chapter-2-ec2-ami/README.md) | One empty server | `terraform plan`, and what an AMI is | **Billed while it is running** |
| [3. Your own AMI](chapter-3-custom-ami/README.md) | An EC2 instance, an AMI of it, and a second EC2 instance from that AMI | Making your own AMI, how it differs from a snapshot, and how `resource` works | **Billed while it is running** |
| [4. Security groups](chapter-4-security-group/README.md) | An EC2 instance with a web page, behind a security group | What a security group is, and how its rules work | **Billed while it is running** |
| [5. IAM](chapter-5-iam/README.md) | A role that may only list S3 buckets | What roles and policies are, and how AWS decides who may do what | Free |

## 🧭 How to use it

1. Get the code:

   ```sh
   git clone https://github.com/ayonious/terraform-tutorial.git
   cd terraform-tutorial
   ```

2. Do [chapter 0](chapter-0-setup/README.md) first. You need an AWS account, and the install commands are for macOS.
3. Go through the chapters in order. Read the chapter's README, then its `.tf` files, starting with `main.tf`. Nearly every line has a comment.
4. Run `terraform destroy` at the end of each chapter, so you don't keep paying for it.

Chapters 1 to 5 are separate projects, each in its own folder. You can create and delete one without touching the others.
