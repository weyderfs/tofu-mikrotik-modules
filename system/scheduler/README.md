# System Scheduler

Cria um agendamento no `/system/scheduler` do MikroTik. Expõe todos os atributos de
`routeros_system_scheduler`.

Agendamentos criados por este módulo persistem no RouterOS e executam o script indicado em
`on_event` no intervalo configurado.

## Providers

| Name | Version |
|------|---------|
| routeros | >= 1.99.1 |

## Resources

| Name | Type |
|------|------|
| routeros_system_scheduler.this | resource |

## Input Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Nome do agendamento no RouterOS | `string` | n/a | yes |
| on_event | Nome do script em /system/script a executar | `string` | n/a | yes |
| interval | Intervalo entre execuções; 0s executa apenas no start_date/start_time | `string` | `null` | no |
| policy | Políticas usadas na execução agendada | `list(string)` | `null` | no |
| comment | Comentário do agendamento | `string` | `null` | no |
| disabled | Desativar o agendamento | `bool` | `null` | no |
| start_date | Data da primeira execução | `string` | `null` | no |
| start_time | Hora da primeira execução ou startup | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID do recurso do agendamento |
| name | Nome do agendamento no RouterOS |
| next_run | Próxima execução agendada |
| run_count | Número de execuções do agendamento |

## Dependências

O script indicado em `on_event` deve existir em `/system/script` antes do apply (normalmente
criado pelo módulo `system/script`).
