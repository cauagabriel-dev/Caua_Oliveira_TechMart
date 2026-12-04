/* =====================================================================
   HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
   CANDIDATO(A): Cauã Gabriel Oliveira da Silva
   TURMA: 2º Ano E.M. | DATA DE ENTREGA: 09/12/2026
   ARQUIVO: 02_sprint2_dml_dql.sql
   ===================================================================== */
   
USE db_techmart;

-- =====================================================================
-- Parte 2.1 → Carga Inicial do Sistema
-- =====================================================================


-- Regiões de Atuação
INSERT INTO regioes (id_regiao, nome_regiao) VALUES 
(1, 'Sudeste'), 
(2, 'Sul'), 
(3, 'Nordeste');


-- Unidades Filiais
INSERT INTO filiais (id_filial, nome_filial, cidade, id_regiao) VALUES 
(10, 'TechMart SP Paulista', 'São Paulo', 1), 
(20, 'TechMart RJ Copacabana', 'Rio de Janeiro', 1), 
(30, 'TechMart PR Curitiba', 'Curitiba', 2), 
(40, 'TechMart PE Recife', 'Recife', 3);


-- Departamentos Internos
INSERT INTO departamentos (id_departamento, nome_departamento) VALUES 
(1, 'TI & Inovação'), 
(2, 'Comercial & Vendas'), 
(3, 'Recursos Humanos'), 
(4, 'Logística & Suprimentos');


-- Quadro de Colaboradores
INSERT INTO colaboradores (id_colaborador, nome_colaborador, email_corporativo, cargo, salario_mensal, id_filial, id_departamento, id_supervisor) VALUES 
(1, 'Fernando Silva', 'fernando@techmart.com', 'Diretor Geral', 12000.00, 10, 2, NULL), 
(2, 'Roberto Costa', 'roberto@techmart.com', 'Líder de TI', 8500.00, 10, 1, 1), 
(3, 'Mariana Souza', 'mariana@techmart.com', 'Analista de Sistemas', 5800.00, 10, 1, 2), 
(4, 'Lucas Oliveira', 'lucas@techmart.com', 'Executivo de Vendas', 4200.00, 10, 2, 1), 
(5, 'Camila Rocha', 'camilla@techmart.com', 'Gerente Regional', 9000.00, 20, 2, 1), 
(6, 'Gabriel Santos', 'gabriel@techmart.com', 'Vendedor Pleno', 3400.00, 20, 2, 5), 
(7, 'Patricia Melo', 'patricia@techmart.com', 'Analista de RH', 4600.00, 30, 3, 5), 
(8, 'Diego Ferreira', 'diego@techmart.com', 'Trainee Corporativo', 2100.00, 40, NULL, 3);


-- Carteira de Clientes
INSERT INTO clientes (id_cliente, nome_cliente, numero_documento, tipo_cliente, cidade) VALUES 
(101, 'Alpha Tech Solutions SA', '11.222.333/0001-01', 'PJ', 'São Paulo'), 
(102, 'Ana Beatriz Nogueira', '123.456.789-00', 'PF', 'São Paulo'), 
(103, 'Carlos Eduardo Lopes', '234.567.890-11', 'PF', 'Rio de Janeiro'), 
(104, 'SulVarejo Comércio LTDA', '44.555.666/0001-99', 'PJ', 'Curitiba'), 
(105, 'Fernanda Vasconcelos', '345.678.901-22', 'PF', 'Belo Horizonte'), 
(106, 'Nordeste Digital ME', '77.888.999/0001-55', 'PJ', 'Recife');


-- Categorias e Catálogo de Produtos
INSERT INTO categorias (id_categoria, nome_categoria) VALUES 
(1, 'Hardware & Notebooks'), 
(2, 'Periféricos & Acessórios'), 
(3, 'Redes & Servidores'), 
(4, 'Mobiliário Corporativo');


INSERT INTO produtos (id_produto, nome_produto, preco_unitario, quantidade_estoque, id_categoria) VALUES 
(1001, 'Notebook Pro Workstation', 6000.00, 20, 1), 
(1002, 'SSD NVMe 1TB Ultra', 500.00, 40, 1), 
(1003, 'Mouse Vertical Ergonômico', 200.00, 60, 2), 
(1004, 'Teclado Mecânico RGB', 400.00, 35, 2), 
(1005, 'Switch Gigabit 24 Portas', 1500.00, 12, 3), 
(1006, 'Roteador Wi-Fi 6 Mesh', 800.00, 25, 3);


-- Histórico de Pedidos e Itens Pedidos
INSERT INTO pedidos (id_pedido, data_compra, id_cliente, id_filial, id_colaborador, valor_total) VALUES 
(5001, '2026-10-01', 101, 10, 4, 13000.00), 
(5002, '2026-10-03', 102, 10, 4, 600.00), 
(5003, '2026-10-05', 103, 20, 6, 3000.00), 
(5004, '2026-10-10', 104, 30, 7, 1600.00), 
(5005, '2026-10-12', 101, 10, 4, 1500.00), 
(5006, '2026-10-15', NULL, 20, 6, 400.00);


INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario_praticado) VALUES 
(5001, 1001, 2, 6000.00), 
(5001, 1002, 2, 500.00), 
(5002, 1003, 1, 200.00), 
(5002, 1004, 1, 400.00), 
(5003, 1005, 2, 1500.00), 
(5004, 1006, 2, 800.00), 
(5005, 1002, 3, 500.00), 
(5006, 1003, 2, 400.00);


-- =====================================================================
-- Parte 2.2 → As 10 Demandas de Relatórios da Diretoria
-- =====================================================================

-- 1. Desempenho das Lojas
SELECT 
    f.nome_filial AS filial, 
    COUNT(p.id_pedido) AS total_pedidos, 
    SUM(p.valor_total) AS faturamento_total, 
    AVG(p.valor_total) AS ticket_medio 
FROM pedidos p 
INNER JOIN filiais f ON p.id_filial = f.id_filial 
GROUP BY f.id_filial, f.nome_filial 
ORDER BY faturamento_total DESC;


-- 2. Capital Parado em Estoque
SELECT 
    c.nome_categoria AS categoria, 
    COUNT(p.id_produto) AS qtd_produtos_diferentes, 
    SUM(p.preco_unitario * p.quantidade_estoque) AS valor_total_estoque 
FROM produtos p 
INNER JOIN categorias c ON p.id_categoria = c.id_categoria 
GROUP BY c.id_categoria, c.nome_categoria 
HAVING SUM(p.preco_unitario * p.quantidade_estoque) > 25000.00 
ORDER BY valor_total_estoque DESC;


-- 3. Auditoria de Vendas Identificadas
SELECT 
    p.id_pedido AS numero_pedido, 
    p.data_compra, 
    c.nome_cliente, 
    c.tipo_cliente AS pf_ou_pj, 
    f.nome_filial, 
    v.nome_colaborador AS nome_vendedor, 
    p.valor_total 
FROM pedidos p 
INNER JOIN clientes c ON p.id_cliente = c.id_cliente 
INNER JOIN filiais f ON p.id_filial = f.id_filial 
INNER JOIN colaboradores v ON p.id_colaborador = v.id_colaborador;


-- 4. Custo Pessoal por Área
SELECT 
    d.nome_departamento AS departamento, 
    COUNT(col.id_colaborador) AS total_funcionarios, 
    COALESCE(SUM(col.salario_mensal), 0) AS custo_folha_salarial 
FROM departamentos d 
LEFT JOIN colaboradores col ON d.id_departamento = col.id_departamento 
GROUP BY d.id_departamento, d.nome_departamento 
ORDER BY custo_folha_salarial DESC;


-- 5. Revisão do Catálogo de Categorias
SELECT 
    c.nome_categoria AS categoria, 
    p.nome_produto AS produto, 
    p.preco_unitario 
FROM produtos p 
RIGHT JOIN categorias c ON p.id_categoria = c.id_categoria 
ORDER BY c.nome_categoria, p.nome_produto;


-- 6. Mapa de Liderança
SELECT 
    col.nome_colaborador AS colaborador, 
    col.cargo AS cargo_colaborador, 
    col.salario_mensal, 
    sup.nome_colaborador AS supervisor, 
    sup.cargo AS cargo_supervisor 
FROM colaboradores col 
LEFT JOIN colaboradores sup ON col.id_supervisor = sup.id_colaborador;


-- 7. Salários Acima do Padrão da Empresa
SELECT 
    col.nome_colaborador AS colaborador, 
    col.cargo, 
    col.salario_mensal, 
    fil.nome_filial AS filial 
FROM colaboradores col 
INNER JOIN filiais fil ON col.id_filial = fil.id_filial 
WHERE col.salario_mensal > (SELECT AVG(salario_mensal) FROM colaboradores) 
ORDER BY col.salario_mensal DESC;


-- 8. Campanha de Marketing - Clientes Ativos vs. Inativos
-- Relatório A (Ativos)
SELECT 
    c.id_cliente AS codigo, 
    c.nome_cliente, 
    c.cidade 
FROM clientes c 
WHERE EXISTS (
    SELECT 1 
    FROM pedidos p 
    WHERE p.id_cliente = c.id_cliente
);


-- Relatório B (Reativação / Inativos)
SELECT 
    c.id_cliente AS codigo, 
    c.nome_cliente, 
    c.cidade 
FROM clientes c 
WHERE NOT EXISTS (
    SELECT 1 
    FROM pedidos p 
    WHERE p.id_cliente = c.id_cliente
);


-- 9. Mapeamento Geográfico Unificado
SELECT nome_cliente AS nome, cidade, 'Cliente' AS tipo_registro FROM clientes 
UNION ALL 
SELECT nome_filial AS nome, cidade, 'Filial' AS tipo_registro FROM filiais;


-- 10. Premiação dos Vendedores Destaque
WITH VendasPorVendedor AS (
    SELECT 
        col.id_colaborador, 
        col.nome_colaborador AS vendedor, 
        SUM(p.valor_total) AS total_vendido 
    FROM pedidos p 
    INNER JOIN colaboradores col ON p.id_colaborador = col.id_colaborador 
    GROUP BY col.id_colaborador, col.nome_colaborador
) 
SELECT vendedor, total_vendido 
FROM VendasPorVendedor 
WHERE total_vendido > (SELECT AVG(total_vendido) FROM VendasPorVendedor) 
ORDER BY total_vendido DESC;