resource "routeros_system_scheduler" "this" {
  name       = var.name
  on_event   = var.on_event
  interval   = var.interval
  policy     = var.policy
  comment    = var.comment
  disabled   = var.disabled
  start_date = var.start_date
  start_time = var.start_time
}
