-- ============================================================
-- PARTE 2 — PROCEDURES PARA MANIPULAÇÃO DE DADOS (CRUD)
-- ============================================================
-- Autor: Enzo Vieira
-- Formação: SQL Database Specialist — DIO
-- Módulo: Técnicas Avançadas em Banco de Dados com MySQL
-- ============================================================

-- ============================================================
-- CENÁRIO 1 — UNIVERSIDADE
-- ============================================================
USE universidade;

DROP PROCEDURE IF EXISTS sp_crud_aluno;

DELIMITER //

CREATE PROCEDURE sp_crud_aluno(
    IN p_opcao INT,       -- 1=SELECT, 2=UPDATE, 3=DELETE, 4=INSERT
    IN p_id INT,
    IN p_nome VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_curso VARCHAR(50)
)
BEGIN
    CASE p_opcao
        WHEN 1 THEN -- SELECT
            SELECT id, nome, email, curso, created_at
            FROM aluno
            WHERE id = p_id;

        WHEN 2 THEN -- UPDATE
            UPDATE aluno
            SET nome = p_nome,
                email = p_email,
                curso = p_curso
            WHERE id = p_id;
            SELECT 'Aluno atualizado com sucesso' AS mensagem,
                   ROW_COUNT() AS linhas_afetadas;

        WHEN 3 THEN -- DELETE
            DELETE FROM aluno WHERE id = p_id;
            SELECT 'Aluno removido com sucesso' AS mensagem,
                   ROW_COUNT() AS linhas_afetadas;

        WHEN 4 THEN -- INSERT
            INSERT INTO aluno (nome, email, curso)
            VALUES (p_nome, p_email, p_curso);
            SELECT 'Aluno inserido com sucesso' AS mensagem,
                   LAST_INSERT_ID() AS novo_id;

        ELSE
            SELECT 'Opção inválida. Use: 1=SELECT, 2=UPDATE, 3=DELETE, 4=INSERT' AS erro;
    END CASE;
END //

DELIMITER ;

-- Exemplos de chamada:
-- CALL sp_crud_aluno(1, 1, '', '', '');                    -- SELECT aluno id=1
-- CALL sp_crud_aluno(4, 0, 'João Silva', 'joao@email.com', 'ADS'); -- INSERT
-- CALL sp_crud_aluno(2, 1, 'João Santos', 'joao.novo@email.com', 'Eng. Computação'); -- UPDATE
-- CALL sp_crud_aluno(3, 1, '', '', '');                    -- DELETE aluno id=1


-- ============================================================
-- CENÁRIO 2 — E-COMMERCE
-- ============================================================
USE ecommerce;

DROP PROCEDURE IF EXISTS sp_crud_produto;

DELIMITER //

CREATE PROCEDURE sp_crud_produto(
    IN p_opcao INT,           -- 1=SELECT, 2=UPDATE, 3=DELETE, 4=INSERT
    IN p_id INT,
    IN p_nome VARCHAR(150),
    IN p_descricao TEXT,
    IN p_preco DECIMAL(10,2),
    IN p_estoque INT,
    IN p_categoria_id INT
)
BEGIN
    CASE p_opcao
        WHEN 1 THEN -- SELECT
            SELECT p.id, p.nome, p.descricao, p.preco, p.estoque,
                   c.nome AS categoria, p.created_at
            FROM produto p
            LEFT JOIN categoria c ON p.categoria_id = c.id
            WHERE p.id = p_id;

        WHEN 2 THEN -- UPDATE
            UPDATE produto
            SET nome = p_nome,
                descricao = p_descricao,
                preco = p_preco,
                estoque = p_estoque,
                categoria_id = p_categoria_id
            WHERE id = p_id;
            SELECT 'Produto atualizado com sucesso' AS mensagem,
                   ROW_COUNT() AS linhas_afetadas;

        WHEN 3 THEN -- DELETE
            DELETE FROM produto WHERE id = p_id;
            SELECT 'Produto removido com sucesso' AS mensagem,
                   ROW_COUNT() AS linhas_afetadas;

        WHEN 4 THEN -- INSERT
            INSERT INTO produto (nome, descricao, preco, estoque, categoria_id)
            VALUES (p_nome, p_descricao, p_preco, p_estoque, p_categoria_id);
            SELECT 'Produto inserido com sucesso' AS mensagem,
                   LAST_INSERT_ID() AS novo_id;

        ELSE
            SELECT 'Opção inválida. Use: 1=SELECT, 2=UPDATE, 3=DELETE, 4=INSERT' AS erro;
    END CASE;
END //

DELIMITER ;

-- Exemplos de chamada:
-- CALL sp_crud_produto(1, 1, '', '', 0, 0, 0);                            -- SELECT produto id=1
-- CALL sp_crud_produto(4, 0, 'Notebook Gamer', 'RTX 4060, 16GB RAM', 4500.00, 10, 1); -- INSERT
-- CALL sp_crud_produto(2, 1, 'Notebook Gamer Pro', 'RTX 4070, 32GB RAM', 5200.00, 5, 1); -- UPDATE
-- CALL sp_crud_produto(3, 1, '', '', 0, 0, 0);                            -- DELETE produto id=1


-- ============================================================
-- OBSERVAÇÕES IMPORTANTES
-- ============================================================
-- 1. SEMPRE execute `USE nome_do_banco;` antes de criar/chamar procedures
-- 2. DELIMITER // ... DELIMITER ; necessário para blocos com ; interno
-- 3. ROW_COUNT() retorna linhas afetadas pelo último UPDATE/DELETE/INSERT
-- 4. LAST_INSERT_ID() retorna o AUTO_INCREMENT do último INSERT
-- 5. Variável de controle (p_opcao) centraliza o CRUD em uma procedure
-- 6. CASE é mais legível que IF aninhado para múltiplas opções
-- 7. Trate erros com DECLARE CONTINUE HANDLER em produção