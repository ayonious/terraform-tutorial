# 🧱 Chapter 4: security groups

Creates an EC2 instance with a small web page, and a security group, which is a firewall. The security group lets visitors reach the page and blocks everything else.

**This costs money while it is running**: you pay for the EC2 instance, its EBS volume and its public IP address. The security group is free. Run `terraform destroy` when you are done.

| Resource | What it is |
|---|---|
| `aws_security_group.web` | The security group |
| `aws_vpc_security_group_ingress_rule.http` | A rule: anyone may connect on port 80 |
| `aws_vpc_security_group_egress_rule.all` | A rule: the EC2 instance may connect to anything |
| `aws_instance.web` | A small `t3.micro` EC2 instance that shows one web page |

The main code is in [main.tf](main.tf). See [why there are several files](../chapter-1-s3/README.md#-why-are-there-several-tf-files) in chapter 1.

## 🚀 Make it work

First finish [chapter 0](../chapter-0-setup/README.md). Then run these one by one, starting in the main folder of this repo:

```sh
cd chapter-4-security-group   # go into this chapter's folder
aws sts get-caller-identity   # check you are signed in, if it fails run: aws login
terraform init                # download the AWS provider, needed only the first time
terraform apply               # shows "4 to add, 0 to change, 0 to destroy", type yes to create them
```

The EC2 instance needs about a minute to start. Then check that it worked:

```sh
curl --max-time 5 "$(terraform output -raw url)"   # should print "Hello World!"
```

You can also open the address in your browser. It must start with `http://`, not `https://`.

## 👆 How to create the same in the AWS console

1. Open [EC2](https://console.aws.amazon.com/ec2/) and pick the region Stockholm (`eu-north-1`).
2. Choose **Security Groups** in the left menu, then **Create security group**.
3. Choose these options and keep the defaults for the rest:
   - **Security group name**: `console-prac-web`
   - **Description**: `Allow web traffic on HTTP`
   - **Inbound rules**: add a rule with type **HTTP** and source **Anywhere-IPv4**
4. Choose **Create security group**.
5. Create an EC2 instance with the [steps in chapter 2](../chapter-2-ec2-ami/README.md#-how-to-create-the-same-in-the-aws-console), but change two options:
   - **Firewall**: select existing security group, then `console-prac-web`
   - **User data**, under **Advanced details**: the script from `main.tf`, without the spaces at the start of the lines

**This EC2 instance also costs money**, and `terraform destroy` does not delete it. Terminate it first. Then select the security group, and choose **Actions** and **Delete security groups**.

## 🧱 What is a security group?

It is a firewall around an EC2 instance. It decides which network traffic may come in and which may go out.

- **It blocks by default.** Traffic passes only if a rule allows it.
- **Rules can only allow.** You cannot write a rule that says "block this address".
- **It remembers connections.** If a visitor may come in, the answer may go out, even without a rule for it.
- **You can share it.** One security group can protect many EC2 instances, and one EC2 instance can have several security groups.

## 🚦 What is in a rule?

Each rule answers three questions:

| Question | In `main.tf` | In our inbound rule |
|---|---|---|
| Which direction? | `ingress` is coming in, `egress` is going out | Coming in |
| Which door? | `ip_protocol`, `from_port` and `to_port` | Port 80, used for `http` |
| Who is on the other side? | `cidr_ipv4` | `0.0.0.0/0`, which means every IPv4 address |

A **port** is a numbered door on an EC2 instance. Each program listens at its own door.

A **CIDR** is a way to write a group of addresses. `203.0.113.25/32` is exactly one address, and `0.0.0.0/0` is all of them.

Port 80 is open to everyone because this is a public web page. Do not do this for port 22, which is used to log in to an EC2 instance. Allow only your own address there.

## 🔬 Try it: close the door

1. In `main.tf`, put a `#` in front of every line of the `aws_vpc_security_group_ingress_rule` block.
2. Run these:

   ```sh
   terraform apply                                    # shows "0 to add, 0 to change, 1 to destroy", type yes
   curl --max-time 5 "$(terraform output -raw url)"   # should fail with a timeout
   ```

3. Remove the `#` signs and run `terraform apply` again. The page is back.

The EC2 instance was running the whole time. Only the security group changed.

## 🧹 Clean up

```sh
terraform destroy   # delete the EC2 instance and the security group, type yes to confirm
```

This can take a few minutes. Terraform deletes the EC2 instance first, because AWS does not delete a security group that is still in use.

Next: [Chapter 5, IAM](../chapter-5-iam/README.md)
