variable "allowed_http_cidr" {
  description = "Approved IP range allowed to access the application over HTTP"
  type        = string
  default     = null

  validation {
    condition     = var.allowed_http_cidr == null ? true : can(cidrhost(var.allowed_http_cidr, 0))
    error_message = "Please provide a valid CIDR range."
  }
}