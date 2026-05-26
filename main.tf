# ─────────────────────────────────────────────────────────────────────────────
#  Root module — Cyber Play Cloud gaming VM provisioning
# ─────────────────────────────────────────────────────────────────────────────

# ── Network module ────────────────────────────────────────────────────────────
module "network" {
  source = "./modules/network"

  folder_id           = var.yc_folder_id
  session_id          = var.session_id
  create_network      = var.create_network
  existing_net_id     = var.network_id
  existing_subnet_ids = var.existing_subnet_ids
}

# ── Gaming VM module ──────────────────────────────────────────────────────────
# Security group is shared (cyberplay-gaming-shared-sg) — not created per session
module "gaming_vm" {
  source = "./modules/gaming_vm"

  folder_id         = var.yc_folder_id
  session_id        = var.session_id
  game_preset       = var.game_preset
  vm_cores          = var.vm_cores
  vm_memory         = var.vm_memory
  vm_disk_size      = var.vm_disk_size
  vm_core_fraction  = var.vm_core_fraction
  subnet_id         = module.network.subnet_ids[var.subnet_zone]
  security_group_id = var.shared_gaming_sg_id
  windows_image_id  = var.windows_image_id
  admin_username    = var.admin_username
  admin_password    = var.admin_password
  zone              = var.subnet_zone
}
