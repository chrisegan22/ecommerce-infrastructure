variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "West Europe"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
