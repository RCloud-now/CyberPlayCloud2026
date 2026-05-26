# Remote backend (Yandex Object Storage) — используется в продакшене.
# Требует: service account с ролью storage.admin + статические ключи доступа.
# Раскомментировать после создания bucket и ключей (см. README).
#
# terraform {
#   backend "s3" {
#     endpoints = {
#       s3 = "https://storage.yandexcloud.net"
#     }
#     bucket = "vkplay-terraform-state"
#     region = "ru-central1"
#     key    = "gaming/terraform.tfstate"
#
#     access_key = var.s3_access_key
#     secret_key = var.s3_secret_key
#
#     skip_region_validation      = true
#     skip_credentials_validation = true
#     skip_requesting_account_id  = true
#   }
# }

# Локальный backend — для разработки и демонстрации
terraform {
  backend "local" {
    path = "terraform.tfstate"
  }
}
