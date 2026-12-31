# 📸 Chapter 3: your own AMI

Creates an EC2 instance, makes an AMI of it, and starts a second EC2 instance from that AMI.

**This costs money while it is running**: you pay for two EC2 instances, their EBS volumes and public IP addresses, and for storing the AMI's snapshot. Run `terraform destroy` when you are done.

| Resource | What it is |
|---|---|
| `aws_instance.original` | The EC2 instance we make an AMI of |
| `aws_ami_from_instance.demo` | Our own AMI, made from that EC2 instance |
| `aws_instance.copy` | A second EC2 instance, started from our AMI |

The main code is in [main.tf](main.tf). See [why there are several files](../chapter-1-s3/README.md#-why-are-there-several-tf-files) in chapter 1. New to the word AMI? See [what is an AMI](../chapter-2-ec2-ami/README.md#-what-is-an-ami) in chapter 2.

## 🚀 Make it work

First finish [chapter 0](../chapter-0-setup/README.md). Then run these one by one, starting in the main folder of this repo:

```sh
cd chapter-3-custom-ami       # go into this chapter's folder
aws sts get-caller-identity   # check you are signed in, if it fails run: aws login
terraform init                # download the AWS provider, needed only the first time
terraform apply               # shows "3 to add, 0 to change, 0 to destroy", type yes to create them
```

This takes several minutes, because AWS has to copy the EBS volume.

Check that it worked:

```sh
terraform output ami_id                # shows the ID of your AMI
terraform state show aws_instance.copy # the line "ami" should show the same ID
```

## 👆 How to create the same in the AWS console

1. Create an EC2 instance with the [steps in chapter 2](../chapter-2-ec2-ami/README.md#-how-to-create-the-same-in-the-aws-console).
2. Select it under **Instances**, then choose **Actions**, **Image and templates** and **Create image**.
3. For **Image name**, enter `console-prac-image`. Keep the defaults for the rest.
4. Choose **Create image**.
5. Open **AMIs** in the left menu and wait until the AMI is `Available`.
6. Select it, choose **Launch instance from AMI**, and pick the same options as in chapter 2, but keep your own AMI.

**These EC2 instances and the AMI also cost money**, and `terraform destroy` does not delete them. Terminate both EC2 instances. Then select the AMI under **AMIs**, choose **Actions** and **Deregister AMI**, and delete its snapshot too.

## 🧩 How does `resource` work?

`resource` tells Terraform that something should exist. Two words follow it:

```hcl
resource "aws_instance" "copy" { # resource "<type>" "<name>"
```

| Word | What it is | Can you choose it? |
|---|---|---|
| `resource` | A Terraform keyword | No |
| `"aws_instance"` | The type: what to create | No, it must be a type the AWS provider knows |
| `"copy"` | The name: what we call it in our code | Yes, any name you like |

**The type** comes from a fixed list in the [AWS provider docs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs). If you write `"aws_server"`, Terraform stops with an error.

**The name** can use letters, numbers, `_` and `-`, but cannot start with a number. AWS never sees it. The name in the AWS console comes from `tags`.

Type and name together must be unique. That is why this chapter can have two EC2 instances: `aws_instance.original` and `aws_instance.copy`.

You use both words to point to a resource from another place:

```hcl
source_instance_id = aws_instance.original.id # <type>.<name>.<value>, here the ID of the original EC2 instance
```

**Be careful when you rename.** If you change `"copy"` to `"second"`, Terraform thinks it is a different EC2 instance. It deletes the old one and creates a new one.

## 📸 Why make your own AMI?

So that new EC2 instances start with everything already installed.

Imagine you set up an EC2 instance: you install programs and change settings. Without an AMI, you repeat that work for each new EC2 instance. With an AMI, each new EC2 instance starts as a copy.

Our EC2 instance is empty, to keep the chapter small. The steps are the same for an EC2 instance with programs on it.

The copy is made once. If you change the original EC2 instance later, the AMI and the second EC2 instance stay as they are.

**Be careful with secrets.** Passwords and keys on the EC2 instance's EBS volume are copied into the AMI too.

## 💾 AMI or snapshot: what is the difference?

- A **snapshot** is a saved copy of an EBS volume. It holds the files.
- An **AMI** is what you start an EC2 instance from. It points to the snapshot and says how to start the EC2 instance.

**Why do we need both?** A snapshot alone cannot start an EC2 instance. An AMI alone has no files. So when you make an AMI, AWS makes the snapshot for you.

You pay for storing the snapshot, not for the AMI. If you delete an AMI by hand, check that its snapshot is gone too. `terraform destroy` deletes both.

## 🌍 What can you move to another AZ?

An **Availability Zone** (AZ) is one or more data centers inside a region. Stockholm (`eu-north-1`) has three: `eu-north-1a`, `eu-north-1b` and `eu-north-1c`.

| | Where it lives | Use it in another AZ? | Use it in another region? |
|---|---|---|---|
| EC2 instance | One AZ | No, make an AMI and start a new instance there | No, copy its AMI there first |
| EBS volume | One AZ | No, make a snapshot and create a new volume there | No, copy its snapshot there first |
| Snapshot | The whole region | Yes | Only after you copy it there |
| AMI | The whole region | Yes | Only after you copy it there |

So an instance or volume never really moves. You make a copy in the new place, then delete the old one.

## 🧹 Clean up

```sh
terraform destroy   # delete both EC2 instances, the AMI and its snapshot, type yes to confirm
```

Next: [Chapter 4, security groups](../chapter-4-security-group/README.md)
