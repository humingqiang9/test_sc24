# Variáveis do Terraform para entrada de usuário

variable "instance_name" {
  description = "Nome da instância"
  type        = string
  default     = "minha-instancia"
}

variable "instance_type" {
  description = "Tipo da instância (ex: t2.micro)"
  type        = string
  default     = "t2.micro"
}

variable "region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-1"
}

variable "key_name" {
  description = "Nome da chave SSH"
  type        = string
  default     = ""
}

variable "vpc_id" {
  description = "ID da VPC"
  type        = string
  default     = ""
}

# Variável que solicitará entrada do usuário (sem valor padrão)
variable "environment" {
  description = "Ambiente (dev, staging, prod)"
  type        = string
}