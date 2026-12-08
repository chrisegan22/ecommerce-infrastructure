variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "public_ssh_key" {
  description = "Public SSH key for Linux VM access"
  type        = string
}