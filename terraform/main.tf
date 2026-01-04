resource "aws_security_group" "web_sg" {
  name = "jenkins-web-sg"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web" {
  ami           = "ami-0f5ee92e2d63afc18"
  instance_type = "t3.micro"
  key_name      = "iac-terraform"
  security_groups = [aws_security_group.web_sg.name]

  user_data = <<EOF
#!/bin/bash
apt update
apt install docker.io -y
docker run -d -p 80:80 nginx
EOF

  tags = {
    Name = "Jenkins-Terraform-EC2"
  }
}
