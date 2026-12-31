# 🔑 Chapter 5: IAM

Creates an IAM role that may do exactly one thing: list your S3 buckets. IAM is free.

| Resource | What it is |
|---|---|
| `aws_iam_role.hello` | The role, and who may use it |
| `aws_iam_role_policy.list_buckets` | The policy, which says what the role may do |

The main code is in [main.tf](main.tf). See [why there are several files](../chapter-1-s3/README.md#-why-are-there-several-tf-files) in chapter 1.

## 🚀 Make it work

First finish [chapter 0](../chapter-0-setup/README.md). Then run these one by one, starting in the main folder of this repo:

```sh
cd chapter-5-iam              # go into this chapter's folder
aws sts get-caller-identity   # check you are signed in, if it fails run: aws login
terraform init                # download the AWS provider, needed only the first time
terraform apply               # shows "2 to add, 0 to change, 0 to destroy", type yes to create them
```

Check that it worked. This asks AWS what the role may do, but does not do it:

```sh
# may the role list buckets, and may it delete one?
aws iam simulate-principal-policy \
  --policy-source-arn "$(terraform output -raw role_arn)" \
  --action-names s3:ListAllMyBuckets s3:DeleteBucket \
  --query 'EvaluationResults[].[EvalActionName,EvalDecision]' --output text
```

It should print `allowed` for `s3:ListAllMyBuckets` and `implicitDeny` for `s3:DeleteBucket`. `implicitDeny` means: no rule allows it, so the answer is no.

## 👆 How to create the same in the AWS console

1. Open [IAM](https://console.aws.amazon.com/iam/), choose **Roles**, then **Create role**.
2. Choose **AWS service**, then **EC2**, then **Next**.
3. Do not select a policy. Choose **Next**.
4. For **Role name**, enter `console-prac-hello`, then choose **Create role**.
5. Open the role, choose **Add permissions**, then **Create inline policy**.
6. Choose the service **S3** and the action **ListAllMyBuckets**, then **Next**.
7. For **Policy name**, enter `list-buckets`, then choose **Create policy**.

`terraform destroy` does not delete this role. Select it under **Roles**, then choose **Delete**.

## 🔑 What is IAM?

IAM stands for Identity and Access Management. It decides who may do what in your AWS account.

| Word | What it is |
|---|---|
| **User** | An identity for one person or program, with its own long-term password or keys |
| **Role** | An identity that others use for a short time, without a password |
| **Policy** | A list of rules: what is allowed or denied |

**Everything is denied by default.** A new role can do nothing until a policy allows it.

Give a role only the permissions it needs. This is called **least privilege**.

## 📜 Why does the role have two policies?

They answer two different questions:

| Policy | Question | In our role |
|---|---|---|
| **Trust policy** (`assume_role_policy`) | Who may use the role? | EC2 instances |
| **Permissions policy** (`aws_iam_role_policy`) | What may the role do? | List S3 buckets |

**Example:** a program on an EC2 instance needs your bucket names. You give the instance this role, and the program gets keys that expire on their own. You never store a password on the instance.

This chapter creates only the role. To connect it to an EC2 instance, Terraform also needs an `aws_iam_instance_profile`.

## 🆚 IAM or security group: what is the difference?

| | IAM | Security group |
|---|---|---|
| What it controls | Actions in AWS | Network traffic |
| Example question | May this role delete a bucket? | May this address connect on port 80? |

See [chapter 4](../chapter-4-security-group/README.md) for security groups.

## 🧹 Clean up

```sh
terraform destroy   # delete the role and its policy, type yes to confirm
```
