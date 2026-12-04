variable "allowed_http_cidr" {
  description = "Approved IP range allowed to access the application over HTTP"
  type        = string
  default     = "127.0.0.1/32"

  validation {
    condition     = can(cidrhost(var.allowed_http_cidr, 0))
    error_message = "Please provide a valid CIDR range."
  }
}