#configure input variables for terraform 
variable "aws_region" {
  description = "aws region for instance"
  default     = "us-east-2"
  type        = string
}

variable "project_name" {
  description = "prefix for resource name"
  default     = "myapp"
  type        = string
}

