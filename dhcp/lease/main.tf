resource "routeros_ip_dhcp_server_lease" "this" {
  address                = var.address
  mac_address            = var.mac_address
  server                 = var.server
  comment                = var.comment
  client_id              = var.client_id
  disabled               = var.disabled
  block_access           = var.block_access
  lease_time             = var.lease_time
  address_lists          = var.address_lists
  allow_dual_stack_queue = var.allow_dual_stack_queue
  always_broadcast       = var.always_broadcast
  dhcp_option            = var.dhcp_option
  dhcp_option_set        = var.dhcp_option_set
  insert_queue_before    = var.insert_queue_before
  rate_limit             = var.rate_limit
  use_src_mac            = var.use_src_mac
}
