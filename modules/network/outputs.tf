output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}

output "data_subnet_ids" {
  value = aws_subnet.data[*].id
}

output "logs_kms_key_arn" {
  value = aws_kms_key.logs.arn
}

output "flow_log_group" {
  value = aws_cloudwatch_log_group.flow.name
}
