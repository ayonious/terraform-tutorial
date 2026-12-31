# AGENTS.md

Rules for writing this tutorial. The reader is new to Terraform and AWS, wants to learn by running code, and does not want long explanations.

## Language

- Use small, easy sentences. One idea per sentence.
- Say what a thing does before you name it. Explain a new word the first time it appears.
- Be correct first, then simple. Check commands, versions and prices, do not guess them.
- Explain each thing in one place and link to it from elsewhere.

## Chapters

- Each chapter is its own Terraform project in a folder named `chapter-<number>-<topic>`, with `README.md`, `.terraform.lock.hcl` and these files:
  - `main.tf`: the resources
  - `versions.tf`: the `terraform` block
  - `providers.tf`: the `provider` block
  - `variables.tf`: the variables, only if there are any
  - `outputs.tf`: the outputs
- A chapter adds something new to the one before, but stays small enough to learn in one go.
- A chapter must work without the other chapters running. Only chapter 0 (setup) is required.
- For a new chapter, also add a row to the table in the main `README.md`, and a "Next" link at the end of the previous chapter.

## Comments in `.tf` files

Give nearly every line a short comment at the end of the line:

```hcl
resource "aws_s3_object" "hello" { # a file inside the bucket
  bucket = aws_s3_bucket.demo.id   # which bucket to put it in
  key    = "hello.txt"             # file name in the bucket
}
```

- Say what the line means or why it is there. Do not repeat the code: write `# file name in the bucket`, not `# sets key to hello.txt`.
- Keep it to a few words, in lower case, without a full stop.
- Explain values that are hard to guess, such as `"~> 6.0"`, `"-1"` or `"0.0.0.0/0"`.
- Skip closing brackets and empty lines.
- Use a full sentence on its own line above a block when the reason needs more words, or when a comment cannot go at the end of the line, such as on `<<-EOF`.
- Never add comments to `.terraform.lock.hcl` or `terraform.tfstate`. Terraform writes those files.

## Comments on commands in READMEs

- Give each command a short comment at the end of the line, and line the comments up.
- If the command is long, put the comment on the line above it.
- Say what the reader should see, for example `# should end with "2 to add, 0 to change, 0 to destroy"`.

## Chapter READMEs

Use this order. Start each `##` headline and the title with one emoji, and use the same emoji for the same section in every chapter. Do not put emojis in the text, tables or `###` headlines.

1. `# <emoji> Chapter <number>: <topic>`, then one or two sentences on what it creates.
2. A bold warning if it costs money while it is running.
3. A table of the resources: `Resource | What it is`.
4. `## 🚀 Make it work`: every command from `cd` to `terraform apply`, then how to check that it worked.
5. `## 👆 How to create the same in the AWS console`: the clicks as a few short numbered steps, with the options to change as a bullet list. Then one or two sentences on how to delete it by hand, because `terraform destroy` does not know about it.
6. One section for each new idea in the chapter, such as `## 🧠 What is ...?`.
7. `## ❓ FAQ`, if there are questions: each one is a `###` headline. Give the answer in the first sentence, then the theory in a few lines, then one or two examples.
8. `## 🧹 Clean up`: `terraform destroy`, and anything that can make it fail.
9. `Next:` with a link to the next chapter.

Chapter 0 only installs tools, so it does not need the resource table, "Make it work", the AWS console section or "Clean up".

## Before you finish

Run these for each chapter you changed. They do not create anything in AWS:

```sh
terraform -chdir=chapter-1-s3 fmt        # line up the code and comments
terraform -chdir=chapter-1-s3 init       # download the AWS provider
terraform -chdir=chapter-1-s3 validate   # check the code is valid
```

- Check that every link works. Changing a headline, also its emoji, changes its link.
- Never run `terraform apply` or `terraform destroy` unless the user asks.
- Never commit `terraform.tfstate`, `.terraform/` or keys.
