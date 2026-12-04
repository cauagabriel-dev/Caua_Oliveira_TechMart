CREATE DATABASE  IF NOT EXISTS `db_techmart` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_techmart`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: db_techmart
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nome_categoria` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `nome_categoria` (`nome_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Hardware & Notebooks'),(4,'Mobiliário Corporativo'),(2,'Periféricos & Acessórios'),(3,'Redes & Servidores');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome_cliente` varchar(100) NOT NULL,
  `numero_documento` varchar(20) NOT NULL,
  `tipo_cliente` varchar(20) NOT NULL,
  `cidade` varchar(50) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `numero_documento` (`numero_documento`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (101,'Alpha Tech Solutions SA','11.222.333/0001-01','PJ','São Paulo'),(102,'Ana Beatriz Nogueira','123.456.789-00','PF','São Paulo'),(103,'Carlos Eduardo Lopes','234.567.890-11','PF','Rio de Janeiro'),(104,'SulVarejo Comércio LTDA','44.555.666/0001-99','PJ','Curitiba'),(105,'Fernanda Vasconcelos','345.678.901-22','PF','Belo Horizonte'),(106,'Nordeste Digital ME','77.888.999/0001-55','PJ','Recife');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colaboradores`
--

DROP TABLE IF EXISTS `colaboradores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colaboradores` (
  `id_colaborador` int NOT NULL AUTO_INCREMENT,
  `nome_colaborador` varchar(100) NOT NULL,
  `email_corporativo` varchar(100) NOT NULL,
  `cargo` varchar(50) NOT NULL,
  `salario_mensal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `id_filial` int NOT NULL,
  `id_departamento` int DEFAULT NULL,
  `id_supervisor` int DEFAULT NULL,
  PRIMARY KEY (`id_colaborador`),
  UNIQUE KEY `email_corporativo` (`email_corporativo`),
  KEY `id_filial` (`id_filial`),
  KEY `id_departamento` (`id_departamento`),
  KEY `id_supervisor` (`id_supervisor`),
  CONSTRAINT `colaboradores_ibfk_1` FOREIGN KEY (`id_filial`) REFERENCES `filiais` (`id_filial`),
  CONSTRAINT `colaboradores_ibfk_2` FOREIGN KEY (`id_departamento`) REFERENCES `departamentos` (`id_departamento`),
  CONSTRAINT `colaboradores_ibfk_3` FOREIGN KEY (`id_supervisor`) REFERENCES `colaboradores` (`id_colaborador`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colaboradores`
--

LOCK TABLES `colaboradores` WRITE;
/*!40000 ALTER TABLE `colaboradores` DISABLE KEYS */;
INSERT INTO `colaboradores` VALUES (1,'Fernando Silva','fernando@techmart.com','Diretor Geral',12000.00,10,2,NULL),(2,'Roberto Costa','roberto@techmart.com','Líder de TI',8500.00,10,1,1),(3,'Mariana Souza','mariana@techmart.com','Analista de Sistemas',5800.00,10,1,2),(4,'Lucas Oliveira','lucas@techmart.com','Executivo de Vendas',4200.00,10,2,1),(5,'Camila Rocha','camilla@techmart.com','Gerente Regional',9000.00,20,2,1),(6,'Gabriel Santos','gabriel@techmart.com','Vendedor Pleno',3400.00,20,2,5),(7,'Patricia Melo','patricia@techmart.com','Analista de RH',4600.00,30,3,5),(8,'Diego Ferreira','diego@techmart.com','Trainee Corporativo',2100.00,40,NULL,3);
/*!40000 ALTER TABLE `colaboradores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departamentos`
--

DROP TABLE IF EXISTS `departamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departamentos` (
  `id_departamento` int NOT NULL AUTO_INCREMENT,
  `nome_departamento` varchar(100) NOT NULL,
  PRIMARY KEY (`id_departamento`),
  UNIQUE KEY `nome_departamento` (`nome_departamento`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departamentos`
--

LOCK TABLES `departamentos` WRITE;
/*!40000 ALTER TABLE `departamentos` DISABLE KEYS */;
INSERT INTO `departamentos` VALUES (2,'Comercial & Vendas'),(4,'Logística & Suprimentos'),(3,'Recursos Humanos'),(1,'TI & Inovação');
/*!40000 ALTER TABLE `departamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `filiais`
--

DROP TABLE IF EXISTS `filiais`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `filiais` (
  `id_filial` int NOT NULL AUTO_INCREMENT,
  `nome_filial` varchar(100) NOT NULL,
  `cidade` varchar(50) NOT NULL,
  `id_regiao` int NOT NULL,
  PRIMARY KEY (`id_filial`),
  UNIQUE KEY `nome_filial` (`nome_filial`),
  KEY `id_regiao` (`id_regiao`),
  CONSTRAINT `filiais_ibfk_1` FOREIGN KEY (`id_regiao`) REFERENCES `regioes` (`id_regiao`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filiais`
--

LOCK TABLES `filiais` WRITE;
/*!40000 ALTER TABLE `filiais` DISABLE KEYS */;
INSERT INTO `filiais` VALUES (10,'TechMart SP Paulista','São Paulo',1),(20,'TechMart RJ Copacabana','Rio de Janeiro',1),(30,'TechMart PR Curitiba','Curitiba',2),(40,'TechMart PE Recife','Recife',3);
/*!40000 ALTER TABLE `filiais` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `itens_pedido`
--

DROP TABLE IF EXISTS `itens_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itens_pedido` (
  `id_item_pedido` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco_unitario_praticado` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_item_pedido`),
  KEY `id_pedido` (`id_pedido`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `itens_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  CONSTRAINT `itens_pedido_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itens_pedido`
--

LOCK TABLES `itens_pedido` WRITE;
/*!40000 ALTER TABLE `itens_pedido` DISABLE KEYS */;
INSERT INTO `itens_pedido` VALUES (1,5001,1001,2,6000.00),(2,5001,1002,2,500.00),(3,5002,1003,1,200.00),(4,5002,1004,1,400.00),(5,5003,1005,2,1500.00),(6,5004,1006,2,800.00),(7,5005,1002,3,500.00),(8,5006,1003,2,400.00),(9,5006,1003,5,180.00);
/*!40000 ALTER TABLE `itens_pedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_itens_pedido_before_insert` BEFORE INSERT ON `itens_pedido` FOR EACH ROW BEGIN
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_itens_pedido_after_insert` AFTER INSERT ON `itens_pedido` FOR EACH ROW BEGIN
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_itens_pedido_after_delete` AFTER DELETE ON `itens_pedido` FOR EACH ROW BEGIN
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `log_auditoria_operacoes`
--

DROP TABLE IF EXISTS `log_auditoria_operacoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_auditoria_operacoes` (
  `id_log` int NOT NULL AUTO_INCREMENT,
  `data_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tipo_operacao` varchar(50) NOT NULL,
  `descricao` varchar(300) NOT NULL,
  `usuario_banco` varchar(100) NOT NULL,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_auditoria_operacoes`
--

LOCK TABLES `log_auditoria_operacoes` WRITE;
/*!40000 ALTER TABLE `log_auditoria_operacoes` DISABLE KEYS */;
INSERT INTO `log_auditoria_operacoes` VALUES (1,'2026-12-04 09:54:37','CAMPANHA_PROMOCIONAL','Desconto de 10.00% aplicado na categoria ID 2. Produtos afetados: 2','root@localhost'),(2,'2026-12-04 09:54:37','BAIXA_ESTOQUE_VENDA','Pedido #5006: Baixa de 5 un. do produto ID 1003 (Subtotal: R$ 900.00)','root@localhost'),(3,'2026-12-04 09:55:15','CAMPANHA_PROMOCIONAL','Desconto de 10.00% aplicado na categoria ID 2. Produtos afetados: 2','root@localhost');
/*!40000 ALTER TABLE `log_auditoria_operacoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `data_compra` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valor_total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `id_filial` int NOT NULL,
  `id_colaborador` int NOT NULL,
  `id_cliente` int DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_filial` (`id_filial`),
  KEY `id_colaborador` (`id_colaborador`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_filial`) REFERENCES `filiais` (`id_filial`),
  CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`id_colaborador`) REFERENCES `colaboradores` (`id_colaborador`),
  CONSTRAINT `pedidos_ibfk_3` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=5007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (5001,'2026-10-01 00:00:00',13000.00,10,4,101),(5002,'2026-10-03 00:00:00',600.00,10,4,102),(5003,'2026-10-05 00:00:00',3000.00,20,6,103),(5004,'2026-10-10 00:00:00',1600.00,30,7,104),(5005,'2026-10-12 00:00:00',1500.00,10,4,101),(5006,'2026-10-15 00:00:00',1300.00,20,6,NULL);
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos` (
  `id_produto` int NOT NULL AUTO_INCREMENT,
  `nome_produto` varchar(100) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `quantidade_estoque` int NOT NULL DEFAULT '0',
  `id_categoria` int NOT NULL,
  PRIMARY KEY (`id_produto`),
  UNIQUE KEY `nome_produto` (`nome_produto`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `produtos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=1007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos`
--

LOCK TABLES `produtos` WRITE;
/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
INSERT INTO `produtos` VALUES (1001,'Notebook Pro Workstation',6000.00,20,1),(1002,'SSD NVMe 1TB Ultra',500.00,40,1),(1003,'Mouse Vertical Ergonômico',162.00,55,2),(1004,'Teclado Mecânico RGB',324.00,35,2),(1005,'Switch Gigabit 24 Portas',1500.00,12,3),(1006,'Roteador Wi-Fi 6 Mesh',800.00,25,3);
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regioes`
--

DROP TABLE IF EXISTS `regioes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `regioes` (
  `id_regiao` int NOT NULL AUTO_INCREMENT,
  `nome_regiao` varchar(50) NOT NULL,
  PRIMARY KEY (`id_regiao`),
  UNIQUE KEY `nome_regiao` (`nome_regiao`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regioes`
--

LOCK TABLES `regioes` WRITE;
/*!40000 ALTER TABLE `regioes` DISABLE KEYS */;
INSERT INTO `regioes` VALUES (3,'Nordeste'),(1,'Sudeste'),(2,'Sul');
/*!40000 ALTER TABLE `regioes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_techmart'
--

--
-- Dumping routines for database 'db_techmart'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_classificar_fidelidade_cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_classificar_fidelidade_cliente`(p_id_cliente INT) RETURNS varchar(30) CHARSET utf8mb4
    READS SQL DATA
    DETERMINISTIC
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_aplicar_desconto_categoria` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_aplicar_desconto_categoria`(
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04  9:56:21
