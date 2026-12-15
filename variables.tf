variable "port" {
  type    = number
  default = 5440
}

variable "mot_de_passe" {
  type      = string
  sensitive = true
}
