variable "name" {
  description = "Nome do script no RouterOS"
  type        = string
}

variable "source_code" {
  description = "Código-fonte do script RouterOS"
  type        = string
}

variable "comment" {
  description = "Comentário do script"
  type        = string
  default     = null
}

variable "policy" {
  description = "Políticas necessárias para execução do script"
  type        = set(string)
  default     = null
}

variable "dont_require_permissions" {
  description = "Ignorar verificação de permissões ao executar via serviços com poderes limitados"
  type        = bool
  default     = null
}

variable "launch_trigger" {
  description = "Alterar o valor deste atributo dispara a execução do script"
  type        = string
  default     = null
}
