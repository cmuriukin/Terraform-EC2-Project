data "aws_ami" "latest_ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/*/ubuntu-*-26.04-amd64-server-*"]
  }
}

resource "aws_key_pair" "web_key" {
  key_name   = var.pem_key
  public_key = file(var.pem_public_key_path)
}

resource "aws_instance" "example" {
  ami                    = data.aws_ami.latest_ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = aws_key_pair.web_key.key_name
  associate_public_ip_address = true

  root_block_device {
    volume_size           = var.volume_size
    volume_type           = var.volume_type
    delete_on_termination = true
  }

  provisioner "local-exec" {
    command = "echo ${self.public_ip} >> ${var.local_output_file}"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo apt update",
      "sudo apt install -y apache2"
    ]

    connection {
      type        = "ssh"
      user        = var.user
      private_key = file(var.pem_key_path)
      host        = self.public_ip
    }
  }

  provisioner "file" {
    source      = var.file_source
    destination = var.file_dest

    connection {
      type        = "ssh"
      user        = var.user
      private_key = file(var.pem_key_path)
      host        = self.public_ip
    }
  }

  tags = {
    Name = var.instance_name
  }
}
