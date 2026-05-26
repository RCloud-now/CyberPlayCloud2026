# ─── Yandex Cloud credentials ────────────────────────────────────────────────

variable "yc_token" {
  description = "IAM-token or OAuth-token for Yandex Cloud authentication"
  type        = string
  sensitive   = true
}

variable "yc_cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "yc_folder_id" {
  description = "Yandex Cloud Folder ID where resources will be created"
  type        = string
}

variable "yc_zone" {
  description = "Default availability zone"
  type        = string
  default     = "ru-central1-a"
}

# ─── Session / naming ─────────────────────────────────────────────────────────

variable "session_id" {
  description = "Unique session identifier used to name resources (e.g. uuid4 short)"
  type        = string
}

# ─── Game preset ──────────────────────────────────────────────────────────────

variable "game_preset" {
  description = "Game preset identifier: cs2 | gta5 | minecraft | test"
  type        = string
  default     = "cs2"

  validation {
    condition     = contains(["cs2", "gta5", "minecraft", "test"], var.game_preset)
    error_message = "game_preset must be one of: cs2, gta5, minecraft, test."
  }
}

# ─── VM sizing ────────────────────────────────────────────────────────────────

variable "vm_cores" {
  description = "Number of vCPUs for the gaming VM"
  type        = number
  default     = 4
}

variable "vm_memory" {
  description = "Amount of RAM in GB for the gaming VM"
  type        = number
  default     = 16
}

variable "vm_disk_size" {
  description = "Boot disk size in GB for the gaming VM"
  type        = number
  default     = 100
}

variable "vm_core_fraction" {
  description = "Guaranteed vCPU fraction (100 = full core)"
  type        = number
  default     = 100
}

# ─── Network ──────────────────────────────────────────────────────────────────

variable "subnet_zone" {
  description = "Availability zone for the gaming VM subnet (ru-central1-a/b/d)"
  type        = string
  default     = "ru-central1-a"

  validation {
    condition     = contains(["ru-central1-a", "ru-central1-b", "ru-central1-d"], var.subnet_zone)
    error_message = "subnet_zone must be one of: ru-central1-a, ru-central1-b, ru-central1-d."
  }
}

variable "network_id" {
  description = "Existing VPC network ID. If empty, a new network will be created."
  type        = string
  default     = ""
}

variable "shared_gaming_sg_id" {
  description = "ID of the shared security group for gaming VMs (cyberplay-gaming-shared-sg)"
  type        = string
  default     = "enps91r7b5vh1ke9ci1m"
}

variable "create_network" {
  description = "Set to true to create a new VPC network and subnets"
  type        = bool
  default     = true
}

variable "existing_subnet_ids" {
  description = "Existing subnet IDs per zone (used when create_network = false)"
  type        = map(string)
  default     = {}
}

# ─── Disk ─────────────────────────────────────────────────────────────────────

variable "disk_type" {
  description = "Boot disk type: network-ssd | network-hdd"
  type        = string
  default     = "network-ssd"
}

# ─── Windows image ────────────────────────────────────────────────────────────

variable "windows_image_id" {
  description = "Yandex Cloud image ID (Ubuntu 22.04 LTS с xRDP)"
  type        = string
  default     = "fd81radk00nmm2jpqh94"
}

# ─── Admin credentials ────────────────────────────────────────────────────────

variable "admin_username" {
  description = "Windows administrator username"
  type        = string
  default     = "Administrator"
}

variable "admin_password" {
  description = "Windows administrator password (min 12 chars, complexity required)"
  type        = string
  sensitive   = true
  default     = "VKPlay@Cloud2024!"
}
