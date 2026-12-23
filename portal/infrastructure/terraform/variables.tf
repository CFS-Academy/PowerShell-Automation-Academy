variable "subscription_id" {
  description = "ID de la suscripción Azure aprobada"
  type        = string
}

variable "resource_group_name" {
  description = "Nombre del grupo de recursos dedicado"
  type        = string
  default     = "rg-powershell-academy-pilot"
}

variable "location" {
  description = "Región compatible con Azure Static Web Apps"
  type        = string
  default     = "centralus"
}

variable "static_web_app_name" {
  description = "Nombre de Static Web App; ajustarlo si es necesario"
  type        = string
  default     = "swa-cfs-powershell-pilot"
}
