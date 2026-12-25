# terraform-study

![Containers em planta técnica no terraform plan, que viram containers reais no terraform apply](docs/capa.png)

Projeto de estudos de Terraform usando Docker local, sem precisar de conta em nuvem.

## O que é criado

- **Containers web** (`nginx:alpine`): um para cada item do mapa `web_containers`
- **Postgres** (`postgres:17-alpine`): container `my-postgres`, acessível apenas pela rede interna
- **Rede** `app-network`: conecta todos os containers
- **Volume** `db-data`: guarda os dados do Postgres

## Pré-requisitos

- [Terraform](https://developer.hashicorp.com/terraform/install)
- [Docker](https://docs.docker.com/get-docker/) em execução

## Como usar

Crie seu arquivo de variáveis e troque a senha de exemplo:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Depois, crie o ambiente:

```bash
terraform init
terraform plan
terraform apply
```

As URLs aparecem no output `application_url`. Com os valores padrão:

- web: http://localhost:5000
- admin: http://localhost:5002

Para remover tudo:

```bash
terraform destroy
```

> **Atenção:** o `destroy` também apaga o volume `db-data`, com os dados do banco.

## Variáveis

| Nome | Tipo | Padrão | Descrição |
| --- | --- | --- | --- |
| `web_containers` | `map(number)` | `{ web = 5000, admin = 5002 }` | Nome do container => porta externa |
| `db_password` | `string` (sensível) | obrigatória | Senha do Postgres |

Regras de `web_containers`:

- nomes com pelo menos 3 caracteres
- portas entre 1024 e 65535, sem repetição
- a porta 5432 é reservada para o Postgres

O `sensitive` só esconde a senha na saída do terminal. Ela continua em texto puro no state, por isso `terraform.tfvars` e `*.tfstate` estão no `.gitignore`.

## Estrutura

| Arquivo | Conteúdo |
| --- | --- |
| `versions.tf` | Versão do provider |
| `providers.tf` | Configuração do provider Docker |
| `variables.tf` | Variáveis e validações |
| `network.tf` | Rede |
| `web.tf` | Imagem e containers web |
| `database.tf` | Postgres e volume |
| `outputs.tf` | URLs dos containers web |

## Conceitos praticados

- `validation` e `precondition`
- Variáveis sensíveis e `terraform.tfvars`
- Redes e volumes Docker
- `moved` para renomear recursos sem recriá-los
- `for_each` com mapas e expressões `for`
