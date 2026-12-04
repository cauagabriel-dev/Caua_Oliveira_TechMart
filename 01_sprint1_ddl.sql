/* =====================================================================
   HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
   CANDIDATO(A): Cauã Gabriel Oliveira da Silva
   TURMA: 2º Ano E.M. | DATA DE ENTREGA: 09/12/2026
   ARQUIVO: 01_sprint1_ddl.sql
   ===================================================================== */

DROP DATABASE IF EXISTS db_techmart;

-- Criando um novo db
CREATE DATABASE db_techmart;
USE db_techmart;


-- 1. Atuação Geográfica
-- Tabela das regioes
CREATE TABLE regioes (
	id_regiao INT PRIMARY KEY AUTO_INCREMENT,
    nome_regiao VARCHAR (50) NOT NULL UNIQUE
);


-- Tabela das filiais
CREATE TABLE filiais (
	id_filial INT PRIMARY KEY AUTO_INCREMENT,
    nome_filial VARCHAR (100) NOT NULL UNIQUE,
    cidade VARCHAR (50) NOT NULL,
    id_regiao INT NOT NULL,
    FOREIGN KEY (id_regiao) REFERENCES regioes(id_regiao)
);


-- 2. Estrutura de Pessoas e Liderança
-- Tabela dos Departamentos
CREATE TABLE departamentos (
	id_departamento INT PRIMARY KEY AUTO_INCREMENT,
    nome_departamento VARCHAR (100) NOT NULL UNIQUE
);


-- Tabela de Colaboradores
CREATE TABLE colaboradores (
	id_colaborador INT PRIMARY KEY AUTO_INCREMENT,
    nome_colaborador VARCHAR (100) NOT NULL,
    email_corporativo VARCHAR (100) NOT NULL UNIQUE,
    cargo VARCHAR (50) NOT NULL,
    salario_mensal DECIMAL (10, 2) NOT NULL DEFAULT 0.00,
    
    id_filial INT NOT NULL,
    FOREIGN KEY (id_filial) REFERENCES filiais(id_filial),
    
    id_departamento INT NULL,
    FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento),
    
    id_supervisor INT NULL,
    FOREIGN KEY (id_supervisor) REFERENCES colaboradores(id_colaborador)
);


-- 3. Carteira de Clientes
-- Tabela Clientes
CREATE TABLE clientes (
	id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome_cliente VARCHAR (100) NOT NULL,
    numero_documento VARCHAR (20) NOT NULL UNIQUE,
    tipo_cliente VARCHAR (20) NOT NULL, -- 'PF' ou 'PJ'
    cidade VARCHAR (50) NOT NULL
);


-- 4. Catálogo de Mercadorias
-- Tabela de Categorias
CREATE TABLE categorias (
	id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome_categoria VARCHAR (50) NOT NULL UNIQUE
);


-- Tabela de Produtos
CREATE TABLE produtos (
	id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR (100) NOT NULL UNIQUE,
    preco_unitario DECIMAL (10, 2) NOT NULL,
    quantidade_estoque INT NOT NULL DEFAULT 0,
    
    id_categoria INT NOT NULL,
	FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);


-- 5. Operação de Vendas
-- Tabela de Pedidos
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    data_compra DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    
    id_filial INT NOT NULL,
    FOREIGN KEY (id_filial) REFERENCES filiais(id_filial),
    
    id_colaborador INT NOT NULL,
    FOREIGN KEY (id_colaborador) REFERENCES colaboradores(id_colaborador),
    
    id_cliente INT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);


-- Tabela de Itens do Pedido
CREATE TABLE itens_pedido (
    id_item_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    
    id_produto INT NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto),
    
    quantidade INT NOT NULL,
    preco_unitario_praticado DECIMAL(10, 2) NOT NULL
);


-- 6. Rastreabilidade do Sistema
-- Tabela de Rastreabilidade e Auditoria
CREATE TABLE log_auditoria_operacoes (
    id_log INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo_operacao VARCHAR(50) NOT NULL,
    descricao VARCHAR(300) NOT NULL,
    usuario_banco VARCHAR(100) NOT NULL
);