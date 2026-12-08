output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web_node.id
}

output "instance_public_ip" {
  description = "Public IPv4 address for Ansible inventory"
  value       = aws_instance.web_node.public_ip
}

output "ssh_command" {
  description = "Ready-to-use SSH command"
  value       = "ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${aws_instance.web_node.public_ip}"
}
