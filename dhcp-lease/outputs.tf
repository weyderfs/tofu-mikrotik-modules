output "address" {
  description = "Endereço IP do lease DHCP"
  value       = routeros_ip_dhcp_server_lease.this.address
}

output "mac_address" {
  description = "Endereço MAC do cliente DHCP"
  value       = routeros_ip_dhcp_server_lease.this.mac_address
}

output "server" {
  description = "Nome do servidor DHCP que atende o cliente"
  value       = routeros_ip_dhcp_server_lease.this.server
}

output "id" {
  description = "ID do recurso do lease DHCP"
  value       = routeros_ip_dhcp_server_lease.this.id
}
