terraform {
  required_version = ">=1.0.0" # Para controlar a versão do Terraform, Ex: ">= 1.0.0, < 1.3.0" - Só vai rodar
  # em versões maiores ou igual a 1.0.0 e menores que 1.3.0.
  # funciona com operadores de comparação: >=, <=, ~>(Da citada até a última lançada), etc.

  required_providers { #Pode definir quantos providers quiser
    aws = {
      version = "6.21.0"
      source  = "hashicorp/aws"
    } # Se for declarar mais providers, coloque fora dessa chave, cada um deve ter seu abre chave e fecha chave.

  }

  backend "s3" {
    bucket = "bucket-terraform-remote-state-rodrigo-estudante384" #Nome do bucket S3
    key    = "aws-ec2/terraform.tfstate"                          #Caminho dentro do bucket onde o arquivo de estado será salvo
    region = "us-east-2"                                          #Região onde o bucket S3 está localizado

  }

}

provider "aws" {
  region     = "us-east-2" #Definindo a região padrão para o provider AWS
  default_tags { #Para adicionar tags padrão em todos os recursos
    tags = {
      owner      = "Rodrigo"
      managed-by = "terraform"
    }
  }
}

data "terraform_remote_state" "vpc" {
  backend  = "s3"
  config = {
    bucket = "bucket-terraform-remote-state-rodrigo-estudante384"
    key    = "terraform/terraform.tfstate"
    region   = "us-east-2"
  }
}
