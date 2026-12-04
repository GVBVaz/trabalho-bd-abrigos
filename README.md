# Trabalho Final de Banco de Dados — 2026.2

Sistema de gestão de abrigos e ONGs de proteção animal (adoção, saúde e doações),
enquadrado no **ODS 15 — Vida Terrestre** da Agenda 2030 da ONU.

**Universidade Federal de São Paulo — Instituto de Ciência e Tecnologia**
Disciplina: Banco de Dados — Profa. Daniela Leal Musa

## Integrantes

| Integrante | RA |
|---|---|
| Gabriel Vaz Baruel | 176.323 |
| Letícia Fonseca Pereira | 176.561 |
| Maria Paula Martins Paschoalotto | 178.497 |

## SGBD

- **SGBD:** PostgreSQL
- **Fabricante:** PostgreSQL Global Development Group
- **Hospedagem:** Neon (PostgreSQL serverless)

## Estrutura dos scripts

Os scripts devem ser executados **nesta ordem**, num banco limpo:

| Ordem | Arquivo | Conteúdo |
|---|---|---|
| 1 | `01_schema.sql` | DDL — criação das 13 tabelas, PKs, FKs e restrições |
| 2 | `02_inserts.sql` | Carga de dados — mínimo ~10 tuplas por tabela |
| 3 | `03_queries.sql` | 18 consultas SQL (10 básicas com join, 3 LEFT/RIGHT JOIN, 5 de agregação) |

### Como executar no Neon

Com a connection string do Neon (nunca versionada), rodar via `psql`:

```bash
psql "<CONNECTION_STRING_DO_NEON>" -f 01_schema.sql
psql "<CONNECTION_STRING_DO_NEON>" -f 02_inserts.sql
psql "<CONNECTION_STRING_DO_NEON>" -f 03_queries.sql
```

> **Atenção:** a connection string contém usuário e senha. Nunca a coloque em
> arquivos versionados. Use o editor SQL do Neon ou passe a string direto no terminal.

## Divisão de responsabilidades (Parte 2)

| Integrante | Módulo | Tabelas |
|---|---|---|
| Gabriel | Estrutura, Voluntariado e Finanças | Abrigo, Voluntario, Presta_Servico, Doacao_Financeira |
| Letícia | Núcleo Animal e Adoção | Adotante, Adocao, Animal |
| Maria Paula | Saúde, Vacinação e Castração | Veterinario, Vacina, Campanha_Castracao, Consulta, Aplicacao_Vacina, Procedimento_Castracao |

## Convenção de nomes

No banco, os identificadores são escritos **sem acento e sem barra** para evitar a
necessidade de aspas duplas em SQL (ex.: `Voluntario`, `Adocao`, `Castracao`, `UF`,
`Peso_Pre_Cirurgico`). Os nomes "originais" (com acento) aparecem apenas no relatório
final e no diagrama ER.
