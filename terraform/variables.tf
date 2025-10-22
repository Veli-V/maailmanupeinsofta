variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The GCP zone"
  type        = string
  default     = "us-central1-a"
}

variable "machine_type" {
  description = "The machine type for compute instances"
  type        = string
  default     = "e2-medium"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}