# DHCP Lease

Cria um lease DHCP estático no MikroTik. Expondo todos os atributos de `routeros_ip_dhcp_server_lease`.

Leases criados por este módulo são estáticos (`dynamic = false`): não expiram e persistem no
`/ip dhcp-server/lease` após reboot do router, mesmo com o cliente desligado. O cliente recebe
sempre o mesmo IP quando fizer DHCP pelo MAC configurado.

## Providers

| Name | Version |
|------|---------|
| routeros | >= 1.99.1 |

## Resources

| Name | Type |
|------|------|
| routeros_ip_dhcp_server_lease.this | resource |

## Input Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| address | Endereço IP do lease DHCP estático | `string` | n/a | yes |
| mac_address | Endereço MAC do cliente DHCP | `string` | n/a | yes |
| server | Nome do servidor DHCP que atende este cliente | `string` | `null` | no |
| comment | Comentário para o lease DHCP | `string` | `null` | no |
| client_id | Client identifier DHCP que deve corresponder ao cliente | `string` | `null` | no |
| disabled | Desativar o lease DHCP | `bool` | `null` | no |
| block_access | Bloquear acesso deste cliente DHCP | `bool` | `null` | no |
| lease_time | Tempo de lease DHCP; 0s nunca expira | `string` | `null` | no |
| address_lists | Address list à qual o endereço será adicionado quando o lease estiver ativo | `string` | `null` | no |
| allow_dual_stack_queue | Criar única fila para IPv4 e IPv6 | `bool` | `null` | no |
| always_broadcast | Sempre enviar replies como broadcast | `bool` | `null` | no |
| dhcp_option | Opções DHCP adicionais | `string` | `null` | no |
| dhcp_option_set | Conjunto de opções DHCP personalizado | `string` | `null` | no |
| insert_queue_before | Inserir fila dinâmica antes desta configuração | `string` | `null` | no |
| rate_limit | Limite de banda para o cliente via fila dinâmica; requer lease estático | `string` | `null` | no |
| use_src_mac | Usar MAC de origem em vez do CHADDR recebido para atribuir o endereço | `bool` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| address | Endereço IP do lease DHCP |
| mac_address | Endereço MAC do cliente DHCP |
| server | Nome do servidor DHCP que atende o cliente |
| id | ID do recurso do lease DHCP |

## Dependências

Este módulo deve ser aplicado após `dhcp/server` e `dhcp/server-network` (o servidor DHCP e a
rede precisam existir). O IP do lease deve estar fora do range do `dhcp/pool` para evitar
conflito.

Se já existir um lease dinâmico do mesmo MAC no router, remova-o ou importe antes do apply.
