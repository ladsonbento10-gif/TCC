-- ====================================================================
--  MERCADO KLP.NUNES (TCC)  -  BANCO DE DADOS COMPLETO EM UM SÓ ARQUIVO
-- ====================================================================
--  COMO IMPORTAR (XAMPP):
--    1) Ligue o Apache e o MySQL no painel do XAMPP.
--    2) Abra http://localhost/phpmyadmin  >  aba "Importar"
--    3) Escolha ESTE arquivo (banco_mercado_tcc.sql)  >  "Importar". Pronto.
--    (O arquivo cria o banco "mercado_tcc" sozinho. Não precisa criar nada antes.)
--
--  PODE IMPORTAR MAIS DE UMA VEZ: não apaga nem duplica nada que já exista.
--  Para recomeçar do zero: no phpMyAdmin, apague o banco "mercado_tcc" e importe de novo.
--
--  CONTAS DE TESTE (troque as senhas depois):
--    Administrador:  usuário  admin               senha  admin1234
--    Cliente:        e-mail   cliente@teste.com   senha  cliente123
--
--  O QUE VEM DENTRO:
--    - 21 tabelas (só as que o sistema usa), com chaves e relacionamentos
--    - 2 gatilhos: a venda baixa o estoque / a compra do fornecedor aumenta o estoque
--    - dados iniciais: 7 formas de pagamento, cargos, estados, configurações da loja,
--      16 categorias, 96 marcas e 160 produtos de mercado
-- ====================================================================

CREATE DATABASE IF NOT EXISTS `mercado_tcc` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `mercado_tcc`;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ====================================================================
-- 1) TABELAS
-- ====================================================================

-- ---------- Funcionários e acesso ----------
CREATE TABLE IF NOT EXISTS `departamento` (
  `id_departamento` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_departamento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `cargo` (
  `id_cargo` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `departamento_id` int NOT NULL,
  PRIMARY KEY (`id_cargo`),
  CONSTRAINT `fk_cargo_departamento` FOREIGN KEY (`departamento_id`) REFERENCES `departamento` (`id_departamento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `funcionario` (
  `id_funcionario` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `data_admissao` date NOT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `cargo_id` int NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_funcionario`),
  UNIQUE KEY `uk_funcionario_cpf` (`cpf`),
  UNIQUE KEY `uk_funcionario_email` (`email`),
  CONSTRAINT `fk_funcionario_cargo` FOREIGN KEY (`cargo_id`) REFERENCES `cargo` (`id_cargo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `usuario_admin` (
  `id_admin` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(100) NOT NULL,
  `cargo_id` int NOT NULL,
  PRIMARY KEY (`id_admin`),
  CONSTRAINT `fk_usuario_admin_cargo` FOREIGN KEY (`cargo_id`) REFERENCES `cargo` (`id_cargo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ---------- Localização ----------
CREATE TABLE IF NOT EXISTS `pais` (
  `id_paises` int NOT NULL AUTO_INCREMENT,
  `nome_paises` varchar(100) NOT NULL,
  `sigla` char(2) NOT NULL,
  PRIMARY KEY (`id_paises`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `estado` (
  `id_estado` int NOT NULL AUTO_INCREMENT,
  `nome_estados` varchar(100) NOT NULL,
  `uf` char(2) NOT NULL,
  `pais_id` int NOT NULL,
  PRIMARY KEY (`id_estado`),
  CONSTRAINT `fk_estado_pais` FOREIGN KEY (`pais_id`) REFERENCES `pais` (`id_paises`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `cidade` (
  `id_cidade` int NOT NULL AUTO_INCREMENT,
  `nome_cidades` varchar(100) NOT NULL,
  `ibge_code` int NOT NULL DEFAULT 0,
  `estado_id` int NOT NULL,
  PRIMARY KEY (`id_cidade`),
  CONSTRAINT `fk_cidade_estado` FOREIGN KEY (`estado_id`) REFERENCES `estado` (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `bairro` (
  `id_bairro` int NOT NULL AUTO_INCREMENT,
  `nome_bairro` varchar(100) NOT NULL,
  `cidade_id` int NOT NULL,
  PRIMARY KEY (`id_bairro`),
  CONSTRAINT `fk_bairro_cidade` FOREIGN KEY (`cidade_id`) REFERENCES `cidade` (`id_cidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ---------- Clientes ----------
CREATE TABLE IF NOT EXISTS `usuario_cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `data_nascimento` date NOT NULL,
  `senha` varchar(100) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `uk_cliente_cpf` (`cpf`),
  UNIQUE KEY `uk_cliente_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `endereco_cliente` (
  `id_endereco` int NOT NULL AUTO_INCREMENT,
  `cliente_id` int NOT NULL,
  `bairro_id` int NOT NULL,
  `rua` varchar(100) DEFAULT NULL,
  `numero` varchar(10) DEFAULT NULL,
  `complemento` varchar(100) DEFAULT NULL,
  `cep` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_endereco`),
  CONSTRAINT `fk_end_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `usuario_cliente` (`id_cliente`) ON DELETE CASCADE,
  CONSTRAINT `fk_end_bairro` FOREIGN KEY (`bairro_id`) REFERENCES `bairro` (`id_bairro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `telefone_cliente` (
  `id_telefone` int NOT NULL AUTO_INCREMENT,
  `cliente_id` int NOT NULL,
  `dd_fone` varchar(4) DEFAULT NULL,
  `numero_fone` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_telefone`),
  CONSTRAINT `fk_tel_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `usuario_cliente` (`id_cliente`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ---------- Produtos e estoque ----------
CREATE TABLE IF NOT EXISTS `categoria` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `marca` (
  `id_marca` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_marca`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `estoque` (
  `id_estoque` int NOT NULL AUTO_INCREMENT,
  `nome_produto` varchar(150) NOT NULL,
  `descricao` text DEFAULT NULL,
  `marca_id` int NOT NULL,
  `categoria_id` int NOT NULL,
  `quantidade` int NOT NULL DEFAULT 0,
  `preco` decimal(10,2) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `data_cadastro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ultima_atualizacao` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_estoque`),
  CONSTRAINT `fk_estoque_marca` FOREIGN KEY (`marca_id`) REFERENCES `marca` (`id_marca`),
  CONSTRAINT `fk_estoque_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categoria` (`id_categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `movimentacao_estoque` (
  `id_movimentacao` int NOT NULL AUTO_INCREMENT,
  `estoque_id` int NOT NULL,
  `quantidade` int NOT NULL,
  `tipo` enum('entrada','saida') NOT NULL,
  `observacao` text DEFAULT NULL,
  `data_movimentacao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_movimentacao`),
  CONSTRAINT `fk_mov_estoque` FOREIGN KEY (`estoque_id`) REFERENCES `estoque` (`id_estoque`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `fornecedor` (
  `id_fornecedor` int NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(150) NOT NULL,
  `nome_fantasia` varchar(150) DEFAULT NULL,
  `cnpj` varchar(18) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_fornecedor`),
  UNIQUE KEY `uk_fornecedor_cnpj` (`cnpj`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `compra_fornecedor` (
  `id_compra` int NOT NULL AUTO_INCREMENT,
  `fornecedor_id` int NOT NULL,
  `estoque_id` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco_custo_unitario` decimal(10,2) NOT NULL,
  `data_compra` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('Pendente','Recebido','Cancelado') NOT NULL DEFAULT 'Pendente',
  PRIMARY KEY (`id_compra`),
  CONSTRAINT `fk_cf_fornecedor` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedor` (`id_fornecedor`),
  CONSTRAINT `fk_cf_estoque` FOREIGN KEY (`estoque_id`) REFERENCES `estoque` (`id_estoque`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ---------- Vendas ----------
CREATE TABLE IF NOT EXISTS `forma_pagamento` (
  `id_forma_pagamento` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  PRIMARY KEY (`id_forma_pagamento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `venda` (
  `id_vendas` int NOT NULL AUTO_INCREMENT,
  `cliente_id` int NOT NULL,
  `data_venda` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `preco_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `forma_pagamento_id` int DEFAULT NULL,
  `status_venda` varchar(30) NOT NULL DEFAULT 'Aguardando pagamento',
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `desconto` decimal(10,2) NOT NULL DEFAULT 0.00,
  `frete` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cupom` varchar(30) DEFAULT NULL,
  `endereco_entrega` text DEFAULT NULL,
  `pagamento_detalhe` varchar(120) DEFAULT NULL,
  `parcelas` int NOT NULL DEFAULT 1,
  `troco_para` decimal(10,2) DEFAULT NULL,
  `email_status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_vendas`),
  CONSTRAINT `fk_venda_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `usuario_cliente` (`id_cliente`) ON DELETE CASCADE,
  CONSTRAINT `fk_venda_pagamento` FOREIGN KEY (`forma_pagamento_id`) REFERENCES `forma_pagamento` (`id_forma_pagamento`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `itens_venda` (
  `id_itens_venda` int NOT NULL AUTO_INCREMENT,
  `venda_id` int NOT NULL,
  `produto_id` int NOT NULL,
  `quantidade` int DEFAULT NULL,
  `preco_unitario` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_itens_venda`),
  CONSTRAINT `fk_itens_venda` FOREIGN KEY (`venda_id`) REFERENCES `venda` (`id_vendas`) ON DELETE CASCADE,
  CONSTRAINT `fk_itens_produto` FOREIGN KEY (`produto_id`) REFERENCES `estoque` (`id_estoque`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `envios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `venda_id` int NOT NULL,
  `status_envio` enum('A enviar','Preparando','Enviado','Em trânsito','Entregue','Problema no envio') NOT NULL DEFAULT 'A enviar',
  `codigo_rastreio` varchar(100) DEFAULT NULL,
  `previsao_entrega` date DEFAULT NULL,
  `data_envio` datetime DEFAULT NULL,
  `data_entrega` datetime DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_envios_venda` FOREIGN KEY (`venda_id`) REFERENCES `venda` (`id_vendas`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ---------- Configurações da loja (tela "Configurações" do administrador) ----------
CREATE TABLE IF NOT EXISTS `configuracao` (
  `chave` varchar(50) NOT NULL,
  `valor` text DEFAULT NULL,
  PRIMARY KEY (`chave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

SET FOREIGN_KEY_CHECKS = 1;

-- ====================================================================
-- 2) GATILHOS (automáticos)
-- ====================================================================
DROP TRIGGER IF EXISTS `trg_baixar_estoque`;
DROP TRIGGER IF EXISTS `trg_aumentar_estoque`;
DROP TRIGGER IF EXISTS `trg_atualizar_data_estoque`;

DELIMITER $$
CREATE TRIGGER `trg_baixar_estoque` AFTER INSERT ON `itens_venda` FOR EACH ROW
BEGIN
  UPDATE `estoque` SET `quantidade` = `quantidade` - NEW.`quantidade` WHERE `id_estoque` = NEW.`produto_id`;
END$$

CREATE TRIGGER `trg_aumentar_estoque` AFTER INSERT ON `compra_fornecedor` FOR EACH ROW
BEGIN
  UPDATE `estoque` SET `quantidade` = `quantidade` + NEW.`quantidade` WHERE `id_estoque` = NEW.`estoque_id`;
END$$
DELIMITER ;

-- ====================================================================
-- 3) DADOS INICIAIS
-- ====================================================================

INSERT IGNORE INTO `departamento` (`id_departamento`, `nome`) VALUES
(1,'Administrativo'),(2,'Estoque'),(3,'Caixa'),(4,'Compras'),(5,'Segurança'),(6,'Financeiro'),(7,'Recursos Humanos'),(8,'Vendas');

INSERT IGNORE INTO `cargo` (`id_cargo`, `nome`, `departamento_id`) VALUES
(1,'Administrador',1),(2,'Gerente',1),(3,'Funcionário',1),(4,'Supervisor de Loja',1),
(5,'Operador de Caixa',3),(6,'Fiscal de Caixa',3),(7,'Repositor',2),(8,'Estoquista',2),
(9,'Conferente',2),(10,'Atendente',8),(11,'Empacotador',8),(12,'Auxiliar de Limpeza',5),
(13,'Segurança',5),(14,'Comprador',4),(15,'Analista de Estoque',2),(16,'Assistente Administrativo',1);

-- 10 cargos novos (aparecem no Cadastro do Administrador)
INSERT IGNORE INTO `cargo` (`id_cargo`, `nome`, `departamento_id`) VALUES
(17,'Subgerente',1),(18,'Coordenador de Loja',1),(19,'Auxiliar Financeiro',6),(20,'Analista de RH',7),
(21,'Padeiro',2),(22,'Açougueiro',2),(23,'Fiscal de Prevenção de Perdas',5),(24,'Motorista de Entregas',8),
(25,'Entregador',8),(26,'Auxiliar de Atendimento ao Cliente',8);

INSERT IGNORE INTO `pais` (`id_paises`, `nome_paises`, `sigla`) VALUES (1,'Brasil','BR');

INSERT IGNORE INTO `estado` (`id_estado`, `nome_estados`, `uf`, `pais_id`) VALUES
(1,'Acre','AC',1),
(2,'Alagoas','AL',1),
(3,'Amapá','AP',1),
(4,'Amazonas','AM',1),
(5,'Bahia','BA',1),
(6,'Ceará','CE',1),
(7,'Distrito Federal','DF',1),
(8,'Espírito Santo','ES',1),
(9,'Goiás','GO',1),
(10,'Maranhão','MA',1),
(11,'Mato Grosso','MT',1),
(12,'Mato Grosso do Sul','MS',1),
(13,'Minas Gerais','MG',1),
(14,'Pará','PA',1),
(15,'Paraíba','PB',1),
(16,'Paraná','PR',1),
(17,'Pernambuco','PE',1),
(18,'Piauí','PI',1),
(19,'Rio de Janeiro','RJ',1),
(20,'Rio Grande do Norte','RN',1),
(21,'Rio Grande do Sul','RS',1),
(22,'Rondônia','RO',1),
(23,'Roraima','RR',1),
(24,'Santa Catarina','SC',1),
(25,'São Paulo','SP',1),
(26,'Sergipe','SE',1),
(27,'Tocantins','TO',1);

INSERT IGNORE INTO `forma_pagamento` (`id_forma_pagamento`, `nome`) VALUES
(1,'Cartão de Crédito'),(2,'Cartão de Débito'),(3,'PIX'),(4,'Boleto'),(5,'Dinheiro'),(6,'Vale-Alimentação'),(7,'Vale-Refeição');

INSERT IGNORE INTO `configuracao` (`chave`, `valor`) VALUES
('nome_loja','Mercado KLP.NUNES'),('email_loja',''),('telefone_loja',''),('estoque_baixo','10'),
('frete_valor','9.90'),('frete_gratis_acima','100'),('prazo_entrega_dias','2'),
('cupom_codigo','KLP10'),('cupom_percentual','10'),('parcelas_max','6'),
('pix_chave','+5548991365512'),('pix_nome','MERCADO KLP NUNES'),('pix_cidade','TUBARAO');

-- Contas de teste (senhas guardadas criptografadas)
INSERT IGNORE INTO `usuario_admin` (`id_admin`, `nome`, `email`, `senha`, `cargo_id`) VALUES
(1,'admin','admin@klpnunes.com.br','$2y$10$nDyIy.4ofNAqCJ/PkCo5vuuQlKzYIllCnH1BB2xROU1KI1uSEtsUq',1);

INSERT IGNORE INTO `usuario_cliente` (`id_cliente`, `nome`, `cpf`, `email`, `data_nascimento`, `senha`) VALUES
(1,'Cliente Teste','52998224725','cliente@teste.com','1990-01-15','$2y$10$aM1yNjZFJaA7df./fX270uABgHDVEu78EQTPtDhXIUfM5aFCclA9S');
INSERT IGNORE INTO `cidade` (`id_cidade`, `nome_cidades`, `ibge_code`, `estado_id`) VALUES (1,'Tubarão',4218707,24);
INSERT IGNORE INTO `bairro` (`id_bairro`, `nome_bairro`, `cidade_id`) VALUES (1,'Centro',1);
INSERT IGNORE INTO `endereco_cliente` (`id_endereco`, `cliente_id`, `bairro_id`, `rua`, `numero`, `complemento`, `cep`) VALUES
(1,1,1,'Rua Exemplo','100','Casa','88701000');
INSERT IGNORE INTO `telefone_cliente` (`id_telefone`, `cliente_id`, `dd_fone`, `numero_fone`) VALUES (1,1,'48','999999999');

INSERT IGNORE INTO `funcionario` (`id_funcionario`, `nome`, `cpf`, `email`, `telefone`, `data_nascimento`, `data_admissao`, `salario`, `cargo_id`, `ativo`) VALUES
(1,'João da Silva','123.456.789-00','joao@gmail.com','(48) 99999-9999','2000-05-10','2026-08-10',2500.00,5,1);

-- 9 funcionários que trabalham no sistema
INSERT IGNORE INTO `funcionario` (`nome`, `cpf`, `email`, `telefone`, `data_nascimento`, `data_admissao`, `salario`, `cargo_id`, `ativo`) VALUES
('Mariana Souza Pereira','678.739.413-61','mariana.pereira@klpnunes.com.br','(48) 99811-2201','1995-03-12','2026-02-02',2200.00,4,1),
('Carlos Eduardo Lima','821.784.024-53','carlos.lima@klpnunes.com.br','(48) 99812-3302','1992-07-25','2026-02-16',2100.00,5,1),
('Fernanda Oliveira Costa','857.397.001-40','fernanda.costa@klpnunes.com.br','(48) 99813-4403','1998-11-08','2026-03-02',1950.00,6,1),
('Rafael Martins Silva','743.529.990-16','rafael.silva@klpnunes.com.br','(48) 99814-5504','2001-01-30','2026-03-16',1850.00,7,1),
('Juliana Ribeiro Santos','950.152.610-04','juliana.santos@klpnunes.com.br','(48) 99815-6605','1996-09-19','2026-04-01',1900.00,8,1),
('Bruno Henrique Alves','746.101.461-77','bruno.alves@klpnunes.com.br','(48) 99816-7706','1999-05-04','2026-04-13',1900.00,9,1),
('Patrícia Nunes Rocha','949.348.642-70','patricia.rocha@klpnunes.com.br','(48) 99817-8807','1990-12-22','2026-05-04',1800.00,10,1),
('Lucas Gabriel Ferreira','926.631.711-07','lucas.ferreira@klpnunes.com.br','(48) 99818-9908','2003-06-17','2026-05-18',1700.00,11,1),
('Tatiane Moreira Dias','930.444.940-52','tatiane.dias@klpnunes.com.br','(48) 99819-1009','1994-08-29','2026-06-01',2000.00,14,1);

-- Categorias de mercado
INSERT IGNORE INTO `categoria` (`id_categoria`, `nome`) VALUES
(1,'Hortifruti'),
(2,'Açougue'),
(3,'Peixaria'),
(4,'Frios e Laticínios'),
(5,'Padaria e Confeitaria'),
(6,'Mercearia'),
(7,'Grãos e Cereais'),
(8,'Massas e Molhos'),
(9,'Óleos e Temperos'),
(10,'Biscoitos e Snacks'),
(11,'Doces e Sobremesas'),
(12,'Café da Manhã'),
(13,'Congelados'),
(14,'Bebidas'),
(15,'Limpeza'),
(16,'Higiene e Beleza');

-- Marcas
INSERT IGNORE INTO `marca` (`id_marca`, `nome`) VALUES
(1,'Adria'),
(2,'Always'),
(3,'Antarctica'),
(4,'Arisco'),
(5,'Aurora'),
(6,'Aviação'),
(7,'Açougue KLP'),
(8,'Baldoni'),
(9,'Barilla'),
(10,'Bauducco'),
(11,'Bonduelle'),
(12,'Camil'),
(13,'Castelo'),
(14,'Catupiry'),
(15,'Cepera'),
(16,'Cheetos'),
(17,'Cisne'),
(18,'Coca-Cola'),
(19,'Colgate'),
(20,'Comfort'),
(21,'Coqueiro'),
(22,'Crystal'),
(23,'Dona Benta'),
(24,'Dori'),
(25,'Dove'),
(26,'Dr. Oetker'),
(27,'Dr. Peanut'),
(28,'Elefante'),
(29,'Embalixo'),
(30,'Frutos do Brasil'),
(31,'Gallo'),
(32,'Gatorade'),
(33,'Gomes da Costa'),
(34,'Granja KLP'),
(35,'Heinz'),
(36,'Hellmann''s'),
(37,'Hikari'),
(38,'Hortifruti KLP'),
(39,'Italac'),
(40,'Itambé'),
(41,'Jasmine'),
(42,'Kellogg''s'),
(43,'Kibon'),
(44,'Kitano'),
(45,'Knorr'),
(46,'Lacta'),
(47,'Leão'),
(48,'Liza'),
(49,'Maizena'),
(50,'McCain'),
(51,'Moça'),
(52,'Natural One'),
(53,'Nescafé'),
(54,'Nescau'),
(55,'Nestlé'),
(56,'Neve'),
(57,'Ninho'),
(58,'Nissin'),
(59,'Nutry'),
(60,'Omo'),
(61,'Oral-B'),
(62,'Oreo'),
(63,'Padaria KLP'),
(64,'Peixaria KLP'),
(65,'Pilão'),
(66,'Pinho Sol'),
(67,'Piracanjuba'),
(68,'Pomarola'),
(69,'Q-Boa'),
(70,'Quaker'),
(71,'Qualy'),
(72,'Quero'),
(73,'Red Bull'),
(74,'Renata'),
(75,'Rexona'),
(76,'Royal'),
(77,'Ruffles'),
(78,'Sadia'),
(79,'Sakura'),
(80,'Salton'),
(81,'Santa Helena'),
(82,'Scotch-Brite'),
(83,'Seara'),
(84,'Seda'),
(85,'Skol'),
(86,'Snob'),
(87,'Sococo'),
(88,'Soya'),
(89,'Tio João'),
(90,'Tirolez'),
(91,'União'),
(92,'Veja'),
(93,'Vigor'),
(94,'Vitarella'),
(95,'Yoki'),
(96,'Ypê');

-- Produtos (50 unidades de cada, todos ativos na loja)
INSERT IGNORE INTO `estoque` (`id_estoque`, `nome_produto`, `descricao`, `marca_id`, `categoria_id`, `quantidade`, `preco`, `ativo`) VALUES
(1,'Banana prata (kg)','Banana prata fresca',38,1,50,5.99,1),
(2,'Maçã gala (kg)','Maçã gala selecionada',38,1,50,8.90,1),
(3,'Laranja pera (kg)','Laranja pera para suco',38,1,50,4.49,1),
(4,'Limão tahiti (kg)','Limão tahiti fresco',38,1,50,5.90,1),
(5,'Mamão papaya (un)','Mamão papaya maduro',38,1,50,6.50,1),
(6,'Melancia (kg)','Melancia doce',38,1,50,2.99,1),
(7,'Uva verde sem semente 500 g','Uva verde sem sementes',38,1,50,12.90,1),
(8,'Abacaxi pérola (un)','Abacaxi pérola doce',38,1,50,7.90,1),
(9,'Morango bandeja 300 g','Morango fresco',38,1,50,9.90,1),
(10,'Tomate (kg)','Tomate salada',38,1,50,6.49,1),
(11,'Cebola (kg)','Cebola amarela',38,1,50,4.99,1),
(12,'Batata inglesa (kg)','Batata inglesa lavada',38,1,50,5.49,1),
(13,'Cenoura (kg)','Cenoura fresca',38,1,50,4.29,1),
(14,'Alface crespa (un)','Alface crespa hidropônica',38,1,50,3.99,1),
(15,'Brócolis ninja (un)','Brócolis fresco',38,1,50,6.90,1),
(16,'Alho cabeça 100 g','Alho nacional',38,1,50,4.50,1),
(17,'Pepino (kg)','Pepino japonês',38,1,50,5.90,1),
(18,'Abobrinha italiana (kg)','Abobrinha fresca',38,1,50,5.50,1),
(19,'Acém bovino (kg)','Acém bovino resfriado',7,2,50,32.90,1),
(20,'Contrafilé (kg)','Contrafilé bovino',7,2,50,49.90,1),
(21,'Alcatra (kg)','Alcatra bovina',7,2,50,45.90,1),
(22,'Patinho moído (kg)','Carne moída de patinho',7,2,50,36.90,1),
(23,'Costela bovina (kg)','Costela bovina com osso',7,2,50,28.90,1),
(24,'Peito de frango (kg)','Peito de frango sem osso',7,2,50,18.90,1),
(25,'Coxa e sobrecoxa (kg)','Coxa e sobrecoxa de frango',7,2,50,12.90,1),
(26,'Linguiça toscana (kg)','Linguiça toscana suína',7,2,50,21.90,1),
(27,'Bisteca suína (kg)','Bisteca suína fresca',7,2,50,19.90,1),
(28,'Carne seca 500 g','Carne seca dessalgada',7,2,50,29.90,1),
(29,'Filé de tilápia (kg)','Filé de tilápia congelado',64,3,50,39.90,1),
(30,'Salmão filé (kg)','Filé de salmão fresco',64,3,50,89.90,1),
(31,'Camarão cinza 500 g','Camarão cinza limpo',64,3,50,44.90,1),
(32,'Sardinha fresca (kg)','Sardinha inteira',64,3,50,22.90,1),
(33,'Filé de merluza (kg)','Filé de merluza',64,3,50,34.90,1),
(34,'Posta de atum (kg)','Posta de atum',64,3,50,59.90,1),
(35,'Leite integral 1 L','Leite UHT integral',39,4,50,5.49,1),
(36,'Leite desnatado 1 L','Leite UHT desnatado',67,4,50,5.99,1),
(37,'Queijo mussarela fatiado 150 g','Queijo mussarela fatiado',90,4,50,9.90,1),
(38,'Presunto fatiado 200 g','Presunto cozido fatiado',78,4,50,11.90,1),
(39,'Iogurte natural 170 g','Iogurte natural integral',55,4,50,3.50,1),
(40,'Manteiga com sal 200 g','Manteiga com sal',6,4,50,15.90,1),
(41,'Requeijão cremoso 200 g','Requeijão cremoso',14,4,50,10.90,1),
(42,'Creme de leite 200 g','Creme de leite UHT',55,4,50,3.99,1),
(43,'Queijo parmesão ralado 50 g','Queijo parmesão ralado',93,4,50,5.90,1),
(44,'Margarina cremosa 500 g','Margarina com sal',71,4,50,8.90,1),
(45,'Ovos brancos (dúzia)','Ovos brancos tipo grande',34,4,50,11.90,1),
(46,'Queijo minas frescal 500 g','Queijo minas frescal',90,4,50,18.90,1),
(47,'Pão francês (kg)','Pão francês fresquinho',63,5,50,16.90,1),
(48,'Pão de forma tradicional 500 g','Pão de forma fatiado',63,5,50,8.90,1),
(49,'Pão de queijo 400 g','Pão de queijo assado',63,5,50,14.90,1),
(50,'Bolo de milho (un)','Bolo de milho caseiro',63,5,50,12.90,1),
(51,'Rosca doce (un)','Rosca doce com cobertura',63,5,50,9.90,1),
(52,'Pão integral 400 g','Pão integral fatiado',63,5,50,9.50,1),
(53,'Croissant (un)','Croissant de manteiga',63,5,50,5.50,1),
(54,'Sonho de creme (un)','Sonho recheado',63,5,50,4.50,1),
(55,'Torrada tradicional 140 g','Torrada crocante',63,5,50,5.90,1),
(56,'Açúcar refinado 1 kg','Açúcar refinado',91,6,50,4.99,1),
(57,'Sal refinado 1 kg','Sal refinado iodado',17,6,50,2.99,1),
(58,'Farinha de trigo 1 kg','Farinha de trigo tipo 1',23,6,50,5.49,1),
(59,'Farinha de mandioca 500 g','Farinha de mandioca torrada',95,6,50,6.90,1),
(60,'Fubá 500 g','Fubá mimoso',95,6,50,3.50,1),
(61,'Amido de milho 200 g','Amido de milho',49,6,50,4.90,1),
(62,'Fermento em pó 100 g','Fermento químico em pó',76,6,50,5.50,1),
(63,'Leite condensado 395 g','Leite condensado',51,6,50,6.90,1),
(64,'Extrato de tomate 340 g','Extrato de tomate',28,6,50,4.50,1),
(65,'Maionese 500 g','Maionese tradicional',36,6,50,9.90,1),
(66,'Ketchup 380 g','Ketchup tradicional',35,6,50,8.90,1),
(67,'Milho verde em conserva 170 g','Milho verde em lata',72,6,50,3.99,1),
(68,'Ervilha em conserva 170 g','Ervilha em lata',72,6,50,3.99,1),
(69,'Atum ralado 170 g','Atum ralado em óleo',33,6,50,8.90,1),
(70,'Sardinha em óleo 125 g','Sardinha em lata',21,6,50,6.50,1),
(71,'Vinagre de álcool 750 ml','Vinagre de álcool',13,6,50,3.90,1),
(72,'Arroz tipo 1 – 5 kg','Arroz branco tipo 1',89,7,50,27.90,1),
(73,'Arroz integral 1 kg','Arroz integral',12,7,50,7.90,1),
(74,'Feijão carioca 1 kg','Feijão carioca tipo 1',12,7,50,8.90,1),
(75,'Feijão preto 1 kg','Feijão preto tipo 1',12,7,50,9.50,1),
(76,'Lentilha 500 g','Lentilha selecionada',12,7,50,8.90,1),
(77,'Grão-de-bico 500 g','Grão-de-bico',12,7,50,8.50,1),
(78,'Aveia em flocos 200 g','Aveia em flocos finos',70,7,50,4.90,1),
(79,'Granola tradicional 250 g','Granola tradicional',41,7,50,12.90,1),
(80,'Milho de pipoca 500 g','Milho para pipoca',95,7,50,6.50,1),
(81,'Quinoa em grãos 250 g','Quinoa real',41,7,50,14.90,1),
(82,'Macarrão espaguete 500 g','Espaguete de sêmola',74,8,50,4.99,1),
(83,'Macarrão penne 500 g','Penne rigate',9,8,50,9.90,1),
(84,'Macarrão parafuso 500 g','Parafuso com ovos',1,8,50,4.90,1),
(85,'Massa para lasanha 500 g','Massa de lasanha',9,8,50,8.90,1),
(86,'Macarrão instantâneo galinha 80 g','Macarrão instantâneo',58,8,50,2.20,1),
(87,'Molho de tomate tradicional 340 g','Molho de tomate',68,8,50,3.50,1),
(88,'Molho sugo 320 g','Molho sugo',35,8,50,4.50,1),
(89,'Molho pesto 190 g','Molho pesto',9,8,50,16.90,1),
(90,'Óleo de soja 900 ml','Óleo de soja refinado',88,9,50,7.49,1),
(91,'Azeite extra virgem 500 ml','Azeite de oliva extra virgem',31,9,50,39.90,1),
(92,'Óleo de girassol 900 ml','Óleo de girassol',48,9,50,9.90,1),
(93,'Tempero completo 300 g','Tempero completo com pimenta',4,9,50,6.90,1),
(94,'Orégano desidratado 10 g','Orégano',44,9,50,3.90,1),
(95,'Pimenta-do-reino moída 50 g','Pimenta-do-reino',44,9,50,5.90,1),
(96,'Colorau 100 g','Colorau em pó',44,9,50,3.50,1),
(97,'Caldo de galinha 57 g','Caldo de galinha em tablete',45,9,50,2.50,1),
(98,'Molho shoyu 150 ml','Molho shoyu',79,9,50,4.90,1),
(99,'Páprica doce 50 g','Páprica doce',44,9,50,4.90,1),
(100,'Biscoito recheado chocolate 140 g','Biscoito recheado',62,10,50,3.99,1),
(101,'Biscoito cream cracker 400 g','Biscoito cream cracker',94,10,50,4.99,1),
(102,'Biscoito maisena 330 g','Biscoito de maisena',94,10,50,4.50,1),
(103,'Batata chips original 96 g','Batata frita ondulada',77,10,50,9.90,1),
(104,'Salgadinho de milho 140 g','Salgadinho de milho sabor queijo',16,10,50,8.90,1),
(105,'Amendoim torrado 200 g','Amendoim torrado salgado',24,10,50,6.90,1),
(106,'Pipoca de micro-ondas 100 g','Pipoca manteiga',95,10,50,4.50,1),
(107,'Barra de cereal 22 g','Barra de cereal frutas',59,10,50,2.50,1),
(108,'Wafer chocolate 110 g','Wafer recheado',10,10,50,3.99,1),
(109,'Chocolate ao leite 90 g','Barra de chocolate ao leite',46,11,50,6.90,1),
(110,'Bombom Sonho de Valsa 251 g','Caixa de bombons',46,11,50,15.90,1),
(111,'Gelatina morango 20 g','Gelatina em pó',26,11,50,2.90,1),
(112,'Pudim de leite em pó 50 g','Mistura para pudim',76,11,50,3.50,1),
(113,'Doce de leite 395 g','Doce de leite cremoso',40,11,50,8.90,1),
(114,'Goiabada 300 g','Goiabada em tablete',15,11,50,7.50,1),
(115,'Paçoca 20 g','Paçoca rolha',81,11,50,0.99,1),
(116,'Achocolatado em pó 400 g','Achocolatado em pó',54,11,50,9.90,1),
(117,'Café torrado e moído 500 g','Café tradicional',65,12,50,22.90,1),
(118,'Café solúvel 100 g','Café solúvel granulado',53,12,50,18.90,1),
(119,'Chá mate 40 g','Chá mate natural',47,12,50,5.50,1),
(120,'Cereal matinal 240 g','Cereal matinal de milho',42,12,50,12.90,1),
(121,'Geleia de morango 320 g','Geleia de morango',37,12,50,9.90,1),
(122,'Mel puro 280 g','Mel puro',8,12,50,15.90,1),
(123,'Pasta de amendoim 500 g','Pasta de amendoim integral',27,12,50,19.90,1),
(124,'Leite em pó integral 400 g','Leite em pó integral',57,12,50,22.90,1),
(125,'Pizza mussarela 460 g','Pizza congelada',78,13,50,15.90,1),
(126,'Lasanha bolonhesa 600 g','Lasanha congelada',78,13,50,17.90,1),
(127,'Hambúrguer bovino 672 g','Hambúrguer bovino 12 un',83,13,50,21.90,1),
(128,'Nuggets de frango 300 g','Nuggets empanados',78,13,50,12.90,1),
(129,'Batata palito congelada 1 kg','Batata pré-frita',50,13,50,14.90,1),
(130,'Sorvete creme 1,5 L','Sorvete sabor creme',43,13,50,24.90,1),
(131,'Polpa de açaí 400 g','Polpa de açaí',30,13,50,11.90,1),
(132,'Brócolis congelado 300 g','Brócolis congelado',11,13,50,8.90,1),
(133,'Refrigerante cola 2 L','Refrigerante sabor cola',18,14,50,10.90,1),
(134,'Refrigerante guaraná 2 L','Refrigerante guaraná',3,14,50,8.50,1),
(135,'Água mineral sem gás 1,5 L','Água mineral',22,14,50,2.90,1),
(136,'Suco de laranja integral 1 L','Suco integral',52,14,50,12.90,1),
(137,'Suco de uva integral 1 L','Suco de uva integral',5,14,50,10.90,1),
(138,'Energético 269 ml','Bebida energética',73,14,50,9.90,1),
(139,'Água de coco 1 L','Água de coco',87,14,50,9.90,1),
(140,'Isotônico laranja 500 ml','Bebida isotônica',32,14,50,5.90,1),
(141,'Cerveja pilsen lata 350 ml','Cerveja pilsen (venda para maiores de 18 anos)',85,14,50,3.99,1),
(142,'Vinho tinto suave 750 ml','Vinho tinto suave (venda para maiores de 18 anos)',80,14,50,29.90,1),
(143,'Água mineral com gás 500 ml','Água mineral com gás',22,14,50,2.50,1),
(144,'Detergente líquido 500 ml','Detergente neutro',96,15,50,2.79,1),
(145,'Sabão em pó 1,6 kg','Sabão em pó lavagem perfeita',60,15,50,21.90,1),
(146,'Amaciante 2 L','Amaciante concentrado',20,15,50,14.90,1),
(147,'Água sanitária 2 L','Água sanitária',69,15,50,6.90,1),
(148,'Desinfetante pinho 1 L','Desinfetante',66,15,50,8.90,1),
(149,'Esponja multiuso (3 un)','Esponja dupla face',82,15,50,5.90,1),
(150,'Papel toalha (2 rolos)','Papel toalha',86,15,50,6.50,1),
(151,'Saco de lixo 30 L (20 un)','Saco de lixo reforçado',29,15,50,8.90,1),
(152,'Limpa vidros 500 ml','Limpa vidros',92,15,50,9.90,1),
(153,'Papel higiênico (12 rolos)','Papel higiênico folha dupla',56,16,50,19.90,1),
(154,'Sabonete 85 g','Sabonete hidratante',25,16,50,3.50,1),
(155,'Creme dental 90 g','Creme dental proteção total',19,16,50,4.90,1),
(156,'Shampoo 350 ml','Shampoo hidratação',84,16,50,12.90,1),
(157,'Condicionador 350 ml','Condicionador hidratação',84,16,50,12.90,1),
(158,'Desodorante aerossol 150 ml','Desodorante antitranspirante',75,16,50,14.90,1),
(159,'Escova dental macia','Escova dental',61,16,50,6.90,1),
(160,'Absorvente com abas (8 un)','Absorvente',2,16,50,6.90,1);
