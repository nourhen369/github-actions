output "app_url" {
  value = "http://localhost:${var.app_port}"
}

output "postgres_port" {
  value = var.postgres_port
}
