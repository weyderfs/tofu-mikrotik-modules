variable "name" {
  description = "Nome do agendamento no RouterOS"
  type        = string
}

variable "on_event" {
  description = "Nome do script em /system/script a executar"
  type        = string
}

variable "interval" {
  description = "Intervalo entre execuções; 0s executa apenas no start_date/start_time"
  type        = string
  default     = null
}

variable "policy" {
  description = "Políticas usadas na execução agendada"
  type        = list(string)
  default     = null
}

variable "comment" {
  description = "Comentário do agendamento"
  type        = string
  default     = null
}

variable "disabled" {
  description = "Desativar o agendamento"
  type        = bool
  default     = null
}

variable "start_date" {
  description = "Data da primeira execução"
  type        = string
  default     = null
}

variable "start_time" {
  description = "Hora da primeira execução ou startup"
  type        = string
  default     = null
}
