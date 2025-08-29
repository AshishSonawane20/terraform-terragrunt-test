terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

variable "message" {
  type    = string
  default = "Hello World"
}

resource "random_id" "demo" {
  byte_length = 4
}

resource "local_file" "hello" {
  content  = "${var.message} - ${random_id.demo.hex}"
  filename = "./myFile.txt"
}
