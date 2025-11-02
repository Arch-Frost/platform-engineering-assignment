output "vpc_id" {
  value = aws_vpc.this.id
}
output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}
output "lb_sg_id" {
  value = aws_security_group.lb_sg.id
}
output "app_sg_id" {
  value = aws_security_group.app_sg.id
}
