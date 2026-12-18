resource "routeros_system_script" "this" {
  name                     = var.name
  source                   = var.source_code
  comment                  = var.comment
  policy                   = var.policy
  dont_require_permissions = var.dont_require_permissions
  launch_trigger           = var.launch_trigger
}
