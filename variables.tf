variable "GOOGLE_PROJECT" {
  description = "ID Google Cloud проекту"
  type        = string
}

variable "GOOGLE_REGION" {
  description = "Регіон для створення ресурсу"
  type        = string
}

variable "GKE_NUM_NODES" {
  description = "Кількість вузлів для GKE кластеру"
  type        = number
}
