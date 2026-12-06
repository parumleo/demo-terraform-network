# PENDING NETWORK CHANGE - NOT YET DEPLOYED
# The client reports that Terraform cannot plan this update and the app cannot
# communicate with the worker. Diagnose before editing; preserve both SG IDs.

resource "aws_security_group" "app" {
  name_prefix = "demo-app-sg-"
  description = "Application component"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description     = "Worker to application callback (pending)"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.worker.id]
  }

  egress {
    description = "Existing outbound connectivity for this lab"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    prevent_destroy = true
  }

  tags = { Name = "demo-app-sg" }
}

resource "aws_security_group" "worker" {
  name_prefix = "demo-worker-sg-"
  description = "Worker component"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description     = "App to worker traffic (existing rule)"
    from_port       = 9000
    to_port         = 9000
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  egress {
    description = "Existing outbound connectivity for this lab"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    prevent_destroy = true
  }

  tags = { Name = "demo-worker-sg" }
}
