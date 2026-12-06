-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 06/12/2026 às 21:48
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `mercado_tcc`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `avaliacao_produto`
--

CREATE TABLE `avaliacao_produto` (
  `id_avaliacao` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `nota` int(1) NOT NULL,
  `comentario` text DEFAULT NULL,
  `data_avaliacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `bairro`
--

CREATE TABLE `bairro` (
  `id_bairro` int(11) NOT NULL,
  `nome_bairro` varchar(100) NOT NULL,
  `cidade_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `bairro`
--

INSERT INTO `bairro` (`id_bairro`, `nome_bairro`, `cidade_id`) VALUES
(1, 'Centro', 1),
(2, 'Vila Nova', 1),
(3, 'Praia do Rosa', 1),
(4, 'Centro', 2),
(5, 'Trindade', 2),
(6, 'Moema', 3),
(7, 'Pinheiros', 3),
(8, 'Copacabana', 5),
(9, 'Ipanema', 5),
(10, 'Downtown', 7),
(11, 'Hollywood', 7),
(12, 'Midtown', 8),
(13, 'North York', 9),
(14, 'Schwabing', 10),
(15, 'Centro Histórico', 4),
(16, 'Revoredo', 11),
(17, 'çmdsl', 12),
(20, 'b', 11),
(21, 'Santa Luzia', 11),
(22, 'Monte Castelo', 15),
(23, 'Beija-flor', 16),
(24, 'Passagem', 11),
(25, 'Centro', 11),
(26, 'caçador', 17);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cargo`
--

CREATE TABLE `cargo` (
  `id_cargo` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `departamento_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cargo`
--

INSERT INTO `cargo` (`id_cargo`, `nome`, `departamento_id`) VALUES
(1, 'Administrador', 1),
(2, 'Gerente', 1),
(3, 'Gerente Geral', 1),
(4, 'Supervisor de Loja', 1),
(5, 'Operador de Caixa', 3),
(6, 'Fiscal de Caixa', 3),
(7, 'Repositor', 2),
(8, 'Estoquista', 2),
(9, 'Conferente', 2),
(10, 'Atendente', 8),
(11, 'Empacotador', 8),
(12, 'Auxiliar de Limpeza', 5),
(13, 'Segurança', 5),
(14, 'Comprador', 4),
(15, 'Analista de Estoque', 2),
(16, 'Assistente Administrativo', 1),
(17, 'Subgerente', 1),
(18, 'Coordenador de Loja', 1),
(19, 'Auxiliar Financeiro', 6),
(20, 'Analista de RH', 7),
(21, 'Padeiro', 2),
(22, 'Açougueiro', 2),
(23, 'Fiscal de Prevenção de Perdas', 5),
(24, 'Motorista de Entregas', 8),
(25, 'Entregador', 8),
(26, 'Auxiliar de Atendimento ao Cliente', 8);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cargo_permissao`
--

CREATE TABLE `cargo_permissao` (
  `cargo_id` int(11) NOT NULL,
  `permissao_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cargo_permissao`
--

INSERT INTO `cargo_permissao` (`cargo_id`, `permissao_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(1, 18),
(1, 19),
(1, 20),
(1, 21),
(1, 22),
(1, 23),
(1, 24),
(1, 25),
(1, 26),
(1, 27),
(1, 28),
(1, 29),
(1, 30),
(1, 31),
(1, 32),
(1, 33),
(1, 34),
(1, 35),
(1, 36),
(1, 37),
(1, 38),
(1, 39),
(1, 40),
(1, 41),
(1, 42),
(1, 43),
(1, 44),
(1, 45),
(1, 46),
(1, 47),
(1, 48),
(1, 49),
(1, 50),
(1, 51),
(1, 52),
(1, 53),
(1, 54),
(1, 55),
(1, 56),
(1, 57),
(1, 58),
(1, 59),
(1, 60),
(1, 61),
(1, 62),
(1, 63),
(1, 64),
(1, 65),
(1, 66),
(1, 67),
(1, 68),
(1, 69),
(1, 70);

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nome`) VALUES
(1, 'bebidas'),
(2, 'Hortifruti'),
(3, 'Açougue'),
(4, 'Peixaria'),
(5, 'Frios e Laticínios'),
(6, 'Padaria e Confeitaria'),
(7, 'Mercearia'),
(8, 'Grãos e Cereais'),
(9, 'Massas e Molhos'),
(10, 'Óleos e Temperos'),
(11, 'Biscoitos e Snacks'),
(12, 'Doces e Sobremesas'),
(13, 'Café da Manhã'),
(14, 'Congelados'),
(15, 'Limpeza'),
(16, 'Higiene e Beleza'),
(17, 'k'),
(18, 'Doces'),
(19, 'j'),
(20, 'Cedup');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cidade`
--

CREATE TABLE `cidade` (
  `id_cidade` int(11) NOT NULL,
  `nome_cidades` varchar(100) NOT NULL,
  `ibge_code` int(11) NOT NULL,
  `estado_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cidade`
--

INSERT INTO `cidade` (`id_cidade`, `nome_cidades`, `ibge_code`, `estado_id`) VALUES
(1, 'Imbituba', 4207300, 1),
(2, 'Florianópolis', 4205407, 1),
(3, 'São Paulo', 3550308, 2),
(4, 'Campinas', 3509502, 2),
(5, 'Rio de Janeiro', 3304557, 3),
(6, 'Niterói', 3303302, 3),
(7, 'Los Angeles', 1234561, 5),
(8, 'Houston', 1234562, 6),
(9, 'Toronto', 1234563, 7),
(10, 'Munique', 1234564, 8),
(11, 'Tubarão', 0, 17),
(12, 'mlmlç', 0, 18),
(15, 'Imbituba', 0, 17),
(16, 'Jaguaruna', 0, 17),
(17, 'capivari', 0, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `comentario`
--

CREATE TABLE `comentario` (
  `id_comentario` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `estoque_id` int(11) NOT NULL,
  `texto` text NOT NULL,
  `data_comentario` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `compra_fornecedor`
--

CREATE TABLE `compra_fornecedor` (
  `id_compra` int(11) NOT NULL,
  `fornecedor_id` int(11) NOT NULL,
  `estoque_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_custo_unitario` decimal(10,2) NOT NULL,
  `data_compra` datetime DEFAULT current_timestamp(),
  `status` enum('Pendente','Recebido','Cancelado') DEFAULT 'Pendente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Acionadores `compra_fornecedor`
--
DELIMITER $$
CREATE TRIGGER `trg_aumentar_estoque` AFTER INSERT ON `compra_fornecedor` FOR EACH ROW BEGIN
  UPDATE `estoque` SET `quantidade` = `quantidade` + NEW.`quantidade` WHERE `id_estoque` = NEW.`estoque_id`;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracao`
--

CREATE TABLE `configuracao` (
  `chave` varchar(50) NOT NULL,
  `valor` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `configuracao`
--

INSERT INTO `configuracao` (`chave`, `valor`) VALUES
('cupom_codigo', 'KLP10'),
('cupom_percentual', '0'),
('email_loja', 'mercadoKLP.Nunes@gmail.com'),
('estoque_baixo', '10'),
('frete_gratis_acima', '100'),
('frete_valor', '9.9'),
('nome_loja', 'Mercado KLP.NUNES'),
('parcelas_max', '6'),
('pix_chave', '+5548991365512'),
('pix_cidade', 'SC - TUBARAO'),
('pix_nome', 'Ladson Bento'),
('prazo_entrega_dias', '2'),
('telefone_loja', '48991365512');

-- --------------------------------------------------------

--
-- Estrutura para tabela `continentes`
--

CREATE TABLE `continentes` (
  `id_continente` int(11) NOT NULL,
  `nome_continente` varchar(200) NOT NULL,
  `codigo_iso` char(2) DEFAULT NULL,
  `area_km2` decimal(15,2) NOT NULL,
  `populacao_estimada` bigint(20) NOT NULL,
  `slug` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `continentes`
--

INSERT INTO `continentes` (`id_continente`, `nome_continente`, `codigo_iso`, `area_km2`, `populacao_estimada`, `slug`) VALUES
(1, 'América do Sul', 'SA', 17840000.00, 430000000, 'america-sul'),
(2, 'América do Norte', 'NA', 24709000.00, 592000000, 'america-norte'),
(3, 'Europa', 'EU', 10180000.00, 450000000, 'europa'),
(4, 'Ásia', 'AS', 44579000.00, 4600000000, 'asia'),
(5, 'África', 'AF', 30370000.00, 1300000000, 'africa'),
(6, 'Oceania', 'OC', 8526000.00, 43000000, 'oceania'),
(7, 'Antártida', 'AN', 14000000.00, 0, 'antartida'),
(8, 'América Central', 'AC', 523000.00, 50000000, 'america-central'),
(9, 'Oriente Médio', 'OM', 7200000.00, 250000000, 'oriente-medio'),
(10, 'Sudeste Asiático', 'SE', 4500000.00, 670000000, 'sudeste-asiatico');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupom_desconto`
--

CREATE TABLE `cupom_desconto` (
  `id_cupom` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `promocao_id` int(11) DEFAULT NULL,
  `valor_minimo` decimal(10,2) DEFAULT 0.00,
  `limite_uso` int(11) DEFAULT NULL,
  `quantidade_usada` int(11) DEFAULT 0,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime NOT NULL,
  `status` enum('Ativo','Inativo','Expirado') DEFAULT 'Ativo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `departamento`
--

CREATE TABLE `departamento` (
  `id_departamento` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `departamento`
--

INSERT INTO `departamento` (`id_departamento`, `nome`) VALUES
(1, 'Administrativo'),
(2, 'Estoque'),
(3, 'Caixa'),
(4, 'Compras'),
(5, 'Segurança'),
(6, 'Financeiro'),
(7, 'Recursos Humanos'),
(8, 'Vendas'),
(26, 'Segurança'),
(27, 'Financeiro'),
(28, 'Recursos Humanos'),
(29, 'Vendas'),
(30, 'Estoque'),
(31, 'Caixa'),
(32, 'Compras'),
(33, 'Segurança'),
(34, 'Financeiro'),
(35, 'Recursos Humanos'),
(36, 'Vendas'),
(37, 'Estoque'),
(38, 'Caixa'),
(39, 'Compras'),
(40, 'Segurança'),
(41, 'Financeiro'),
(42, 'Recursos Humanos'),
(43, 'Vendas');

-- --------------------------------------------------------

--
-- Estrutura para tabela `endereco_cliente`
--

CREATE TABLE `endereco_cliente` (
  `id_endereco` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `bairro_id` int(11) NOT NULL,
  `rua` varchar(100) DEFAULT NULL,
  `numero` varchar(10) DEFAULT NULL,
  `complemento` varchar(100) DEFAULT NULL,
  `cep` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `endereco_cliente`
--

INSERT INTO `endereco_cliente` (`id_endereco`, `cliente_id`, `bairro_id`, `rua`, `numero`, `complemento`, `cep`) VALUES
(1, 1, 1, 'Rua Exemplo', '100', 'Casa', '88701000'),
(13, 13, 21, 'Rua Antonio Gomes De Carvalho', '516', 'casa', '88706555'),
(17, 17, 16, 'Travessa Severiano Corrêa', '26', 'Casa', '88704-720'),
(18, 18, 21, 'Rua Antônio Gomes de Carvalho', '100', 'casa', '88706-555'),
(19, 19, 24, 'Rua Manoel Saturnino de Godoy', '118', 'casa azul', '88705-570'),
(20, 20, 16, 'Travessa Severiano Corrêa', '67', 'Fundos do posto dinyes', '88704-720'),
(21, 21, 25, 'Rua Maranhão', '85', 'Casa', '88701-740'),
(22, 22, 24, 'Rua Manoel Saturnino de Godoy', '0', 'casa', '88705-570'),
(23, 23, 16, 'Travessa Severiano Corrêa', '100', 'casa', '88704-720'),
(24, 24, 26, 'capivari', '67', 'casa', '12345-678');

-- --------------------------------------------------------

--
-- Estrutura para tabela `envios`
--

CREATE TABLE `envios` (
  `id` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `status_envio` enum('A enviar','Preparando','Enviado','Em trânsito','Entregue','Problema no envio') DEFAULT 'A enviar',
  `codigo_rastreio` varchar(100) DEFAULT NULL,
  `data_envio` datetime DEFAULT NULL,
  `data_entrega` datetime DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `previsao_entrega` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `envios`
--

INSERT INTO `envios` (`id`, `venda_id`, `status_envio`, `codigo_rastreio`, `data_envio`, `data_entrega`, `observacoes`, `previsao_entrega`) VALUES
(1, 1, 'Entregue', 'KLP00000184A595BR', '2026-11-21 09:58:32', '2026-11-21 09:58:32', 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-11-23'),
(2, 2, 'A enviar', 'KLP000002C3F669BR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-11-25'),
(3, 3, 'A enviar', 'KLP0000036EB216BR', NULL, NULL, 'Rua Antônio Gomes de Carvalho, 100 - casa - Santa Luzia - Tubarão/SC - CEP 88706-555', '2026-11-25'),
(4, 4, 'A enviar', 'KLP0000048F4F82BR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-11-27'),
(5, 5, 'A enviar', 'KLP00000514B7AABR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-11-27'),
(6, 6, 'A enviar', 'KLP000006290F17BR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-11-28'),
(7, 7, 'A enviar', 'KLP00000704FA92BR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-11-28'),
(8, 8, 'A enviar', 'KLP000008D45B4EBR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-12-01'),
(9, 9, 'A enviar', 'KLP0000099A1850BR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-12-01'),
(10, 10, 'A enviar', 'KLP0000107F6815BR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-12-04'),
(11, 11, 'A enviar', 'KLP000011B7A53ABR', NULL, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-12-04'),
(12, 12, 'A enviar', 'KLP000012E230E2BR', NULL, NULL, 'Travessa Severiano Corrêa, 67 - Fundos do posto dinyes - Revoredo - Tubarão/SC - CEP 88704-720', '2026-12-04'),
(13, 13, 'A enviar', 'KLP000013FF8321BR', NULL, NULL, 'Travessa Severiano Corrêa, 100 - casa - Revoredo - Tubarão/SC - CEP 88704-720', '2026-12-04'),
(14, 14, 'A enviar', 'KLP000014752D6EBR', NULL, NULL, 'Rua Manoel Saturnino de Godoy, 118 - casa azul - Passagem - Tubarão/SC - CEP 88705-570', '2026-12-04'),
(15, 15, 'A enviar', 'KLP0000158B04C8BR', NULL, NULL, 'Rua Manoel Saturnino de Godoy, 118 - casa azul - Passagem - Tubarão/SC - CEP 88705-570', '2026-12-04'),
(16, 16, 'A enviar', 'KLP0000162F75A1BR', NULL, NULL, 'capivari, 67 - casa - caçador - capivari/SC - CEP 12345-678', '2026-12-04');

-- --------------------------------------------------------

--
-- Estrutura para tabela `estado`
--

CREATE TABLE `estado` (
  `id_estado` int(11) NOT NULL,
  `nome_estados` varchar(100) NOT NULL,
  `uf` char(2) NOT NULL,
  `pais_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `estado`
--

INSERT INTO `estado` (`id_estado`, `nome_estados`, `uf`, `pais_id`) VALUES
(1, 'Santa Catarina', 'SC', 1),
(2, 'São Paulo', 'SP', 1),
(3, 'Rio de Janeiro', 'RJ', 1),
(4, 'Buenos Aires', 'BA', 2),
(5, 'Califórnia', 'CA', 3),
(6, 'Texas', 'TX', 3),
(7, 'Ontário', 'ON', 4),
(8, 'Baviera', 'BY', 5),
(9, 'Île-de-France', 'ID', 6),
(10, 'Tóquio', 'TK', 8),
(11, 'Mato Grosso', 'MT', 1),
(12, 'Mato Grosso do Sul', 'MS', 1),
(13, 'Minas Gerais', 'MG', 1),
(14, 'Pará', 'PA', 1),
(15, 'Paraíba', 'PB', 1),
(16, 'Paraná', 'PR', 1),
(17, 'SC', '', 1),
(18, 'mlkds', 'XX', 1),
(19, 'Rio de Janeiro', 'RJ', 1),
(20, 'Rio Grande do Norte', 'RN', 1),
(21, 'Rio Grande do Sul', 'RS', 1),
(22, 'Rondônia', 'RO', 1),
(23, 'Roraima', 'RR', 1),
(24, 'Santa Catarina', 'SC', 1),
(25, 'São Paulo', 'SP', 1),
(26, 'Sergipe', 'SE', 1),
(27, 'Tocantins', 'TO', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque`
--

CREATE TABLE `estoque` (
  `id_estoque` int(11) NOT NULL,
  `nome_produto` varchar(150) NOT NULL,
  `descricao` text DEFAULT NULL,
  `marca_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL DEFAULT 0,
  `preco` decimal(10,2) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `data_cadastro` timestamp NOT NULL DEFAULT current_timestamp(),
  `ultima_atualizacao` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `estoque`
--

INSERT INTO `estoque` (`id_estoque`, `nome_produto`, `descricao`, `marca_id`, `quantidade`, `preco`, `categoria_id`, `ativo`, `data_cadastro`, `ultima_atualizacao`) VALUES
(1, 'colacola 2l', 'garrafa pet repete', 1, 10000, 19.90, 1, 1, '2026-07-22 10:54:03', '2026-11-26 22:21:25'),
(2, 'Pespi 2L', 'refri muito bom', 2, 5, 7.90, 1, 1, '2026-08-15 21:21:45', '2026-12-02 16:44:06'),
(3, 'Òleo de soja', 'lata', 1, 25, 7.49, 1, 1, '2026-10-26 13:39:28', '2026-10-26 13:39:28'),
(4, 'Banana prata (kg)', 'Banana prata fresca', 40, 50, 5.99, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(5, 'Maçã gala (kg)', 'Maçã gala selecionada', 40, 50, 8.90, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(6, 'Laranja pera (kg)', 'Laranja pera para suco', 40, 50, 4.49, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(7, 'Limão tahiti (kg)', 'Limão tahiti fresco', 40, 50, 5.90, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(8, 'Mamão papaya (un)', 'Mamão papaya maduro', 40, 50, 6.50, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(9, 'Melancia (kg)', 'Melancia doce', 40, 50, 2.99, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(10, 'Uva verde sem semente 500 g', 'Uva verde sem sementes', 40, 50, 12.90, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(11, 'Abacaxi pérola (un)', 'Abacaxi pérola doce', 40, 50, 7.90, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(12, 'Morango bandeja 300 g', 'Morango fresco', 40, 50, 9.90, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(13, 'Tomate (kg)', 'Tomate salada', 40, 50, 6.49, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(14, 'Cebola (kg)', 'Cebola amarela', 40, 50, 4.99, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(15, 'Batata inglesa (kg)', 'Batata inglesa lavada', 40, 50, 5.49, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(16, 'Cenoura (kg)', 'Cenoura fresca', 40, 50, 4.29, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(17, 'Alface crespa (un)', 'Alface crespa hidropônica', 40, 50, 3.99, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(18, 'Brócolis ninja (un)', 'Brócolis fresco', 40, 50, 6.90, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(19, 'Alho cabeça 100 g', 'Alho nacional', 40, 50, 4.50, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(20, 'Pepino (kg)', 'Pepino japonês', 40, 50, 5.90, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(21, 'Abobrinha italiana (kg)', 'Abobrinha fresca', 40, 50, 5.50, 2, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(22, 'Acém bovino (kg)', 'Acém bovino resfriado', 10, 50, 32.90, 3, 1, '2026-11-21 12:42:54', '2026-12-02 16:43:58'),
(23, 'Contrafilé (kg)', 'Contrafilé bovino', 10, 50, 49.90, 3, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(24, 'Alcatra (kg)', 'Alcatra bovina', 10, 50, 45.90, 3, 1, '2026-11-21 12:42:54', '2026-12-02 16:43:58'),
(25, 'Patinho moído (kg)', 'Carne moída de patinho', 10, 50, 36.90, 3, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(26, 'Costela bovina (kg)', 'Costela bovina com osso', 10, 50, 28.90, 3, 1, '2026-11-21 12:42:54', '2026-12-02 16:43:58'),
(27, 'Peito de frango (kg)', 'Peito de frango sem osso', 10, 50, 18.90, 3, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(28, 'Coxa e sobrecoxa (kg)', 'Coxa e sobrecoxa de frango', 10, 50, 12.90, 3, 1, '2026-11-21 12:42:54', '2026-12-02 16:43:58'),
(29, 'Linguiça toscana (kg)', 'Linguiça toscana suína', 10, 50, 21.90, 3, 1, '2026-11-21 12:42:54', '2026-12-02 16:43:58'),
(30, 'Bisteca suína (kg)', 'Bisteca suína fresca', 10, 50, 19.90, 3, 1, '2026-11-21 12:42:54', '2026-12-02 16:44:08'),
(31, 'Carne seca 500 g', 'Carne seca dessalgada', 10, 50, 29.90, 3, 1, '2026-11-21 12:42:54', '2026-12-02 02:14:16'),
(32, 'Filé de tilápia (kg)', 'Filé de tilápia congelado', 66, 50, 39.90, 4, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(33, 'Salmão filé (kg)', 'Filé de salmão fresco', 66, 50, 89.90, 4, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(34, 'Camarão cinza 500 g', 'Camarão cinza limpo', 66, 50, 44.90, 4, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(35, 'Sardinha fresca (kg)', 'Sardinha inteira', 66, 50, 22.90, 4, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(36, 'Filé de merluza (kg)', 'Filé de merluza', 66, 50, 34.90, 4, 1, '2026-11-21 12:42:54', '2026-12-02 16:44:06'),
(37, 'Posta de atum (kg)', 'Posta de atum', 66, 50, 59.90, 4, 1, '2026-11-21 12:42:54', '2026-12-02 16:44:06'),
(38, 'Leite integral 1 L', 'Leite UHT integral', 41, 50, 5.49, 5, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(39, 'Leite desnatado 1 L', 'Leite UHT desnatado', 69, 50, 5.99, 5, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(40, 'Queijo mussarela fatiado 150 g', 'Queijo mussarela fatiado', 92, 50, 9.90, 5, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(41, 'Presunto fatiado 200 g', 'Presunto cozido fatiado', 80, 50, 11.90, 5, 1, '2026-11-21 12:42:54', '2026-11-21 12:42:54'),
(42, 'Iogurte natural 170 g', 'Iogurte natural integral', 57, 50, 3.50, 5, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(43, 'Manteiga com sal 200 g', 'Manteiga com sal', 9, 50, 15.90, 5, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(44, 'Requeijão cremoso 200 g', 'Requeijão cremoso', 17, 50, 10.90, 5, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(45, 'Creme de leite 200 g', 'Creme de leite UHT', 57, 50, 3.99, 5, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(46, 'Queijo parmesão ralado 50 g', 'Queijo parmesão ralado', 95, 50, 5.90, 5, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(47, 'Margarina cremosa 500 g', 'Margarina com sal', 73, 50, 8.90, 5, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(48, 'Ovos brancos (dúzia)', 'Ovos brancos tipo grande', 36, 50, 11.90, 5, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(49, 'Queijo minas frescal 500 g', 'Queijo minas frescal', 92, 50, 18.90, 5, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(50, 'Pão francês (kg)', 'Pão francês fresquinho', 65, 50, 16.90, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(51, 'Pão de forma tradicional 500 g', 'Pão de forma fatiado', 65, 50, 8.90, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(52, 'Pão de queijo 400 g', 'Pão de queijo assado', 65, 50, 14.90, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(53, 'Bolo de milho (un)', 'Bolo de milho caseiro', 65, 50, 12.90, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(54, 'Rosca doce (un)', 'Rosca doce com cobertura', 65, 50, 9.90, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(55, 'Pão integral 400 g', 'Pão integral fatiado', 65, 50, 9.50, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(56, 'Croissant (un)', 'Croissant de manteiga', 65, 50, 5.50, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(57, 'Sonho de creme (un)', 'Sonho recheado', 65, 50, 4.50, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(58, 'Torrada tradicional 140 g', 'Torrada crocante', 65, 50, 5.90, 6, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(59, 'Açúcar refinado 1 kg', 'Açúcar refinado', 93, 50, 4.99, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(60, 'Sal refinado 1 kg', 'Sal refinado iodado', 20, 50, 2.99, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(61, 'Farinha de trigo 1 kg', 'Farinha de trigo tipo 1', 25, 50, 5.49, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(62, 'Farinha de mandioca 500 g', 'Farinha de mandioca torrada', 97, 50, 6.90, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(63, 'Fubá 500 g', 'Fubá mimoso', 97, 50, 3.50, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(64, 'Amido de milho 200 g', 'Amido de milho', 51, 50, 4.90, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(65, 'Fermento em pó 100 g', 'Fermento químico em pó', 78, 50, 5.50, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(66, 'Leite condensado 395 g', 'Leite condensado', 53, 50, 6.90, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(67, 'Extrato de tomate 340 g', 'Extrato de tomate', 30, 50, 4.50, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(68, 'Maionese 500 g', 'Maionese tradicional', 38, 50, 9.90, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(69, 'Ketchup 380 g', 'Ketchup tradicional', 37, 50, 8.90, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(70, 'Milho verde em conserva 170 g', 'Milho verde em lata', 74, 50, 3.99, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(71, 'Ervilha em conserva 170 g', 'Ervilha em lata', 74, 50, 3.99, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(72, 'Atum ralado 170 g', 'Atum ralado em óleo', 35, 50, 8.90, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(73, 'Sardinha em óleo 125 g', 'Sardinha em lata', 23, 50, 6.50, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(74, 'Vinagre de álcool 750 ml', 'Vinagre de álcool', 16, 50, 3.90, 7, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(75, 'Arroz tipo 1 – 5 kg', 'Arroz branco tipo 1', 91, 50, 27.90, 8, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(76, 'Arroz integral 1 kg', 'Arroz integral', 15, 50, 7.90, 8, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(77, 'Feijão carioca 1 kg', 'Feijão carioca tipo 1', 15, 50, 8.90, 8, 1, '2026-11-21 12:42:55', '2026-11-26 22:21:29'),
(78, 'Feijão preto 1 kg', 'Feijão preto tipo 1', 15, 50, 9.50, 8, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(79, 'Lentilha 500 g', 'Lentilha selecionada', 15, 50, 8.90, 8, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(80, 'Grão-de-bico 500 g', 'Grão-de-bico', 15, 50, 8.50, 8, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(81, 'Aveia em flocos 200 g', 'Aveia em flocos finos', 72, 50, 4.90, 8, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(82, 'Granola tradicional 250 g', 'Granola tradicional', 43, 50, 12.90, 8, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(83, 'Milho de pipoca 500 g', 'Milho para pipoca', 97, 50, 6.50, 8, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(84, 'Quinoa em grãos 250 g', 'Quinoa real', 43, 50, 14.90, 8, 1, '2026-11-21 12:42:55', '2026-11-22 21:53:35'),
(85, 'Macarrão espaguete 500 g', 'Espaguete de sêmola', 76, 50, 4.99, 9, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(86, 'Macarrão penne 500 g', 'Penne rigate', 12, 50, 9.90, 9, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(87, 'Macarrão parafuso 500 g', 'Parafuso com ovos', 4, 50, 4.90, 9, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(88, 'Massa para lasanha 500 g', 'Massa de lasanha', 12, 50, 8.90, 9, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(89, 'Macarrão instantâneo galinha 80 g', 'Macarrão instantâneo', 60, 50, 2.20, 9, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:06'),
(90, 'Molho de tomate tradicional 340 g', 'Molho de tomate', 70, 50, 3.50, 9, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(91, 'Molho sugo 320 g', 'Molho sugo', 37, 50, 4.50, 9, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(92, 'Molho pesto 190 g', 'Molho pesto', 12, 50, 16.90, 9, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(93, 'Óleo de soja 900 ml', 'Óleo de soja refinado', 90, 50, 7.49, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(94, 'Azeite extra virgem 500 ml', 'Azeite de oliva extra virgem', 33, 50, 39.90, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(95, 'Óleo de girassol 900 ml', 'Óleo de girassol', 50, 50, 9.90, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(96, 'Tempero completo 300 g', 'Tempero completo com pimenta', 7, 50, 6.90, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(97, 'Orégano desidratado 10 g', 'Orégano', 46, 50, 3.90, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(98, 'Pimenta-do-reino moída 50 g', 'Pimenta-do-reino', 46, 50, 5.90, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(99, 'Colorau 100 g', 'Colorau em pó', 46, 50, 3.50, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(100, 'Caldo de galinha 57 g', 'Caldo de galinha em tablete', 47, 50, 2.50, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(101, 'Molho shoyu 150 ml', 'Molho shoyu', 81, 50, 4.90, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(102, 'Páprica doce 50 g', 'Páprica doce', 46, 50, 4.90, 10, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(103, 'Biscoito recheado chocolate 140 g', 'Biscoito recheado', 64, 50, 3.99, 11, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(104, 'Biscoito cream cracker 400 g', 'Biscoito cream cracker', 96, 50, 4.99, 11, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:06'),
(105, 'Biscoito maisena 330 g', 'Biscoito de maisena', 96, 50, 4.50, 11, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(106, 'Batata chips original 96 g', 'Batata frita ondulada', 79, 50, 9.90, 11, 1, '2026-11-21 12:42:55', '2026-11-26 22:21:25'),
(107, 'Salgadinho de milho 140 g', 'Salgadinho de milho sabor queijo', 19, 50, 8.90, 11, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(108, 'Amendoim torrado 200 g', 'Amendoim torrado salgado', 26, 50, 6.90, 11, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(109, 'Pipoca de micro-ondas 100 g', 'Pipoca manteiga', 97, 50, 4.50, 11, 1, '2026-11-21 12:42:55', '2026-11-26 22:21:18'),
(110, 'Barra de cereal 22 g', 'Barra de cereal frutas', 61, 50, 2.50, 11, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:09'),
(111, 'Wafer chocolate 110 g', 'Wafer recheado', 13, 50, 3.99, 11, 1, '2026-11-21 12:42:55', '2026-11-26 22:21:18'),
(112, 'Chocolate ao leite 90 g', 'Barra de chocolate ao leite', 48, 50, 6.90, 12, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(113, 'Bombom Sonho de Valsa 251 g', 'Caixa de bombons', 48, 50, 15.90, 12, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(114, 'Gelatina morango 20 g', 'Gelatina em pó', 28, 50, 2.90, 12, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(115, 'Pudim de leite em pó 50 g', 'Mistura para pudim', 78, 50, 3.50, 12, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(116, 'Doce de leite 395 g', 'Doce de leite cremoso', 42, 50, 8.90, 12, 1, '2026-11-21 12:42:55', '2026-11-26 22:33:17'),
(117, 'Goiabada 300 g', 'Goiabada em tablete', 18, 50, 7.50, 12, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:06'),
(118, 'Paçoca 20 g', 'Paçoca rolha', 83, 50, 0.99, 12, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:06'),
(119, 'Achocolatado em pó 400 g', 'Achocolatado em pó', 56, 50, 9.90, 12, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(120, 'Café torrado e moído 500 g', 'Café tradicional', 67, 50, 22.90, 13, 1, '2026-11-21 12:42:55', '2026-11-26 22:21:25'),
(121, 'Café solúvel 100 g', 'Café solúvel granulado', 55, 50, 18.90, 13, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(122, 'Chá mate 40 g', 'Chá mate natural', 49, 50, 5.50, 13, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(123, 'Cereal matinal 240 g', 'Cereal matinal de milho', 44, 50, 12.90, 13, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:09'),
(124, 'Geleia de morango 320 g', 'Geleia de morango', 39, 50, 9.90, 13, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:06'),
(125, 'Mel puro 280 g', 'Mel puro', 11, 50, 15.90, 13, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(126, 'Pasta de amendoim 500 g', 'Pasta de amendoim integral', 29, 50, 19.90, 13, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(127, 'Leite em pó integral 400 g', 'Leite em pó integral', 59, 50, 22.90, 13, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(128, 'Pizza mussarela 460 g', 'Pizza congelada', 80, 50, 15.90, 14, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(129, 'Lasanha bolonhesa 600 g', 'Lasanha congelada', 80, 50, 17.90, 14, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(130, 'Hambúrguer bovino 672 g', 'Hambúrguer bovino 12 un', 85, 50, 21.90, 14, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(131, 'Nuggets de frango 300 g', 'Nuggets empanados', 80, 50, 12.90, 14, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(132, 'Batata palito congelada 1 kg', 'Batata pré-frita', 52, 50, 14.90, 14, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(133, 'Sorvete creme 1,5 L', 'Sorvete sabor creme', 45, 50, 24.90, 14, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(134, 'Polpa de açaí 400 g', 'Polpa de açaí', 32, 50, 11.90, 14, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(135, 'Brócolis congelado 300 g', 'Brócolis congelado', 14, 50, 8.90, 14, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:09'),
(136, 'Refrigerante cola 2 L', 'Refrigerante sabor cola', 1, 50, 10.90, 1, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(137, 'Refrigerante guaraná 2 L', 'Refrigerante guaraná', 6, 50, 8.50, 1, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(138, 'Água mineral sem gás 1,5 L', 'Água mineral', 24, 50, 2.90, 1, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(139, 'Suco de laranja integral 1 L', 'Suco integral', 54, 50, 12.90, 1, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(140, 'Suco de uva integral 1 L', 'Suco de uva integral', 8, 50, 10.90, 1, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(141, 'Energético 269 ml', 'Bebida energética', 75, 50, 9.90, 1, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(142, 'Água de coco 1 L', 'Água de coco', 89, 50, 9.90, 1, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:01'),
(143, 'Isotônico laranja 500 ml', 'Bebida isotônica', 34, 50, 5.90, 1, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(144, 'Cerveja pilsen lata 350 ml', 'Cerveja pilsen (venda para maiores de 18 anos)', 87, 50, 3.99, 1, 1, '2026-11-21 12:42:55', '2026-12-02 16:44:09'),
(145, 'Vinho tinto suave 750 ml', 'Vinho tinto suave (venda para maiores de 18 anos)', 82, 50, 29.90, 1, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(146, 'Água mineral com gás 500 ml', 'Água mineral com gás', 24, 50, 2.50, 1, 1, '2026-11-21 12:42:55', '2026-12-02 02:14:23'),
(147, 'Detergente líquido 500 ml', 'Detergente neutro', 98, 50, 2.79, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(148, 'Sabão em pó 1,6 kg', 'Sabão em pó lavagem perfeita', 62, 50, 21.90, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(149, 'Amaciante 2 L', 'Amaciante concentrado', 22, 50, 14.90, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(150, 'Água sanitária 2 L', 'Água sanitária', 71, 50, 6.90, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(151, 'Desinfetante pinho 1 L', 'Desinfetante', 68, 50, 8.90, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(152, 'Esponja multiuso (3 un)', 'Esponja dupla face', 84, 50, 5.90, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(153, 'Papel toalha (2 rolos)', 'Papel toalha', 88, 50, 6.50, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(154, 'Saco de lixo 30 L (20 un)', 'Saco de lixo reforçado', 31, 50, 8.90, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(155, 'Limpa vidros 500 ml', 'Limpa vidros', 94, 50, 9.90, 15, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(156, 'Papel higiênico (12 rolos)', 'Papel higiênico folha dupla', 58, 50, 19.90, 16, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(157, 'Sabonete 85 g', 'Sabonete hidratante', 27, 50, 3.50, 16, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(158, 'Creme dental 90 g', 'Creme dental proteção total', 21, 50, 4.90, 16, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(159, 'Shampoo 350 ml', 'Shampoo hidratação', 86, 50, 12.90, 16, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(160, 'Condicionador 350 ml', 'Condicionador hidratação', 86, 50, 12.90, 16, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(161, 'Desodorante aerossol 150 ml', 'Desodorante antitranspirante', 77, 50, 14.90, 16, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(162, 'Escova dental macia', 'Escova dental', 63, 50, 6.90, 16, 1, '2026-11-21 12:42:55', '2026-11-21 12:42:55'),
(163, 'Absorvente com abas (8 un)', 'Absorvente', 5, 1000, 6.90, 16, 1, '2026-11-21 12:42:55', '2026-11-23 14:06:28'),
(165, 'Torta diversos sabores kg', '', 99, 20, 64.90, 18, 1, '2026-11-23 14:06:07', '2026-12-02 16:44:09'),
(166, 'Trento Branco', '', 100, 20, 3.75, 20, 1, '2026-12-02 16:47:31', '2026-12-02 17:36:01'),
(167, 'Trento Dark', '', 101, 20, 3.75, 20, 1, '2026-12-02 16:48:16', '2026-12-02 17:35:48'),
(168, 'Guaraná', '', 102, 12, 2.60, 20, 1, '2026-12-02 16:48:44', '2026-12-02 16:48:44'),
(169, 'Fanta', '', 103, 12, 2.60, 20, 1, '2026-12-02 16:49:14', '2026-12-02 16:49:14'),
(170, 'Coca-Cola sem açúcar', '', 104, 24, 2.75, 20, 1, '2026-12-02 16:49:45', '2026-12-02 17:35:35'),
(171, 'Coca-Cola com açúcar', '', 105, 24, 2.75, 20, 1, '2026-12-02 16:50:23', '2026-12-02 17:35:30'),
(172, 'Snickers Dark', '', 106, 12, 4.50, 20, 1, '2026-12-02 16:51:14', '2026-12-02 17:34:47'),
(173, 'Snickers Branco', '', 107, 12, 4.50, 20, 1, '2026-12-02 16:51:45', '2026-12-02 17:34:57'),
(174, 'Pipoca Salgada', '', 108, 22, 3.00, 20, 1, '2026-12-02 16:52:10', '2026-12-02 16:52:10'),
(175, 'Pipoca Doce', '', 109, 20, 3.50, 20, 1, '2026-12-02 16:53:19', '2026-12-02 16:53:19');

-- --------------------------------------------------------

--
-- Estrutura para tabela `forma_pagamento`
--

CREATE TABLE `forma_pagamento` (
  `id_forma_pagamento` int(11) NOT NULL,
  `nome` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `forma_pagamento`
--

INSERT INTO `forma_pagamento` (`id_forma_pagamento`, `nome`) VALUES
(1, 'Cartão de Crédito'),
(2, 'Cartão de Débito'),
(3, 'PIX'),
(4, 'Boleto Bancário'),
(5, 'Dinheiro'),
(6, 'Vale-Alimentação'),
(7, 'Vale-Refeição');

-- --------------------------------------------------------

--
-- Estrutura para tabela `fornecedor`
--

CREATE TABLE `fornecedor` (
  `id_fornecedor` int(11) NOT NULL,
  `razao_social` varchar(150) NOT NULL,
  `nome_fantasia` varchar(150) DEFAULT NULL,
  `cnpj` varchar(18) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionario`
--

CREATE TABLE `funcionario` (
  `id_funcionario` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `data_admissao` date NOT NULL,
  `salario` decimal(10,2) DEFAULT NULL,
  `cargo_id` int(11) NOT NULL,
  `ativo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `funcionario`
--

INSERT INTO `funcionario` (`id_funcionario`, `nome`, `cpf`, `email`, `telefone`, `data_nascimento`, `data_admissao`, `salario`, `cargo_id`, `ativo`) VALUES
(1, 'João da Silva', '123.456.789-00', 'joao@gmail.com', '(48) 99999-9999', '2000-05-10', '2026-08-10', 2500.00, 5, 1),
(2, 'Mariana Souza Pereira', '678.739.413-61', 'mariana.pereira@klpnunes.com.br', '(48) 99811-2201', '1995-03-12', '2026-02-02', 2200.00, 4, 1),
(3, 'Carlos Eduardo Lima', '821.784.024-53', 'carlos.lima@klpnunes.com.br', '(48) 99812-3302', '1992-07-25', '2026-02-16', 2100.00, 5, 1),
(4, 'Fernanda Oliveira Costa', '857.397.001-40', 'fernanda.costa@klpnunes.com.br', '(48) 99813-4403', '1998-11-08', '2026-03-02', 1950.00, 6, 1),
(5, 'Rafael Martins Silva', '743.529.990-16', 'rafael.silva@klpnunes.com.br', '(48) 99814-5504', '2001-01-30', '2026-03-16', 1850.00, 7, 1),
(6, 'Juliana Ribeiro Santos', '950.152.610-04', 'juliana.santos@klpnunes.com.br', '(48) 99815-6605', '1996-09-19', '2026-04-01', 1900.00, 8, 1),
(7, 'Bruno Henrique Alves', '746.101.461-77', 'bruno.alves@klpnunes.com.br', '(48) 99816-7706', '1999-05-04', '2026-04-13', 1900.00, 9, 1),
(8, 'Patrícia Nunes Rocha', '949.348.642-70', 'patricia.rocha@klpnunes.com.br', '(48) 99817-8807', '1990-12-22', '2026-05-04', 1800.00, 10, 1),
(9, 'Lucas Gabriel Ferreira', '926.631.711-07', 'lucas.ferreira@klpnunes.com.br', '(48) 99818-9908', '2003-06-17', '2026-05-18', 1700.00, 11, 1),
(10, 'Tatiane Moreira Dias', '930.444.940-52', 'tatiane.dias@klpnunes.com.br', '(48) 99819-1009', '1994-08-29', '2026-06-01', 2000.00, 14, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_venda`
--

CREATE TABLE `itens_venda` (
  `id_itens_venda` int(11) NOT NULL,
  `venda_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `preco_unitario` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itens_venda`
--

INSERT INTO `itens_venda` (`id_itens_venda`, `venda_id`, `produto_id`, `quantidade`, `preco_unitario`) VALUES
(1, 1, 22, 1, 32.90),
(2, 1, 28, 1, 12.90),
(3, 1, 29, 1, 21.90),
(4, 2, 77, 2, 8.90),
(5, 3, 110, 3, 2.50),
(6, 3, 106, 2, 9.90),
(7, 3, 1, 2, 19.90),
(8, 3, 22, 2, 32.90),
(9, 3, 120, 2, 22.90),
(10, 3, 135, 2, 8.90),
(11, 3, 165, 3, 64.90),
(12, 4, 22, 1, 32.90),
(13, 4, 24, 1, 45.90),
(14, 5, 26, 1, 28.90),
(15, 5, 28, 1, 12.90),
(16, 6, 109, 1, 4.50),
(17, 6, 111, 1, 3.99),
(18, 7, 116, 1, 8.90),
(19, 8, 142, 1, 9.90),
(20, 9, 142, 1, 9.90),
(21, 9, 146, 1, 2.50),
(22, 10, 142, 1, 9.90),
(23, 10, 146, 1, 2.50),
(24, 10, 30, 1, 19.90),
(25, 11, 31, 1, 29.90),
(26, 12, 30, 3, 19.90),
(27, 12, 144, 8, 3.99),
(28, 12, 110, 5, 2.50),
(29, 12, 123, 2, 12.90),
(30, 12, 135, 7, 8.90),
(31, 12, 165, 2, 64.90),
(32, 13, 2, 1, 7.90),
(33, 13, 118, 1, 0.99),
(34, 13, 117, 1, 7.50),
(35, 13, 104, 1, 4.99),
(36, 13, 124, 1, 9.90),
(37, 13, 37, 1, 59.90),
(38, 13, 36, 1, 34.90),
(39, 13, 89, 1, 2.20),
(40, 14, 165, 1, 64.90),
(41, 15, 142, 3, 9.90),
(42, 16, 28, 1, 12.90),
(43, 16, 29, 1, 21.90),
(44, 16, 26, 1, 28.90),
(45, 16, 22, 1, 32.90),
(46, 16, 24, 1, 45.90);

--
-- Acionadores `itens_venda`
--
DELIMITER $$
CREATE TRIGGER `trg_baixar_estoque` AFTER INSERT ON `itens_venda` FOR EACH ROW BEGIN
  UPDATE `estoque` SET `quantidade` = `quantidade` - NEW.`quantidade` WHERE `id_estoque` = NEW.`produto_id`;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `log_sistema`
--

CREATE TABLE `log_sistema` (
  `id_log` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `acao` varchar(255) NOT NULL,
  `data_hora` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `marca`
--

CREATE TABLE `marca` (
  `id_marca` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `marca`
--

INSERT INTO `marca` (`id_marca`, `nome`) VALUES
(1, 'coca-cola'),
(2, 'pespi'),
(3, 'coamo'),
(4, 'Adria'),
(5, 'Always'),
(6, 'Antarctica'),
(7, 'Arisco'),
(8, 'Aurora'),
(9, 'Aviação'),
(10, 'Açougue KLP'),
(11, 'Baldoni'),
(12, 'Barilla'),
(13, 'Bauducco'),
(14, 'Bonduelle'),
(15, 'Camil'),
(16, 'Castelo'),
(17, 'Catupiry'),
(18, 'Cepera'),
(19, 'Cheetos'),
(20, 'Cisne'),
(21, 'Colgate'),
(22, 'Comfort'),
(23, 'Coqueiro'),
(24, 'Crystal'),
(25, 'Dona Benta'),
(26, 'Dori'),
(27, 'Dove'),
(28, 'Dr. Oetker'),
(29, 'Dr. Peanut'),
(30, 'Elefante'),
(31, 'Embalixo'),
(32, 'Frutos do Brasil'),
(33, 'Gallo'),
(34, 'Gatorade'),
(35, 'Gomes da Costa'),
(36, 'Granja KLP'),
(37, 'Heinz'),
(38, 'Hellmann\'s'),
(39, 'Hikari'),
(40, 'Hortifruti KLP'),
(41, 'Italac'),
(42, 'Itambé'),
(43, 'Jasmine'),
(44, 'Kellogg\'s'),
(45, 'Kibon'),
(46, 'Kitano'),
(47, 'Knorr'),
(48, 'Lacta'),
(49, 'Leão'),
(50, 'Liza'),
(51, 'Maizena'),
(52, 'McCain'),
(53, 'Moça'),
(54, 'Natural One'),
(55, 'Nescafé'),
(56, 'Nescau'),
(57, 'Nestlé'),
(58, 'Neve'),
(59, 'Ninho'),
(60, 'Nissin'),
(61, 'Nutry'),
(62, 'Omo'),
(63, 'Oral-B'),
(64, 'Oreo'),
(65, 'Padaria KLP'),
(66, 'Peixaria KLP'),
(67, 'Pilão'),
(68, 'Pinho Sol'),
(69, 'Piracanjuba'),
(70, 'Pomarola'),
(71, 'Q-Boa'),
(72, 'Quaker'),
(73, 'Qualy'),
(74, 'Quero'),
(75, 'Red Bull'),
(76, 'Renata'),
(77, 'Rexona'),
(78, 'Royal'),
(79, 'Ruffles'),
(80, 'Sadia'),
(81, 'Sakura'),
(82, 'Salton'),
(83, 'Santa Helena'),
(84, 'Scotch-Brite'),
(85, 'Seara'),
(86, 'Seda'),
(87, 'Skol'),
(88, 'Snob'),
(89, 'Sococo'),
(90, 'Soya'),
(91, 'Tio João'),
(92, 'Tirolez'),
(93, 'União'),
(94, 'Veja'),
(95, 'Vigor'),
(96, 'Vitarella'),
(97, 'Yoki'),
(98, 'Ypê'),
(99, 'Mary Candy'),
(100, 'Trento Branco'),
(101, 'Trento Dark'),
(102, 'Guaraná'),
(103, 'Fanta'),
(104, 'Coca-Cola sem açúcar'),
(105, 'Coca-Cola com açúcar'),
(106, 'Snickers Dark'),
(107, 'Snickers Branco'),
(108, 'Pipoca Salgada'),
(109, 'Pipoca Doce'),
(110, 'Combo 1'),
(111, 'Combo 2');

-- --------------------------------------------------------

--
-- Estrutura para tabela `movimentacao_estoque`
--

CREATE TABLE `movimentacao_estoque` (
  `id_movimentacao` int(11) NOT NULL,
  `estoque_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `tipo` enum('entrada','saida') NOT NULL,
  `observacao` text DEFAULT NULL,
  `data_movimentacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `movimentacao_estoque`
--

INSERT INTO `movimentacao_estoque` (`id_movimentacao`, `estoque_id`, `quantidade`, `tipo`, `observacao`, `data_movimentacao`) VALUES
(2, 165, 20, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-11-23 11:06:07'),
(3, 163, 950, 'entrada', 'Ajuste manual pelo administrador (de 50 para 1000)', '2026-11-23 11:06:28'),
(4, 109, 1, 'entrada', 'Pedido #6 cancelado', '2026-11-26 19:21:18'),
(5, 111, 1, 'entrada', 'Pedido #6 cancelado', '2026-11-26 19:21:18'),
(6, 26, 1, 'entrada', 'Pedido #5 cancelado', '2026-11-26 19:21:20'),
(7, 28, 1, 'entrada', 'Pedido #5 cancelado', '2026-11-26 19:21:20'),
(8, 22, 1, 'entrada', 'Pedido #4 cancelado', '2026-11-26 19:21:22'),
(9, 24, 1, 'entrada', 'Pedido #4 cancelado', '2026-11-26 19:21:22'),
(10, 110, 3, 'entrada', 'Pedido #3 cancelado', '2026-11-26 19:21:25'),
(11, 106, 2, 'entrada', 'Pedido #3 cancelado', '2026-11-26 19:21:25'),
(12, 1, 2, 'entrada', 'Pedido #3 cancelado', '2026-11-26 19:21:25'),
(13, 22, 2, 'entrada', 'Pedido #3 cancelado', '2026-11-26 19:21:25'),
(14, 120, 2, 'entrada', 'Pedido #3 cancelado', '2026-11-26 19:21:25'),
(15, 135, 2, 'entrada', 'Pedido #3 cancelado', '2026-11-26 19:21:25'),
(16, 165, 3, 'entrada', 'Pedido #3 cancelado', '2026-11-26 19:21:25'),
(17, 22, 1, 'entrada', 'Pedido #1 cancelado', '2026-11-26 19:21:28'),
(18, 28, 1, 'entrada', 'Pedido #1 cancelado', '2026-11-26 19:21:28'),
(19, 29, 1, 'entrada', 'Pedido #1 cancelado', '2026-11-26 19:21:28'),
(20, 77, 2, 'entrada', 'Pedido #2 cancelado', '2026-11-26 19:21:29'),
(21, 116, 1, 'entrada', 'Pedido #7 cancelado', '2026-11-26 19:33:17'),
(22, 31, 1, 'entrada', 'Pedido #11 cancelado', '2026-12-01 23:14:16'),
(23, 142, 1, 'entrada', 'Pedido #10 cancelado', '2026-12-01 23:14:20'),
(24, 146, 1, 'entrada', 'Pedido #10 cancelado', '2026-12-01 23:14:20'),
(25, 30, 1, 'entrada', 'Pedido #10 cancelado', '2026-12-01 23:14:20'),
(26, 142, 1, 'entrada', 'Pedido #9 cancelado', '2026-12-01 23:14:23'),
(27, 146, 1, 'entrada', 'Pedido #9 cancelado', '2026-12-01 23:14:23'),
(28, 142, 1, 'entrada', 'Pedido #8 cancelado', '2026-12-01 23:14:26'),
(29, 28, 1, 'entrada', 'Pedido #16 cancelado', '2026-12-02 13:43:58'),
(30, 29, 1, 'entrada', 'Pedido #16 cancelado', '2026-12-02 13:43:58'),
(31, 26, 1, 'entrada', 'Pedido #16 cancelado', '2026-12-02 13:43:58'),
(32, 22, 1, 'entrada', 'Pedido #16 cancelado', '2026-12-02 13:43:58'),
(33, 24, 1, 'entrada', 'Pedido #16 cancelado', '2026-12-02 13:43:58'),
(34, 142, 3, 'entrada', 'Pedido #15 cancelado', '2026-12-02 13:44:01'),
(35, 165, 1, 'entrada', 'Pedido #14 cancelado', '2026-12-02 13:44:04'),
(36, 2, 1, 'entrada', 'Pedido #13 cancelado', '2026-12-02 13:44:06'),
(37, 118, 1, 'entrada', 'Pedido #13 cancelado', '2026-12-02 13:44:06'),
(38, 117, 1, 'entrada', 'Pedido #13 cancelado', '2026-12-02 13:44:06'),
(39, 104, 1, 'entrada', 'Pedido #13 cancelado', '2026-12-02 13:44:06'),
(40, 124, 1, 'entrada', 'Pedido #13 cancelado', '2026-12-02 13:44:06'),
(41, 37, 1, 'entrada', 'Pedido #13 cancelado', '2026-12-02 13:44:06'),
(42, 36, 1, 'entrada', 'Pedido #13 cancelado', '2026-12-02 13:44:06'),
(43, 89, 1, 'entrada', 'Pedido #13 cancelado', '2026-12-02 13:44:06'),
(44, 30, 3, 'entrada', 'Pedido #12 cancelado', '2026-12-02 13:44:09'),
(45, 144, 8, 'entrada', 'Pedido #12 cancelado', '2026-12-02 13:44:09'),
(46, 110, 5, 'entrada', 'Pedido #12 cancelado', '2026-12-02 13:44:09'),
(47, 123, 2, 'entrada', 'Pedido #12 cancelado', '2026-12-02 13:44:09'),
(48, 135, 7, 'entrada', 'Pedido #12 cancelado', '2026-12-02 13:44:09'),
(49, 165, 2, 'entrada', 'Pedido #12 cancelado', '2026-12-02 13:44:09'),
(50, 166, 17, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:47:31'),
(51, 167, 17, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:48:16'),
(52, 168, 12, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:48:44'),
(53, 169, 12, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:49:14'),
(54, 170, 18, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:49:45'),
(55, 171, 18, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:50:23'),
(56, 172, 9, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:51:14'),
(57, 173, 9, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:51:45'),
(58, 174, 22, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:52:10'),
(59, 175, 20, 'entrada', 'Estoque inicial (cadastro do produto)', '2026-12-02 13:53:19'),
(62, 173, 1, 'saida', 'Ajuste manual pelo administrador (de 9 para 8)', '2026-12-02 13:59:25'),
(63, 172, 1, 'saida', 'Ajuste manual pelo administrador (de 9 para 8)', '2026-12-02 13:59:32'),
(64, 167, 1, 'saida', 'Ajuste manual pelo administrador (de 17 para 16)', '2026-12-02 14:00:03'),
(65, 166, 1, 'saida', 'Ajuste manual pelo administrador (de 17 para 16)', '2026-12-02 14:00:07'),
(66, 172, 4, 'entrada', 'Ajuste manual pelo administrador (de 8 para 12)', '2026-12-02 14:34:47'),
(67, 173, 4, 'entrada', 'Ajuste manual pelo administrador (de 8 para 12)', '2026-12-02 14:34:57'),
(68, 171, 18, 'saida', 'Ajuste manual pelo administrador (de 18 para 0)', '2026-12-02 14:35:04'),
(69, 171, 1, 'entrada', 'Ajuste manual pelo administrador (de 0 para 1)', '2026-12-02 14:35:20'),
(70, 171, 23, 'entrada', 'Ajuste manual pelo administrador (de 1 para 24)', '2026-12-02 14:35:30'),
(71, 170, 6, 'entrada', 'Ajuste manual pelo administrador (de 18 para 24)', '2026-12-02 14:35:35'),
(72, 167, 4, 'entrada', 'Ajuste manual pelo administrador (de 16 para 20)', '2026-12-02 14:35:48'),
(73, 166, 4, 'entrada', 'Ajuste manual pelo administrador (de 16 para 20)', '2026-12-02 14:36:01');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pais`
--

CREATE TABLE `pais` (
  `id_paises` int(11) NOT NULL,
  `nome_paises` varchar(100) NOT NULL,
  `sigla_iso2` char(2) NOT NULL,
  `sigla_iso3` char(3) NOT NULL,
  `codigo_tel` varchar(5) NOT NULL,
  `continente_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pais`
--

INSERT INTO `pais` (`id_paises`, `nome_paises`, `sigla_iso2`, `sigla_iso3`, `codigo_tel`, `continente_id`) VALUES
(1, 'Brasil', 'BR', 'BRA', '+55', 1),
(2, 'Argentina', 'AR', 'ARG', '+54', 1),
(3, 'Estados Unidos', 'US', 'USA', '+1', 2),
(4, 'Canadá', 'CA', 'CAN', '+1', 2),
(5, 'Alemanha', 'DE', 'DEU', '+49', 3),
(6, 'França', 'FR', 'FRA', '+33', 3),
(7, 'China', 'CN', 'CHN', '+86', 4),
(8, 'Japão', 'JP', 'JPN', '+81', 4),
(9, 'África do Sul', 'ZA', 'ZAF', '+27', 5),
(10, 'Austrália', 'AU', 'AUS', '+61', 6);

-- --------------------------------------------------------

--
-- Estrutura para tabela `permissao`
--

CREATE TABLE `permissao` (
  `id_permissao` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `permissao`
--

INSERT INTO `permissao` (`id_permissao`, `nome`, `descricao`) VALUES
(1, 'gerenciar_compras', 'Gerenciar compras de mercadorias'),
(2, 'gerenciar_financeiro', 'Gerenciar setor financeiro'),
(3, 'gerenciar_rh', 'Gerenciar recursos humanos'),
(4, 'gerenciar_padaria', 'Gerenciar produtos da padaria'),
(5, 'gerenciar_acougue', 'Gerenciar produtos do açougue'),
(6, 'gerenciar_hortifruti', 'Gerenciar produtos do hortifrúti'),
(7, 'realizar_entregas', 'Realizar entregas'),
(8, 'visualizar_estoque', 'Visualizar estoque'),
(9, 'movimentar_estoque', 'Movimentar estoque'),
(10, 'fechar_caixa', 'Fechar caixa'),
(11, 'gerenciar_usuarios', 'Cadastrar e editar usuários'),
(12, 'gerenciar_produtos', 'Cadastrar e editar produtos'),
(13, 'gerenciar_estoque', 'Controlar estoque'),
(14, 'gerenciar_vendas', 'Controlar vendas'),
(15, 'visualizar_relatorios', 'Visualizar relatórios'),
(16, 'gerenciar_financeiro', 'Controlar financeiro'),
(17, 'gerenciar_rh', 'Controlar recursos humanos'),
(18, 'gerenciar_compras', 'Controlar compras'),
(19, 'gerenciar_cargos', 'Gerenciar cargos'),
(20, 'gerenciar_permissoes', 'Gerenciar permissões'),
(21, 'gerenciar_usuarios', 'Cadastrar e editar usuários'),
(22, 'gerenciar_produtos', 'Cadastrar e editar produtos'),
(23, 'gerenciar_estoque', 'Controlar estoque'),
(24, 'gerenciar_vendas', 'Controlar vendas'),
(25, 'visualizar_relatorios', 'Visualizar relatórios'),
(26, 'gerenciar_financeiro', 'Controlar financeiro'),
(27, 'gerenciar_rh', 'Controlar recursos humanos'),
(28, 'gerenciar_compras', 'Controlar compras'),
(29, 'gerenciar_cargos', 'Gerenciar cargos'),
(30, 'gerenciar_permissoes', 'Gerenciar permissões'),
(31, 'gerenciar_usuarios', 'Cadastrar e editar usuários'),
(32, 'gerenciar_produtos', 'Cadastrar e editar produtos'),
(33, 'gerenciar_estoque', 'Controlar estoque'),
(34, 'gerenciar_vendas', 'Controlar vendas'),
(35, 'visualizar_relatorios', 'Visualizar relatórios'),
(36, 'gerenciar_financeiro', 'Controlar financeiro'),
(37, 'gerenciar_rh', 'Controlar recursos humanos'),
(38, 'gerenciar_compras', 'Controlar compras'),
(39, 'gerenciar_cargos', 'Gerenciar cargos'),
(40, 'gerenciar_permissoes', 'Gerenciar permissões'),
(41, 'gerenciar_usuarios', 'Cadastrar e editar usuários'),
(42, 'gerenciar_produtos', 'Cadastrar e editar produtos'),
(43, 'gerenciar_estoque', 'Controlar estoque'),
(44, 'gerenciar_vendas', 'Controlar vendas'),
(45, 'visualizar_relatorios', 'Visualizar relatórios'),
(46, 'gerenciar_financeiro', 'Controlar financeiro'),
(47, 'gerenciar_rh', 'Controlar recursos humanos'),
(48, 'gerenciar_compras', 'Controlar compras'),
(49, 'gerenciar_cargos', 'Gerenciar cargos'),
(50, 'gerenciar_permissoes', 'Gerenciar permissões'),
(51, 'gerenciar_usuarios', 'Cadastrar e editar usuários'),
(52, 'gerenciar_produtos', 'Cadastrar e editar produtos'),
(53, 'gerenciar_estoque', 'Controlar estoque'),
(54, 'gerenciar_vendas', 'Controlar vendas'),
(55, 'visualizar_relatorios', 'Visualizar relatórios'),
(56, 'gerenciar_financeiro', 'Controlar financeiro'),
(57, 'gerenciar_rh', 'Controlar recursos humanos'),
(58, 'gerenciar_compras', 'Controlar compras'),
(59, 'gerenciar_cargos', 'Gerenciar cargos'),
(60, 'gerenciar_permissoes', 'Gerenciar permissões'),
(61, 'gerenciar_usuarios', 'Cadastrar e editar usuários'),
(62, 'gerenciar_produtos', 'Cadastrar e editar produtos'),
(63, 'gerenciar_estoque', 'Controlar estoque'),
(64, 'gerenciar_vendas', 'Controlar vendas'),
(65, 'visualizar_relatorios', 'Visualizar relatórios'),
(66, 'gerenciar_financeiro', 'Controlar financeiro'),
(67, 'gerenciar_rh', 'Controlar recursos humanos'),
(68, 'gerenciar_compras', 'Controlar compras'),
(69, 'gerenciar_cargos', 'Gerenciar cargos'),
(70, 'gerenciar_permissoes', 'Gerenciar permissões');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produto`
--

CREATE TABLE `produto` (
  `id_produto` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `preco` decimal(10,2) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `marca_id` int(11) NOT NULL,
  `ativo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `promocao`
--

CREATE TABLE `promocao` (
  `id_promocao` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tipo_desconto` enum('percentual','valor_fixo') NOT NULL,
  `valor_desconto` decimal(10,2) NOT NULL,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime NOT NULL,
  `status` enum('Ativa','Inativa','Encerrada') DEFAULT 'Ativa'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `telefone_cliente`
--

CREATE TABLE `telefone_cliente` (
  `id_telefone` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `dd_fone` varchar(4) DEFAULT NULL,
  `numero_fone` varchar(15) DEFAULT NULL,
  `tipo_fone_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `telefone_cliente`
--

INSERT INTO `telefone_cliente` (`id_telefone`, `cliente_id`, `dd_fone`, `numero_fone`, `tipo_fone_id`) VALUES
(1, 1, '48', '999999999', NULL),
(7, 13, '48', '998651717', NULL),
(11, 17, '48', '991365512', NULL),
(12, 18, '48', '999474245', NULL),
(13, 19, '48', '996357726', NULL),
(14, 20, '43', '67696742', NULL),
(15, 21, '48', '996124738', NULL),
(16, 22, '48', '996411132', NULL),
(17, 23, '48', '91365512', NULL),
(18, 24, '48', '999009955', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `tipo_fone`
--

CREATE TABLE `tipo_fone` (
  `id_tipo_fone` int(11) NOT NULL,
  `descricao` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tipo_fone`
--

INSERT INTO `tipo_fone` (`id_tipo_fone`, `descricao`) VALUES
(1, 'Celular'),
(2, 'Residencial'),
(3, 'Comercial'),
(4, 'WhatsApp'),
(5, 'Emergência');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario_admin`
--

CREATE TABLE `usuario_admin` (
  `id_admin` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(100) NOT NULL,
  `cargo_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuario_admin`
--

INSERT INTO `usuario_admin` (`id_admin`, `nome`, `email`, `senha`, `cargo_id`) VALUES
(1, 'admin', 'admin@klpnunes.com.br', '$2y$10$nDyIy.4ofNAqCJ/PkCo5vuuQlKzYIllCnH1BB2xROU1KI1uSEtsUq', 1),
(3, 'Milena', 'milenap@gmail.com', '$2y$10$F6SwrGzybMCes2Flmgfk.ux63g4B28Prps/lzNPleNo5irk8BItUm', 1),
(13, 'Pedro Henrique Corrêa', 'pedro.correa.albino@gmail.com', '$2y$10$xO6/csH1HEhlpyOmTQvjeeyG4wrUHpPFP5/UVpLbYdxndv/NvI9JK', 2),
(14, 'Milena Pereira', 'milenap@gmail.com', '$2y$10$6EVRHjvuUL3IFwfUgDDEDOVE8.qAxvBZ4fYxVybLU28.LmNvIfA72', 1),
(15, 'Ladson Bento', 'ladsonbento10@gmail.com', '$2y$10$9W8dG9p6oZE02h88H44oFOOdRK1ZqLi1xgRtcgCgMaARzv1IjgLKe', 1),
(16, 'Milena Pereira', 'milena@gmail.com', '$2y$10$FoFKAKbYQ473OWxHBqsVqeKHMxd4UYRl2WrSgzkMqAdYUysX759Py', 2),
(17, 'Milena Pereira Biehl', 'milenamm@gmail.com', '$2y$10$9ihana0NusEDfPuy5O2qoeO92qIqBKPI0egmPkspNQn5H6yQUiNCa', 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario_cliente`
--

CREATE TABLE `usuario_cliente` (
  `id_cliente` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `data_nascimento` date NOT NULL,
  `senha` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuario_cliente`
--

INSERT INTO `usuario_cliente` (`id_cliente`, `nome`, `cpf`, `email`, `data_nascimento`, `senha`) VALUES
(1, 'Cliente Teste', '52998224725', 'cliente@teste.com', '1990-01-15', '$2y$10$aM1yNjZFJaA7df./fX270uABgHDVEu78EQTPtDhXIUfM5aFCclA9S'),
(13, 'Pedro Henrique Corrêa', '14813158978', 'pedro.correa.albino@gmail.com', '2005-08-12', '$2y$10$5OMvFKKd2s4eKmG/oZatJOpnRNx3GV3EyQ43sI/75EDuv9KCYlKIO'),
(17, 'Ladson Bento', '10941841952', 'ladsonbento10@gmail.com', '2008-05-15', '$2y$10$R3a3aU1HGfGoMXicaW3whOkuxZQlAe/DwzedpFwdaIai8zq3gXbh6'),
(18, 'Milena2', '12365498785', 'milenapp@gmail.com', '1999-02-11', '$2y$10$xGfhOmY5Jb1YYDR4gI0RQ.HtFS0u.qTvs.fN0BcphnLurO7Wyf4gG'),
(19, 'Kauan Ferreira', '15237836992', 'kauanferreiraaw2@gmail.com', '2008-01-02', '$2y$10$4QFw1GszQkj9xAkefyo7xulccWlEFwIR8rSFzrXOLfjocUHVjzrvm'),
(20, 'traldiii', '66677733433', 'meuemail@gmail.com', '2011-03-29', '$2y$10$6uoln0mpqduJFuXG6whUWOS7QRLd26ula9bRolW.V99XvUy3HH4GO'),
(21, 'leticia bitencourt', '15012133935', 'bitencourtleticia75@gmail.com', '2009-05-08', '$2y$10$iKDUdSRzACwstP0RpWQkT.5vy.oJg5UeM7Sqb4Oo9OuXtAH2PzTb.'),
(22, 'João Batista Delfino', '57836060900', 'joaobatistadelfino071@gmail.com', '1966-08-14', '$2y$10$8zNa42i5L91JFhsAMQYil.nBaEae84igf4ARuw1DbnIfWOPVh9AKe'),
(23, 'Milena Pereira', '78945612396', 'milenaaa@gmail.com', '1999-02-11', '$2y$10$UKVtoqGBxd0NeFrI5whjPOMRJFgjS387d/D.Ii6w.h779Zf3vQtYi'),
(24, 'joao paulo', '12355577767', 'joao123@gmail.com', '1945-01-25', '$2y$10$lLzgKwb/Wljwu8wfKDxNR.71nd68PXtkcp17Nk0rECs4nGjU8PQuC');

-- --------------------------------------------------------

--
-- Estrutura para tabela `venda`
--

CREATE TABLE `venda` (
  `id_vendas` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `data_venda` timestamp NOT NULL DEFAULT current_timestamp(),
  `preco_total` decimal(10,2) DEFAULT 0.00,
  `forma_pagamento_id` int(11) DEFAULT NULL,
  `status_venda` varchar(30) NOT NULL DEFAULT 'Aguardando pagamento',
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `desconto` decimal(10,2) NOT NULL DEFAULT 0.00,
  `frete` decimal(10,2) NOT NULL DEFAULT 0.00,
  `cupom` varchar(30) DEFAULT NULL,
  `endereco_entrega` text DEFAULT NULL,
  `pagamento_detalhe` varchar(120) DEFAULT NULL,
  `parcelas` int(11) NOT NULL DEFAULT 1,
  `troco_para` decimal(10,2) DEFAULT NULL,
  `email_status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `venda`
--

INSERT INTO `venda` (`id_vendas`, `cliente_id`, `data_venda`, `preco_total`, `forma_pagamento_id`, `status_venda`, `subtotal`, `desconto`, `frete`, `cupom`, `endereco_entrega`, `pagamento_detalhe`, `parcelas`, `troco_para`, `email_status`) VALUES
(1, 17, '2026-11-21 12:52:00', 70.83, 3, 'Cancelado', 67.70, 6.77, 9.90, 'KLP10', 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(2, 17, '2026-11-23 13:43:09', 27.70, 4, 'Cancelado', 17.80, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'Boleto bancário', 1, NULL, 'simulado'),
(3, 18, '2026-11-23 14:13:02', 352.08, 3, 'Cancelado', 391.20, 39.12, 0.00, 'KLP10', 'Rua Antônio Gomes de Carvalho, 100 - casa - Santa Luzia - Tubarão/SC - CEP 88706-555', 'PIX', 1, NULL, 'simulado'),
(4, 17, '2026-11-25 17:51:51', 88.70, 3, 'Cancelado', 78.80, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(5, 17, '2026-11-25 17:54:03', 51.70, 3, 'Cancelado', 41.80, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(6, 17, '2026-11-26 00:14:03', 18.39, 3, 'Cancelado', 8.49, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(7, 17, '2026-11-26 22:26:41', 18.80, 3, 'Cancelado', 8.90, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(8, 17, '2026-11-29 15:49:38', 19.80, 3, 'Cancelado', 9.90, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(9, 17, '2026-11-29 16:20:21', 22.30, 3, 'Cancelado', 12.40, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(10, 17, '2026-12-02 01:45:01', 42.20, 3, 'Cancelado', 32.30, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(11, 17, '2026-12-02 02:11:18', 39.80, 3, 'Cancelado', 29.90, 0.00, 9.90, NULL, 'Travessa Severiano Corrêa, 26 - Casa - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(12, 20, '2026-12-02 12:23:37', 322.02, 3, 'Cancelado', 322.02, 0.00, 0.00, NULL, 'Travessa Severiano Corrêa, 67 - Fundos do posto dinyes - Revoredo - Tubarão/SC - CEP 88704-720', 'PIX', 1, NULL, 'simulado'),
(13, 23, '2026-12-02 12:50:27', 128.28, 4, 'Cancelado', 128.28, 0.00, 0.00, NULL, 'Travessa Severiano Corrêa, 100 - casa - Revoredo - Tubarão/SC - CEP 88704-720', 'Boleto bancário', 1, NULL, 'simulado'),
(14, 19, '2026-12-02 13:25:10', 74.80, 5, 'Cancelado', 64.90, 0.00, 9.90, NULL, 'Rua Manoel Saturnino de Godoy, 118 - casa azul - Passagem - Tubarão/SC - CEP 88705-570', 'Dinheiro na entrega (troco para R$ 200,00)', 1, 200.00, 'simulado'),
(15, 19, '2026-12-02 13:29:46', 39.60, 3, 'Cancelado', 29.70, 0.00, 9.90, NULL, 'Rua Manoel Saturnino de Godoy, 118 - casa azul - Passagem - Tubarão/SC - CEP 88705-570', 'PIX', 1, NULL, 'simulado'),
(16, 24, '2026-12-02 13:51:13', 142.50, 5, 'Cancelado', 142.50, 0.00, 0.00, NULL, 'capivari, 67 - casa - caçador - capivari/SC - CEP 12345-678', 'Dinheiro na entrega (troco para R$ 200,00)', 1, 200.00, 'simulado');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `avaliacao_produto`
--
ALTER TABLE `avaliacao_produto`
  ADD PRIMARY KEY (`id_avaliacao`),
  ADD KEY `fk_aval_cliente` (`cliente_id`),
  ADD KEY `fk_aval_produto` (`produto_id`);

--
-- Índices de tabela `bairro`
--
ALTER TABLE `bairro`
  ADD PRIMARY KEY (`id_bairro`),
  ADD KEY `fk_bairro` (`cidade_id`);

--
-- Índices de tabela `cargo`
--
ALTER TABLE `cargo`
  ADD PRIMARY KEY (`id_cargo`),
  ADD KEY `fk_cargo_departamento` (`departamento_id`);

--
-- Índices de tabela `cargo_permissao`
--
ALTER TABLE `cargo_permissao`
  ADD PRIMARY KEY (`cargo_id`,`permissao_id`),
  ADD KEY `fk_cp_permissao` (`permissao_id`);

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Índices de tabela `cidade`
--
ALTER TABLE `cidade`
  ADD PRIMARY KEY (`id_cidade`),
  ADD KEY `fk_cidade` (`estado_id`);

--
-- Índices de tabela `comentario`
--
ALTER TABLE `comentario`
  ADD PRIMARY KEY (`id_comentario`),
  ADD KEY `fk_coment_cliente` (`cliente_id`),
  ADD KEY `fk_coment_estoque` (`estoque_id`);

--
-- Índices de tabela `compra_fornecedor`
--
ALTER TABLE `compra_fornecedor`
  ADD PRIMARY KEY (`id_compra`),
  ADD KEY `fk_cf_fornecedor` (`fornecedor_id`),
  ADD KEY `fk_cf_estoque` (`estoque_id`);

--
-- Índices de tabela `configuracao`
--
ALTER TABLE `configuracao`
  ADD PRIMARY KEY (`chave`);

--
-- Índices de tabela `continentes`
--
ALTER TABLE `continentes`
  ADD PRIMARY KEY (`id_continente`),
  ADD UNIQUE KEY `nome_continente` (`nome_continente`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD UNIQUE KEY `codigo_iso` (`codigo_iso`);

--
-- Índices de tabela `departamento`
--
ALTER TABLE `departamento`
  ADD PRIMARY KEY (`id_departamento`);

--
-- Índices de tabela `endereco_cliente`
--
ALTER TABLE `endereco_cliente`
  ADD PRIMARY KEY (`id_endereco`),
  ADD KEY `fk_end_cliente` (`cliente_id`),
  ADD KEY `fk_end_bairro` (`bairro_id`);

--
-- Índices de tabela `envios`
--
ALTER TABLE `envios`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `estado`
--
ALTER TABLE `estado`
  ADD PRIMARY KEY (`id_estado`),
  ADD KEY `fk_estado` (`pais_id`);

--
-- Índices de tabela `estoque`
--
ALTER TABLE `estoque`
  ADD PRIMARY KEY (`id_estoque`),
  ADD KEY `fk_estoque_categoria` (`categoria_id`),
  ADD KEY `fk_estoque_marca` (`marca_id`);

--
-- Índices de tabela `forma_pagamento`
--
ALTER TABLE `forma_pagamento`
  ADD PRIMARY KEY (`id_forma_pagamento`);

--
-- Índices de tabela `fornecedor`
--
ALTER TABLE `fornecedor`
  ADD PRIMARY KEY (`id_fornecedor`),
  ADD UNIQUE KEY `cnpj` (`cnpj`);

--
-- Índices de tabela `funcionario`
--
ALTER TABLE `funcionario`
  ADD PRIMARY KEY (`id_funcionario`),
  ADD UNIQUE KEY `uk_funcionario_cpf` (`cpf`),
  ADD UNIQUE KEY `uk_funcionario_email` (`email`),
  ADD KEY `fk_funcionario_cargo` (`cargo_id`);

--
-- Índices de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD PRIMARY KEY (`id_itens_venda`),
  ADD KEY `fk_itens_venda_venda` (`venda_id`),
  ADD KEY `fk_itens_venda_produto` (`produto_id`);

--
-- Índices de tabela `log_sistema`
--
ALTER TABLE `log_sistema`
  ADD PRIMARY KEY (`id_log`);

--
-- Índices de tabela `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`id_marca`);

--
-- Índices de tabela `movimentacao_estoque`
--
ALTER TABLE `movimentacao_estoque`
  ADD PRIMARY KEY (`id_movimentacao`),
  ADD KEY `fk_mov_estoque` (`estoque_id`);

--
-- Índices de tabela `pais`
--
ALTER TABLE `pais`
  ADD PRIMARY KEY (`id_paises`),
  ADD UNIQUE KEY `sigla_iso2` (`sigla_iso2`),
  ADD UNIQUE KEY `sigla_iso3` (`sigla_iso3`),
  ADD KEY `fk_pais` (`continente_id`);

--
-- Índices de tabela `permissao`
--
ALTER TABLE `permissao`
  ADD PRIMARY KEY (`id_permissao`);

--
-- Índices de tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`id_produto`),
  ADD KEY `categoria_id` (`categoria_id`),
  ADD KEY `marca_id` (`marca_id`);

--
-- Índices de tabela `telefone_cliente`
--
ALTER TABLE `telefone_cliente`
  ADD PRIMARY KEY (`id_telefone`),
  ADD KEY `fk_tel_cliente` (`cliente_id`),
  ADD KEY `fk_tel_tipo` (`tipo_fone_id`);

--
-- Índices de tabela `tipo_fone`
--
ALTER TABLE `tipo_fone`
  ADD PRIMARY KEY (`id_tipo_fone`);

--
-- Índices de tabela `usuario_admin`
--
ALTER TABLE `usuario_admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD KEY `fk_usuario_admin_cargo` (`cargo_id`);

--
-- Índices de tabela `usuario_cliente`
--
ALTER TABLE `usuario_cliente`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Índices de tabela `venda`
--
ALTER TABLE `venda`
  ADD PRIMARY KEY (`id_vendas`),
  ADD KEY `fk_venda_cliente` (`cliente_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `avaliacao_produto`
--
ALTER TABLE `avaliacao_produto`
  MODIFY `id_avaliacao` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `bairro`
--
ALTER TABLE `bairro`
  MODIFY `id_bairro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de tabela `cargo`
--
ALTER TABLE `cargo`
  MODIFY `id_cargo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `cidade`
--
ALTER TABLE `cidade`
  MODIFY `id_cidade` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de tabela `comentario`
--
ALTER TABLE `comentario`
  MODIFY `id_comentario` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `compra_fornecedor`
--
ALTER TABLE `compra_fornecedor`
  MODIFY `id_compra` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `continentes`
--
ALTER TABLE `continentes`
  MODIFY `id_continente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `departamento`
--
ALTER TABLE `departamento`
  MODIFY `id_departamento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de tabela `endereco_cliente`
--
ALTER TABLE `endereco_cliente`
  MODIFY `id_endereco` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de tabela `envios`
--
ALTER TABLE `envios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de tabela `estado`
--
ALTER TABLE `estado`
  MODIFY `id_estado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de tabela `estoque`
--
ALTER TABLE `estoque`
  MODIFY `id_estoque` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- AUTO_INCREMENT de tabela `forma_pagamento`
--
ALTER TABLE `forma_pagamento`
  MODIFY `id_forma_pagamento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `fornecedor`
--
ALTER TABLE `fornecedor`
  MODIFY `id_fornecedor` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `funcionario`
--
ALTER TABLE `funcionario`
  MODIFY `id_funcionario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  MODIFY `id_itens_venda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `log_sistema`
--
ALTER TABLE `log_sistema`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `marca`
--
ALTER TABLE `marca`
  MODIFY `id_marca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT de tabela `movimentacao_estoque`
--
ALTER TABLE `movimentacao_estoque`
  MODIFY `id_movimentacao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT de tabela `pais`
--
ALTER TABLE `pais`
  MODIFY `id_paises` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `permissao`
--
ALTER TABLE `permissao`
  MODIFY `id_permissao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT de tabela `produto`
--
ALTER TABLE `produto`
  MODIFY `id_produto` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `telefone_cliente`
--
ALTER TABLE `telefone_cliente`
  MODIFY `id_telefone` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de tabela `tipo_fone`
--
ALTER TABLE `tipo_fone`
  MODIFY `id_tipo_fone` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `usuario_admin`
--
ALTER TABLE `usuario_admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de tabela `usuario_cliente`
--
ALTER TABLE `usuario_cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de tabela `venda`
--
ALTER TABLE `venda`
  MODIFY `id_vendas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `avaliacao_produto`
--
ALTER TABLE `avaliacao_produto`
  ADD CONSTRAINT `fk_aval_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `usuario_cliente` (`id_cliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_aval_produto` FOREIGN KEY (`produto_id`) REFERENCES `estoque` (`id_estoque`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `bairro`
--
ALTER TABLE `bairro`
  ADD CONSTRAINT `fk_bairro` FOREIGN KEY (`cidade_id`) REFERENCES `cidade` (`id_cidade`);

--
-- Restrições para tabelas `cargo`
--
ALTER TABLE `cargo`
  ADD CONSTRAINT `fk_cargo_departamento` FOREIGN KEY (`departamento_id`) REFERENCES `departamento` (`id_departamento`);

--
-- Restrições para tabelas `cargo_permissao`
--
ALTER TABLE `cargo_permissao`
  ADD CONSTRAINT `fk_cp_cargo` FOREIGN KEY (`cargo_id`) REFERENCES `cargo` (`id_cargo`),
  ADD CONSTRAINT `fk_cp_permissao` FOREIGN KEY (`permissao_id`) REFERENCES `permissao` (`id_permissao`);

--
-- Restrições para tabelas `cidade`
--
ALTER TABLE `cidade`
  ADD CONSTRAINT `fk_cidade` FOREIGN KEY (`estado_id`) REFERENCES `estado` (`id_estado`);

--
-- Restrições para tabelas `comentario`
--
ALTER TABLE `comentario`
  ADD CONSTRAINT `fk_coment_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `usuario_cliente` (`id_cliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_coment_estoque` FOREIGN KEY (`estoque_id`) REFERENCES `estoque` (`id_estoque`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `compra_fornecedor`
--
ALTER TABLE `compra_fornecedor`
  ADD CONSTRAINT `fk_cf_estoque` FOREIGN KEY (`estoque_id`) REFERENCES `estoque` (`id_estoque`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cf_fornecedor` FOREIGN KEY (`fornecedor_id`) REFERENCES `fornecedor` (`id_fornecedor`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `endereco_cliente`
--
ALTER TABLE `endereco_cliente`
  ADD CONSTRAINT `fk_end_bairro` FOREIGN KEY (`bairro_id`) REFERENCES `bairro` (`id_bairro`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_end_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `usuario_cliente` (`id_cliente`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `estado`
--
ALTER TABLE `estado`
  ADD CONSTRAINT `fk_estado` FOREIGN KEY (`pais_id`) REFERENCES `pais` (`id_paises`);

--
-- Restrições para tabelas `estoque`
--
ALTER TABLE `estoque`
  ADD CONSTRAINT `fk_estoque_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categoria` (`id_categoria`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_estoque_marca` FOREIGN KEY (`marca_id`) REFERENCES `marca` (`id_marca`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `funcionario`
--
ALTER TABLE `funcionario`
  ADD CONSTRAINT `fk_funcionario_cargo` FOREIGN KEY (`cargo_id`) REFERENCES `cargo` (`id_cargo`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD CONSTRAINT `fk_itens_venda_produto` FOREIGN KEY (`produto_id`) REFERENCES `estoque` (`id_estoque`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_itens_venda_venda` FOREIGN KEY (`venda_id`) REFERENCES `venda` (`id_vendas`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `movimentacao_estoque`
--
ALTER TABLE `movimentacao_estoque`
  ADD CONSTRAINT `fk_mov_estoque` FOREIGN KEY (`estoque_id`) REFERENCES `estoque` (`id_estoque`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `pais`
--
ALTER TABLE `pais`
  ADD CONSTRAINT `fk_pais` FOREIGN KEY (`continente_id`) REFERENCES `continentes` (`id_continente`);

--
-- Restrições para tabelas `produto`
--
ALTER TABLE `produto`
  ADD CONSTRAINT `produto_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categoria` (`id_categoria`),
  ADD CONSTRAINT `produto_ibfk_2` FOREIGN KEY (`marca_id`) REFERENCES `marca` (`id_marca`);

--
-- Restrições para tabelas `telefone_cliente`
--
ALTER TABLE `telefone_cliente`
  ADD CONSTRAINT `fk_tel_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `usuario_cliente` (`id_cliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tel_tipo` FOREIGN KEY (`tipo_fone_id`) REFERENCES `tipo_fone` (`id_tipo_fone`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `usuario_admin`
--
ALTER TABLE `usuario_admin`
  ADD CONSTRAINT `fk_usuario_admin_cargo` FOREIGN KEY (`cargo_id`) REFERENCES `cargo` (`id_cargo`);

--
-- Restrições para tabelas `venda`
--
ALTER TABLE `venda`
  ADD CONSTRAINT `fk_venda_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `usuario_cliente` (`id_cliente`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
