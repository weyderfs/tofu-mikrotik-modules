variable "address" {
  description = "Endereço IP do lease DHCP estático"
  type        = string
}

variable "mac_address" {
  description = "Endereço MAC do cliente DHCP"
  type        = string
}

variable "server" {
  description = "Nome do servidor DHCP que atende este cliente"
  type        = string
  default     = null
}

variable "comment" {
  description = "Comentário para o lease DHCP"
  type        = string
  default     = null
}

variable "client_id" {
  description = "Client identifier DHCP que deve corresponder ao cliente"
  type        = string
  default     = null
}

variable "disabled" {
  description = "Desativar o lease DHCP"
  type        = bool
  default     = null
}

variable "block_access" {
  description = "Bloquear acesso deste cliente DHCP"
  type        = bool
  default     = null
}

variable "lease_time" {
  description = "Tempo de lease DHCP; 0s nunca expira"
  type        = string
  default     = null
}

variable "address_lists" {
  description = "Address list à qual o endereço será adicionado quando o lease estiver ativo"
  type        = string
  default     = null
}

variable "allow_dual_stack_queue" {
  description = "Criar única fila para IPv4 e IPv6"
  type        = bool
  default     = null
}

variable "always_broadcast" {
  description = "Sempre enviar replies como broadcast"
  type        = bool
  default     = null
}

variable "dhcp_option" {
  description = "Opções DHCP adicionais"
  type        = string
  default     = null
}

variable "dhcp_option_set" {
  description = "Conjunto de opções DHCP personalizado"
  type        = string
  default     = null
}

variable "insert_queue_before" {
  description = "Inserir fila dinâmica antes desta configuração"
  type        = string
  default     = null
}

variable "rate_limit" {
  description = "Limite de banda para o cliente via fila dinâmica; requer lease estático"
  type        = string
  default     = null
}

variable "use_src_mac" {
  description = "Usar MAC de origem em vez do CHADDR recebido para atribuir o endereço"
  type        = bool
  default     = null
}
