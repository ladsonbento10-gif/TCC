-- atualizacao_final.sql - rode no phpMyAdmin (aba SQL, banco mercado_tcc) se você JÁ importou o banco antes.
-- Pode rodar mais de uma vez: INSERT IGNORE não duplica.

INSERT IGNORE INTO `cargo` (`id_cargo`, `nome`, `departamento_id`) VALUES
(17,'Subgerente',1),(18,'Coordenador de Loja',1),(19,'Auxiliar Financeiro',6),(20,'Analista de RH',7),
(21,'Padeiro',2),(22,'Açougueiro',2),(23,'Fiscal de Prevenção de Perdas',5),(24,'Motorista de Entregas',8),
(25,'Entregador',8),(26,'Auxiliar de Atendimento ao Cliente',8);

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

-- chave PIX da loja
INSERT INTO `configuracao` (`chave`, `valor`) VALUES ('pix_chave','+5548991365512') ON DUPLICATE KEY UPDATE `valor` = '+5548991365512';
