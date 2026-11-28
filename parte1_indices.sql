-- ============================================================
-- PARTE 1 — CRIAÇÃO DE ÍNDICES PARA CONSULTAS (CENÁRIO COMPANY)
-- ============================================================
-- Autor: Enzo Vieira
-- Formação: SQL Database Specialist — DIO
-- Módulo: Técnicas Avançadas em Banco de Dados com MySQL
-- ============================================================

-- Seleciona o banco de dados
USE company;

-- ============================================================
-- QUERIES PARA RESPONDER AS PERGUNTAS DE NEGÓCIO
-- ============================================================

-- 1. Qual o departamento com maior número de pessoas?
SELECT d.nome AS departamento, COUNT(f.id) AS total_funcionarios
FROM departamento d
JOIN funcionario f ON f.departamento_id = d.id
GROUP BY d.nome
ORDER BY total_funcionarios DESC
LIMIT 1;

-- 2. Quais são os departamentos por cidade?
SELECT c.nome AS cidade, d.nome AS departamento
FROM departamento d
JOIN cidade c ON d.cidade_id = c.id
ORDER BY c.nome, d.nome;

-- 3. Relação de empregados por departamento
SELECT d.nome AS departamento, f.nome AS funcionario, f.cargo, f.salario
FROM funcionario f
JOIN departamento d ON f.departamento_id = d.id
ORDER BY d.nome, f.nome;

-- ============================================================
-- ÍNDICES CRIADOS — COM JUSTIFICATIVA EM COMENTÁRIOS
-- ============================================================

-- Índice em funcionario.departamento_id
-- Justificativa: FK usada no JOIN (query 1 e 3) e no GROUP BY (query 1).
-- Tipo: B-Tree (padrão InnoDB) — boa seletividade, suporta range e ORDER BY.
CREATE INDEX idx_func_departamento ON funcionario(departamento_id);

-- Índice em departamento.cidade_id
-- Justificativa: FK usada no JOIN com cidade (query 2).
-- Tipo: B-Tree — seletividade média/alta, suporta ORDER BY cidade.
CREATE INDEX idx_dept_cidade ON departamento(cidade_id);

-- Índice composto em funcionario(departamento_id, nome)
-- Justificativa: Query 3 faz JOIN por departamento_id e ORDER BY departamento, nome.
-- Índice composto evita filesort e cobre ambas as colunas.
CREATE INDEX idx_func_dept_nome ON funcionario(departamento_id, nome);

-- Índice UNIQUE em funcionario.email
-- Justificativa: Garante integridade — email deve ser único por funcionário.
-- Tipo: Unique (B-Tree interno) — também acelera buscas por email.
ALTER TABLE funcionario ADD UNIQUE INDEX idx_func_email (email);

-- Índice UNIQUE em departamento.nome
-- Justificativa: Nome do departamento deve ser único (regra de negócio).
ALTER TABLE departamento ADD UNIQUE INDEX idx_dept_nome (nome);

-- Exemplo de índice HASH (apenas para igualdade exata)
-- Descomente se tiver coluna de baixa cardinalidade com buscas de igualdade exata
-- CREATE INDEX idx_func_ativo ON funcionario(ativo) USING HASH;

-- ============================================================
-- NOTAS ADICIONAIS
-- ============================================================
-- * Índices B-Tree são o padrão no InnoDB e servem para: =, >, <, >=, <=, BETWEEN, LIKE 'prefix%', ORDER BY, GROUP BY
-- * Índices HASH servem APENAS para igualdade exata (=, IN). Não suportam range nem ORDER BY.
-- * Índices compostos: ordem das colunas importa! Coloque primeiro a coluna de maior seletividade ou a usada no WHERE/JOIN.
-- * Evite indexar colunas de baixíssima cardinalidade (ex: boolean, status com 2-3 valores) — o optimizer ignora.
-- * Monitore com EXPLAIN ANALYZE para confirmar uso dos índices.