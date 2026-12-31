variable "region" {                                 # a setting you can change without editing the code
  description = "AWS region to create resources in" # explains the setting to people
  type        = string                              # the value must be text
  default     = "eu-north-1"                        # used when you do not set another region
}
