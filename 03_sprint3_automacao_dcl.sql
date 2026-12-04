/* =====================================================================
   HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
   CANDIDATO(A): Cauã Gabriel Oliveira da Silva
   TURMA: 2º Ano E.M. | DATA DE ENTREGA: 09/12/2026
   ARQUIVO: 03_sprint3_automacao_dcl.sql
   ===================================================================== */

USE db_techmart;

-- =====================================================================
-- Parte 3.1 → Automação de Processos Comerciais
-- =====================================================================

-- 1. Campanha Promocional Automatizada
DROP PROCEDURE IF EXISTS sp_aplicar_desconto_categoria;
DELIMITER //

CREATE PROCEDURE sp_aplicar_desconto_categoria(
    IN p_id_categoria INT,
    IN p_percentual_desconto DECIMAL(5, 2)
)
BEGIN
    DECLARE v_quantidade_afetada INT DEFAULT 0;

    -- Trava de segurança: bloqueia desconto <= 0% ou > 50%
    IF p_percentual_desconto <= 0 OR p_percentual_desconto > 50 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERRO: Percentual inválido. O desconto deve ser maior que 0% e no máximo 50%.';
    END IF;

    -- Atualiza os preços dos produtos da categoria informada
    UPDATE produtos
    SET preco_unitario = ROUND(preco_unitario * (1 - (p_percentual_desconto / 100)), 2)
    WHERE id_categoria = p_id_categoria;

    -- Captura quantos produtos foram alterados
    SET v_quantidade_afetada = ROW_COUNT();

    -- Registra automaticamente na tabela log_auditoria_operacoes
    INSERT INTO log_auditoria_operacoes (tipo_operacao, descricao, usuario_banco)
    VALUES (
        'CAMPANHA_PROMOCIONAL',
        CONCAT('Desconto de ', p_percentual_desconto, '% aplicado na categoria ID ', p_id_categoria, '. Produtos afetados: ', v_quantidade_afetada),
        CURRENT_USER()
    );

    -- Mensagem de retorno
    SELECT CONCAT('Sucesso! Desconto de ', p_percentual_desconto, '% aplicado em ', v_quantidade_afetada, ' produto(s).') AS Mensagem;
END //

DELIMITER ;

-- Teste 3.1.A: Trava de desconto (Descomente os 3 primeiros para ver os erros)
CALL sp_aplicar_desconto_categoria(1, 0);
CALL sp_aplicar_desconto_categoria(1, -10);
CALL sp_aplicar_desconto_categoria(1, 60);
CALL sp_aplicar_desconto_categoria(2, 10.00);

-- 2. Classificador Automático de Clientes
DROP FUNCTION IF EXISTS fn_classificar_fidelidade_cliente;
DELIMITER //

CREATE FUNCTION fn_classificar_fidelidade_cliente(p_id_cliente INT)
RETURNS VARCHAR(30)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total_gasto DECIMAL(10, 2) DEFAULT 0.00;

    SELECT COALESCE(SUM(valor_total), 0.00) INTO v_total_gasto
    FROM pedidos
    WHERE id_cliente = p_id_cliente;

    IF v_total_gasto > 10000.00 THEN
        RETURN 'DIAMANTE';
    ELSEIF v_total_gasto >= 2000.00 THEN
        RETURN 'OURO';
    ELSEIF v_total_gasto >= 1.00 THEN
        RETURN 'PRATA';
    ELSE
        RETURN 'PROSPECT (SEM COMPRAS)';
    END IF;
END //

DELIMITER ;

-- Teste 3.1.B: Classificação de Fidelidade (101=DIAMANTE, 103=OURO, 102=PRATA, 105=PROSPECT)
SELECT id_cliente, nome_cliente, fn_classificar_fidelidade_cliente(id_cliente) AS nivel_fidelidade
FROM clientes;


-- =====================================================================
-- Parte 3.2 → Blindagem Reativa de Estoque e Faturamento (TRIGGERS)
-- =====================================================================

-- 1. Barreira Contra Furo de Estoque e Preenchimento Automático de Preço (BEFORE INSERT)
DROP TRIGGER IF EXISTS trg_itens_pedido_before_insert;
DELIMITER //

CREATE TRIGGER trg_itens_pedido_before_insert
BEFORE INSERT ON itens_pedido
FOR EACH ROW
BEGIN
    DECLARE v_estoque_atual INT DEFAULT 0;
    DECLARE v_preco_oficial DECIMAL(10, 2) DEFAULT 0.00;

    -- Busca o estoque atual e o preço oficial do produto
    SELECT quantidade_estoque, preco_unitario 
    INTO v_estoque_atual, v_preco_oficial
    FROM produtos
    WHERE id_produto = NEW.id_produto;

    -- Verifica se há estoque suficiente
    IF NEW.quantidade > v_estoque_atual THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERRO DE ESTOQUE: Quantidade solicitada excede o saldo disponível na prateleira.';
    END IF;

    -- Se o preço praticado vier vazio (NULL) ou menor/igual a zero, preenche com o preço oficial
    IF NEW.preco_unitario_praticado IS NULL OR NEW.preco_unitario_praticado <= 0 THEN
        SET NEW.preco_unitario_praticado = v_preco_oficial;
    END IF;
END //

DELIMITER ;


-- 2. Baixa de Prateleira, Atualização da Conta e Auditoria (AFTER INSERT)
DROP TRIGGER IF EXISTS trg_itens_pedido_after_insert;
DELIMITER //

CREATE TRIGGER trg_itens_pedido_after_insert
AFTER INSERT ON itens_pedido
FOR EACH ROW
BEGIN
    DECLARE v_subtotal DECIMAL(10, 2);
    SET v_subtotal = NEW.quantidade * NEW.preco_unitario_praticado;

    -- Desconta a quantidade vendida do estoque
    UPDATE produtos
    SET quantidade_estoque = quantidade_estoque - NEW.quantidade
    WHERE id_produto = NEW.id_produto;

    -- Soma o valor do item no total do pedido
    UPDATE pedidos
    SET valor_total = valor_total + v_subtotal
    WHERE id_pedido = NEW.id_pedido;

    -- Registra a operação no log de auditoria
    INSERT INTO log_auditoria_operacoes (tipo_operacao, descricao, usuario_banco)
    VALUES (
        'BAIXA_ESTOQUE_VENDA',
        CONCAT('Pedido #', NEW.id_pedido, ': Baixa de ', NEW.quantidade, ' un. do produto ID ', NEW.id_produto, ' (Subtotal: R$ ', v_subtotal, ')'),
        CURRENT_USER()
    );
END //

DELIMITER ;


-- 3. Devolução de Mercadoria e Estorno (AFTER DELETE)
DROP TRIGGER IF EXISTS trg_itens_pedido_after_delete;
DELIMITER //

CREATE TRIGGER trg_itens_pedido_after_delete
AFTER DELETE ON itens_pedido
FOR EACH ROW
BEGIN
    DECLARE v_subtotal DECIMAL(10, 2);
    SET v_subtotal = OLD.quantidade * OLD.preco_unitario_praticado;

    -- Devolve as unidades ao estoque
    UPDATE produtos
    SET quantidade_estoque = quantidade_estoque + OLD.quantidade
    WHERE id_produto = OLD.id_produto;

    -- Abate o valor do total do pedido
    UPDATE pedidos
    SET valor_total = valor_total - v_subtotal
    WHERE id_pedido = OLD.id_pedido;

    -- Registra o estorno no log de auditoria
    INSERT INTO log_auditoria_operacoes (tipo_operacao, descricao, usuario_banco)
    VALUES (
        'ESTORNO_DEVOLUCAO',
        CONCAT('Pedido #', OLD.id_pedido, ': Devolução de ', OLD.quantidade, ' un. do produto ID ', OLD.id_produto, ' (Estorno: R$ ', v_subtotal, ')'),
        CURRENT_USER()
    );
END //

DELIMITER ;

-- Teste 3.2: Triggers de Estoque e Faturamento
-- Inserindo item com preço 0 no pedido 5006 (Mouse ID 1003 custa 200.00 e tem 60 no estoque)
INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario_praticado)
VALUES (5006, 1003, 5, 0.00);

-- Conferindo se baixou estoque (de 60 para 55) e somou R$ 1.000,00 no pedido 5006 (de 400 para 1400)
SELECT id_produto, nome_produto, preco_unitario, quantidade_estoque FROM produtos WHERE id_produto = 1003;
SELECT id_pedido, valor_total FROM pedidos WHERE id_pedido = 5006;

-- Teste de furo de estoque (Descomente para ver o erro de estoque insuficiente)
-- INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario_praticado) VALUES (5006, 1003, 999, 0.00);

-- Conferindo o log de auditoria
SELECT * FROM log_auditoria_operacoes;


-- =====================================================================
-- Parte 3.3 → Perfis de Acesso e Segurança da Informação (DCL)
-- =====================================================================

-- Limpeza prévia caso o script seja reexecutado
DROP USER IF EXISTS 'admin_dba'@'localhost';
DROP USER IF EXISTS 'gerente_comercial'@'localhost';
DROP USER IF EXISTS 'operador_pdv'@'localhost';

-- 1. Administrador do Banco
CREATE USER 'admin_dba'@'localhost' IDENTIFIED BY 'Dba@Tech2026';
GRANT ALL PRIVILEGES ON db_techmart.* TO 'admin_dba'@'localhost' WITH GRANT OPTION;

-- 2. Gerente Comercial
CREATE USER 'gerente_comercial'@'localhost' IDENTIFIED BY 'Gerente@2026';
GRANT SELECT ON db_techmart.* TO 'gerente_comercial'@'localhost';
GRANT INSERT, UPDATE, DELETE ON db_techmart.produtos TO 'gerente_comercial'@'localhost';
GRANT EXECUTE ON PROCEDURE db_techmart.sp_aplicar_desconto_categoria TO 'gerente_comercial'@'localhost';
GRANT EXECUTE ON FUNCTION db_techmart.fn_classificar_fidelidade_cliente TO 'gerente_comercial'@'localhost';

-- 3. Operador de Caixa
CREATE USER 'operador_pdv'@'localhost' IDENTIFIED BY 'Pdv@2026';
GRANT SELECT ON db_techmart.produtos TO 'operador_pdv'@'localhost';
GRANT SELECT ON db_techmart.clientes TO 'operador_pdv'@'localhost';
GRANT SELECT, INSERT ON db_techmart.pedidos TO 'operador_pdv'@'localhost';
GRANT SELECT, INSERT ON db_techmart.itens_pedido TO 'operador_pdv'@'localhost';

-- 4. Ajuste de Auditoria: Remove alteração direta na tabela produtos do gerente
REVOKE INSERT, UPDATE, DELETE ON db_techmart.produtos FROM 'gerente_comercial'@'localhost';

FLUSH PRIVILEGES;

-- Conferindo permissões dos usuários
SHOW GRANTS FOR 'admin_dba'@'localhost';
SHOW GRANTS FOR 'gerente_comercial'@'localhost';
SHOW GRANTS FOR 'operador_pdv'@'localhost';

USE db_techmart;
SELECT * FROM log_auditoria_operacoes;
SELECT nome_cliente, fn_classificar_fidelidade_cliente(id_cliente) AS nivel FROM clientes;