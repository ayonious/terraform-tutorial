# Chapter 0: setup

Install Terraform and sign in to AWS. Nothing is created here, so it costs nothing.

The install commands are for macOS with [Homebrew](https://brew.sh).

## Install Terraform

```sh
brew tap hashicorp/tap                 # add HashiCorp's package list to Homebrew
brew install hashicorp/tap/terraform   # install Terraform from that list
terraform version                      # check it works, should be 1.17.3 or later
```

## Install the AWS CLI

You need an AWS account and the AWS CLI, version 2.44.6 or later:

```sh
brew install awscli   # install the AWS command line tool
aws --version         # check it works, should be 2.44.6 or later
```

## Sign in to AWS

Sign in with your normal AWS console login:

```sh
aws login                     # opens the browser
aws sts get-caller-identity   # shows which account you are in
```
