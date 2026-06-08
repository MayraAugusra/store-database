# 🗄️ Store Database

Banco de dados de uma loja criado com PostgreSQL.

## 📋 Tabelas

### clients
Armazena os dados dos clientes.
| Coluna | Tipo |
|--------|------|
| id_client | SERIAL PRIMARY KEY |
| cli_name | VARCHAR(50) |
| birthdate | DATE |
| address | VARCHAR(100) |
| city | VARCHAR(30) |
| email | VARCHAR(50) |
| phone | VARCHAR(20) |

### sellers
Armazena os dados dos vendedores.
| Coluna | Tipo |
|--------|------|
| id_seller | SERIAL PRIMARY KEY |
| sel_name | VARCHAR(50) |
| birthdate | DATE |
| address | VARCHAR(100) |
| email | VARCHAR(50) |
| register_number | INTEGER |
| admission_date | DATE |

### products
Armazena os produtos da loja.
| Coluna | Tipo |
|--------|------|
| id_product | SERIAL PRIMARY KEY |
| prod_name | VARCHAR(50) |
| category | VARCHAR(50) |
| description | TEXT |
| price | MONEY |

### sales
Armazena as vendas realizadas.
| Coluna | Tipo |
|--------|------|
| id_sales | SERIAL PRIMARY KEY |
| seller_id | INTEGER (FK sellers) |
| client_id | INTEGER (FK clients) |

## 🛠️ Tecnologias
- PostgreSQL 17
- pgAdmin 4