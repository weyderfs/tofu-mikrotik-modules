# System Script

Cria um script no `/system/script` do MikroTik. Expõe todos os atributos de `routeros_system_script`.

Scripts criados por este módulo persistem no RouterOS e podem ser executados manualmente ou
agendados por `system/scheduler`.

## Providers

| Name | Version |
|------|---------|
| routeros | >= 1.99.1 |

## Resources

| Name | Type |
|------|------|
| routeros_system_script.this | resource |

## Input Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Nome do script no RouterOS | `string` | n/a | yes |
| source_code | Código-fonte do script RouterOS | `string` | n/a | yes |
| comment | Comentário do script | `string` | `null` | no |
| policy | Políticas necessárias para execução do script | `set(string)` | `null` | no |
| dont_require_permissions | Ignorar verificação de permissões ao executar via serviços com poderes limitados | `bool` | `null` | no |
| launch_trigger | Alterar o valor deste atributo dispara a execução do script | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID do recurso do script |
| name | Nome do script no RouterOS |
| run_count | Número de execuções do script |
| last_started | Data e hora da última execução do script |

## Dependências

Nenhuma. Para execução agendada, use em conjunto com o módulo `system/scheduler`.
