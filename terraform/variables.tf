variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "Use t2.micro or t3.micro to keep cost low."
  }
}

variable "server_count" {
  type    = number
  default = 2
  validation {
    condition     = var.server_count >= 2 && var.server_count <= 4
    error_message = "server_count must be between 2 and 4."
  }
}

variable "my_ip" {
  type        = string
  description = "Your public IP in CIDR form, e.g. 1.2.3.4/32"
  validation {
    condition     = can(cidrhost(var.my_ip, 0)) && endswith(var.my_ip, "/32")
    error_message = "my_ip must be a single address ending in /32."
  }
}
