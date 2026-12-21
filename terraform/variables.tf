variable "aws_region" {
  description = "AWS region for CI/CD infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "github_repository" {
  description = "Authorized GitHub repository"
  type        = string
  default     = "aakligo/ecs-cicd-pipeline"
}

variable "github_branch" {
  description = "Authorized GitHub branch"
  type        = string
  default     = "main"
}

variable "iam_role_name" {
  description = "IAM role for GitHub Actions"
  type        = string
  default     = "cicd-github-actions-role"
}