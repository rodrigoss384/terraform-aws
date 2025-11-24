variable "access_key" {
  type      = string
  sensitive = true
} #Com o sensitive true, 
# o valor não aparece nos logs do Terraform
# nem no plan do terraform
variable "secret_key" {
  type      = string
  sensitive = true
}