# Personalizando o Banco de Dados com Índices e Procedures

Desafio prático da formação **SQL Database Specialist** (DIO) — Módulo: Técnicas Avançadas em Banco de Dados com MySQL.

## 📋 Descrição do Projeto

Este repositório contém a solução do desafio dividido em duas partes:

1. **Criação de índices** para otimizar consultas em um cenário de e-commerce/company
2. **Procedures armazenadas** para manipulação de dados (CRUD via variável de controle)

## 🎯 Objetivos

### Parte 1 — Índices
- Criar queries SQL para responder perguntas de negócio
- Identificar colunas candidatas a índices (FKs, WHERE, JOIN, ORDER BY)
- Criar índices apropriados (B-Tree, Hash, Composto, Unique)
- Documentar justificativa de cada índice

### Parte 2 — Procedures
- Procedure com operações INSERT, UPDATE, DELETE, SELECT
- Controle de fluxo via `CASE` / `IF`
- Variável de controle define a operação (1=SELECT, 2=UPDATE, 3=DELETE, 4=INSERT)
- Aplicado em cenários: **Universidade** e **E-commerce**

## 🗂 Estrutura

```
.
├── parte1_indices.sql      # Queries + índices com comentários
├── parte2_procedures.sql   # Procedures para universidade e e-commerce
└── README.md               # Este arquivo
```

## 🛠 Como Executar

```bash
# 1. Crie os bancos e tabelas (exemplo)
mysql -u root -p < schema.sql

# 2. Rode os índices
mysql -u root -p < parte1_indices.sql

# 3. Crie as procedures
mysql -u root -p < parte2_procedures.sql

# 4. Teste as procedures
CALL sp_crud_aluno(1, 1, '', '', '');  -- SELECT
CALL sp_crud_aluno(4, 0, 'Novo', 'novo@email.com', 'ADS'); -- INSERT
```

## 📚 Conceitos Aplicados

| Conceito | Aplicação |
|----------|-----------|
| B-Tree Index | Padrão para FKs, JOINs, ranges |
| Hash Index | Igualdade exata (baixa cardinalidade) |
| Composite Index | Queries com múltiplas colunas no WHERE/ORDER BY |
| Unique Index | Integridade (ex: email, CPF) |
| Stored Procedure | Encapsulamento de lógica transacional |
| SQL Dinâmico | Flexibilidade via variável de controle |

## 👤 Autor

**Enzo Vieira**
- GitHub: [@Enzo-Vieira-DIO](https://github.com/Enzo-Vieira-DIO)
- LinkedIn: [Enzo Vieira](https://linkedin.com/in/enzovieira)

---

*Formação SQL Database Specialist — Digital Innovation One*