terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

provider "local" {}

resource "local_file" "vpc" {
  filename = "vpc.txt"
  content  = "VPC created"
}

resource "local_file" "subnet" {
  filename = "subnet.txt"
  content  = "Subnet inside VPC"
  depends_on = [local_file.vpc]
}

resource "local_file" "security_group" {
  filename = "sg.txt"
  content  = "Security group attached to subnet"
  depends_on = [local_file.subnet]
}

resource "local_file" "instance" {
  filename = "vm.txt"
  content  = "VM inside subnet with SG"
  depends_on = [local_file.security_group]
}
