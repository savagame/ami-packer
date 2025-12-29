packer {
    required_plugins {
     amazon = {
      source  = "github.com/hashicorp/amazon"
      version = ">= 1.2.0"
    }

    goss = {
      source  = "github.com/YaleUniversity/goss"
      version = ">= 3.1.0"
    }

    hello = {
      source  = "local/hello"
      version = "0.1.0"
    }

  }
}


source "amazon-ebs" "al2023" {
  region        = var.region
  instance_type = var.instance_type
  ami_name      = "${var.ami_name}-{{timestamp}}"

  ssh_username = "ec2-user"

  encrypt_boot = true

  source_ami_filter {
    filters = {
      name                = "al2023-ami-*-x86_64"
      virtualization-type = "hvm"
      root-device-type    = "ebs"
    }
    owners      = ["137112412989"]
    most_recent = true
  }

  tags = {
    Name        = "al2023-nginx"
    Environment = "dev"
    BuiltBy     = "packer"
    OS          = "AmazonLinux2023"
  }
}


build {
  name    = "al2023-nginx"
  sources = ["source.amazon-ebs.al2023"]

  # Install nginx
  provisioner "shell" {
    inline = [
      "sudo yum update -y",
      "sudo amazon-linux-extras install -y nginx1",
      "sudo systemctl enable nginx"
      "sudo systemctl start nginx"
    ]
  }

  # Custom Go provisioner
  provisioner "hello" {
    message = "Hello from custom Go provisioner"
  }

  # Goss validation
  provisioner "goss" {
    tests = ["goss.yaml"]
  }
}