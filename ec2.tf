data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }


}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.amazon_linux_2023.id
  instance_type               = var.i_ec2
  subnet_id                   = aws_subnet.subpub.id
  vpc_security_group_ids      = [aws_security_group.mysg.id]
  key_name                    = aws_key_pair.mykp.key_name
  associate_public_ip_address = true

  # Script de démarrage : installe Apache et déploie un site statique
  user_data = <<-EOF
      #!/bin/bash
      dnf update -y
      dnf install -y httpd
      systemctl enable httpd
      systemctl start httpd

      cat > /var/www/html/index.html <<'HTML'
      <!DOCTYPE html>
      <html lang="fr">
      <head>
        <meta charset="UTF-8">
      <title>RedSup - Lab Terraform Jour 1</title>
        <style>
          body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #B11116 0%, #7A0C10 100%);
            color: white;
            text-align: center;
            padding: 60px 20px;
            margin: 0;
          }
          .card {
            background: rgba(255,255,255,0.1);
            border-radius: 16px;
            padding: 40px;
            max-width: 600px;
            margin: 0 auto;
            backdrop-filter: blur(10px);
          }
          h1 { font-size: 42px; margin-bottom: 10px; }
          h2 { font-weight: 300; opacity: 0.9; }
          .ok { font-size: 60px; }
        </style>
      </head>
      <body>
        <div class="card">
          <div class="ok">OK</div>
          <h1>REDSUP</h1>
          <h2>Lab Terraform - Jour 1</h2>
          <p>Site déployé automatiquement par Terraform via user_data</p>
          <p><b>Auteur :</b> Djebbari Mohamed Lamine</p>
        </div>
      </body>
      </html>
      HTML
    EOF

  tags = {
    Name    = "${var.project_name}--web"
    Project = var.project_name
  }
}