# ─────────────────────────────────────────────────────────────────────────────
#  Root outputs — consumed by FastAPI terraform_service.py
# ─────────────────────────────────────────────────────────────────────────────

output "vm_id" {
  description = "Yandex Compute instance ID of the gaming VM"
  value       = module.gaming_vm.vm_id
}

output "vm_ip" {
  description = "Public (NAT) IPv4 address of the gaming VM"
  value       = module.gaming_vm.vm_public_ip
}

output "vm_internal_ip" {
  description = "Internal IPv4 address of the gaming VM"
  value       = module.gaming_vm.vm_internal_ip
}

output "novnc_url" {
  description = "noVNC browser URL — open in browser to play"
  value       = "http://${module.gaming_vm.vm_public_ip}:6080/vnc.html?autoconnect=1&password=play2024"
}

output "game_preset" {
  description = "Active game preset"
  value       = var.game_preset
}

output "session_id" {
  description = "Session identifier"
  value       = var.session_id
}

output "network_id" {
  description = "VPC network ID"
  value       = module.network.network_id
}

output "security_group_id" {
  description = "Security group ID (shared)"
  value       = var.shared_gaming_sg_id
}
