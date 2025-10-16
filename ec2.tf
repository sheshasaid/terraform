resource "aws_instance" "terraform" {
    ami = "ami-052064a798f08f0d3"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.allow_ssh.id]

    tags = {
        Name = "terraform"
        Terraform = "true"

    }
}

resource "aws_security_group" "allow_ssh" {

        name = "allow-ssh"
    
    egress {
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        cidr_blocks     = ["0.0.0.0/0"]
    }

    ingress {
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        cidr_blocks     = ["0.0.0.0/0"]
    }
    tags = {
        Name    = "allow_ssh"

    }
}