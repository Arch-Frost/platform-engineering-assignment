variable "subnet_ids" { type = list(string) }
variable "app_sg_id" { type = string }
variable "instance_type" { 
    type = string 
    default = "t3.micro" 
    }
variable "ami" { 
    type = string
    description = "AMI id to use" 
    }
variable "desired_count" { 
    type = number
    default = 1 
    }
variable "name_prefix" { 
    type = string
    default = "tf-mini" 
    }

resource "aws_instance" "app" {
  count         = var.desired_count
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = var.subnet_ids[count.index % length(var.subnet_ids)]
  vpc_security_group_ids = [var.app_sg_id]
  associate_public_ip_address = true

  tags = {
    Name = "${var.name_prefix}-app-${count.index}"
  }

  user_data = <<-EOF
              #!/bin/bash
              set -e
              echo "Hello from Terraform on $(hostname -f)" > /var/www/index.html
              # simple python server as systemd service
              yum install -y python3 || apt-get update && apt-get install -y python3 || true
              cat <<'PY' > /usr/local/bin/simple-server.py
              from http.server import HTTPServer, SimpleHTTPRequestHandler
              import os
              os.chdir('/var/www')
              HTTPServer(('0.0.0.0', 80), SimpleHTTPRequestHandler).serve_forever()
              PY
              chmod +x /usr/local/bin/simple-server.py
              mkdir -p /var/www
              echo "Hello from Terraform" > /var/www/index.html
              cat > /etc/systemd/system/simple-server.service <<'SVC'
              [Unit]
              Description=Simple Python HTTP server
              After=network.target

              [Service]
              ExecStart=/usr/bin/python3 /usr/local/bin/simple-server.py
              Restart=always

              [Install]
              WantedBy=multi-user.target
              SVC
              systemctl daemon-reload
              systemctl enable simple-server
              systemctl start simple-server
              EOF

  # minimal timeouts for cleanup convenience
  lifecycle {
    create_before_destroy = false
  }
}

output "instance_ids" {
  value = aws_instance.app[*].id
}
output "instance_private_ips" {
  value = aws_instance.app[*].private_ip
}
