variable "region" {
  type    = string
  default = "us-east-1"
}

variable "name" {
  type    = string
  default = "bond-dev"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "enable_nat_gateway" {
  description = "Adds a NAT gateway (about $32/month) so private subnets can reach the internet"
  type        = bool
  default     = false
}

variable "image_tag" {
  type    = string
  default = "latest"
}

variable "desired_count" {
  description = "Tasks per service. Set to 0 to pause Fargate billing."
  type        = number
  default     = 1
}

variable "alert_email" {
  description = "Where alarm notifications are sent"
  type        = string
}

variable "github_repo" {
  description = "GitHub repo allowed to deploy (owner/name)"
  type        = string
  default     = "shipwithbright/pern-aws-terraform-ecs"
}

variable "github_sub_prefix" {
  description = "Immutable subject prefix from: gh api repos/OWNER/REPO/actions/oidc/customization/sub"
  type        = string
  default     = "repo:shipwithbright@78245431/pern-aws-terraform-ecs@1477344673"
}
