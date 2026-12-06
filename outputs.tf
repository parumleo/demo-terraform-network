output "app_instance_id" {
  value = aws_instance.app.id
}
output "worker_instance_id" {
  value = aws_instance.worker.id
}
output "worker_private_ip" {
  value = aws_instance.worker.private_ip
}
output "app_security_group_id" {
  value = aws_security_group.app.id
}
output "worker_security_group_id" {
  value = aws_security_group.worker.id
}
output "region" {
  value = var.aws_region
}
