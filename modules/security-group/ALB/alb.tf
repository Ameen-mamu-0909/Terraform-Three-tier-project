resource "aws_security_group" "alb_sg" {
    name = var.alb_sg_name
    vpc_id = var.vpc_id

    ingress {
        from_port = var.ingress_from_port
        to_port   = var.ingress_to_port
        protocol  = var.ingress_protocol
        cidr_blocks = var.ingress_cidr_blocks_http
    } 

    ingress {
        from_port = var.ingress_from_port_https
        to_port   = var.ingress_to_port_https
        protocol  = var.ingress_protocol_https
        cidr_blocks = var.ingress_cidr_blocks_https
    } 

    egress {
        from_port = var.egress_from_port
        to_port   = var.egress_to_port
        protocol  = var.egress_protocol
        cidr_blocks = var.egress_cidr_blocks
    }

    tags = var.alb_sg_tags
}  