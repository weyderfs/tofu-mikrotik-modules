output "id" {
  description = "ID do recurso do script"
  value       = routeros_system_script.this.id
}

output "name" {
  description = "Nome do script no RouterOS"
  value       = routeros_system_script.this.name
}

output "run_count" {
  description = "Número de execuções do script"
  value       = routeros_system_script.this.run_count
}

output "last_started" {
  description = "Data e hora da última execução do script"
  value       = routeros_system_script.this.last_started
}
