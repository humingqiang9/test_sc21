# Arquivo de variáveis do Terraform com nome aleatório para entrada de usuário

variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "meu-projeto"
}

variable "instance_count" {
  description = "Número de instâncias a serem criadas"
  type        = number
  default     = 1
}

variable "ami_id" {
  description = "ID da imagem AMI a ser usada"
  type        = string
  default     = "ami-0abcdef1234567890"
}

variable "vpc_id" {
  description = "ID da VPC onde os recursos serão criados"
  type        = string
  default     = "vpc-12345678"
}

variable "key_pair" {
  description = "Nome do par de chaves para acesso às instâncias"
  type        = string
  default     = "minha-chave"
}