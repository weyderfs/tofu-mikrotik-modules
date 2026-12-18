output "id" {
  description = "ID do recurso do agendamento"
  value       = routeros_system_scheduler.this.id
}

output "name" {
  description = "Nome do agendamento no RouterOS"
  value       = routeros_system_scheduler.this.name
}

output "next_run" {
  description = "Próxima execução agendada"
  value       = routeros_system_scheduler.this.next_run
}

output "run_count" {
  description = "Número de execuções do agendamento"
  value       = routeros_system_scheduler.this.run_count
}
