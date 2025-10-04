output "cms_ec2_sg_id" {
  value = aws_security_group.cms_ec2.id
}

output "fin_ec2_sg_id" {
  value = aws_security_group.fin_ec2.id
}

output "cms_db_sg_id" {
  value = aws_security_group.cms_db.id
}

output "fin_db_sg_id" {
  value = aws_security_group.fin_db.id
}
