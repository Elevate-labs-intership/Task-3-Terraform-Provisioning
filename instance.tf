resource "aws_instance" "Task-3" {
  ami                    = var.amiID[var.region]
  instance_type          = "t3.medium"
  key_name               = aws_key_pair.Task-3.key_name
  availability_zone      = var.zone
  vpc_security_group_ids = [aws_security_group.Task-3.id]
  count                  = 1
  tags = {
    Name    = "Task-3"
    Project = "Infrastructure"
  }
  provisioner "file" {
    source      = "Configuration/install.sh"
    destination = "/tmp/install.sh"
  }
  connection {
    type        = "ssh"
    user        = var.webuser
    private_key = file("Task-3.pem")
    host        = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/install.sh",
      "sudo /tmp/install.sh"
    ]
  }
}
resource "aws_ec2_instance_state" "web_state" {
  count       = length(aws_instance.Task-3)
  instance_id = aws_instance.Task-3[count.index].id
  state       = "running"
}