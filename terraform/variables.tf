variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "terraform-nginx-demo"
}

variable "image_name" {
  description = "Docker image to pull and run"
  type        = string
  default     = "nginx:1.27-alpine"
}

variable "external_port" {
  description = "Host port exposed by the Nginx container"
  type        = number
  default     = 8081
}

variable "internal_port" {
  description = "Port used inside the container"
  type        = number
  default     = 80
}
