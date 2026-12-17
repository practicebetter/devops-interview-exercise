variable "vpc_id" {
  type    = string
  default = "vpc-0123456789abcdef0"
}

variable "private_subnet_ids" {
  type    = list(string)
  default = ["subnet-0aaa1111bbb22222c", "subnet-0ddd3333eee44444f"]
}

variable "public_subnet_id" {
  type    = string
  default = "subnet-0111aaaa2222bbbb3"
}

variable "web_ami_id" {
  type    = string
  default = "ami-0abc123def4567890"
}

variable "web_target_group_arn" {
  type    = string
  default = "arn:aws:elasticloadbalancing:us-east-2:111111111111:targetgroup/prod-web/0123456789abcdef"
}

variable "office_cidr" {
  type    = string
  default = "203.0.113.0/24"
}
