-- inicio do script que cria o banco smart_market, tabelas, insere dados nas tabelas
-- Script gerado automaticamente banco e tabelas
-- revisao 05/11/25
-- insercao novos campos no script 
-- dados do arquivo .env do ambiente
-- DB_HOST=localhost
-- DB_USER=root
-- DB_PASSWORD=VpG38#404
-- DB_NAME=Smart_Market
-- SECRET_KEY=SmartMarketSecreta123

-- cria o banco smart_market caso não existir
CREATE DATABASE IF NOT EXISTS smart_market;
USE smart_market; -- abre o banco de dados 
--
-- criação das tabelas do banco smart_market

-- cria tabela de usuarios 
CREATE TABLE usuarios (
  usuario varchar(50) NOT NULL,
  senha varchar(255) NOT NULL, -- trocado para gravar senhas criptografadas
  nivel varchar(20) NOT NULL DEFAULT 'caixa' , -- Niveis: ENUM('admin','gerente','caixa','cliente') DEFAULT 'caixa',
  PRIMARY KEY (usuario)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- 
-- cria tabela de produtos 
CREATE TABLE produtos (
  codigo varchar(20) NOT NULL,
  nome varchar(100) DEFAULT NULL, -- nome do produto
  categoria VARCHAR(100), -- categorias do produto: Açúcares e Doces, Bebidas, Bebidas Quentes, Carnes, Carvão e Churrasco, Diversos, Farinhas e Grãos, Frios e Embutidos, Grãos e Cereais,  Higiene Pessoal,  Hortifruti,  Laticínios,  Limpeza Doméstica,  Massas,Óleos e Condimentos,Padaria, Papelaria e Utilidades, Sorvetes e Sobremesas, Temperos e Condimentos, Pescados
  preco_custo decimal(10,2) DEFAULT NULL,
  preco_venda decimal(10,2) DEFAULT NULL,
  estoque int(11) DEFAULT NULL,
  unidade varchar(20) DEFAULT NULL,
  imagem_url varchar(255) DEFAULT NULL,
  PRIMARY KEY (codigo)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- 
-- cria tabela de vendas
CREATE TABLE  vendas (
  id int(11) NOT NULL AUTO_INCREMENT,
  usuario varchar(50), -- nome do usuario vem da tabela de usuarios
  data datetime DEFAULT NULL,
  total decimal(10,2) DEFAULT NULL,
  forma_pagamento varchar(50) DEFAULT NULL,
  status varchar(20) DEFAULT 'finalizada', --status='reserva' se nivel do usuario='cliente' senão é = 'finalizada'
  PRIMARY KEY (id),
  FOREIGN KEY (usuario) REFERENCES usuarios(usuario)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1;

-- 
-- cria tabela de itens(produtos vendidos) de cada venda
CREATE TABLE itens_venda (
  venda_id int(11) DEFAULT NULL,
  produto_codigo varchar(20) DEFAULT NULL,
  quantidade int(11) DEFAULT NULL,
  preco_unitario decimal(10,2) DEFAULT NULL,
  KEY venda_id (venda_id),
  KEY produto_codigo (produto_codigo),
  CONSTRAINT itens_venda_ibfk_3 FOREIGN KEY (venda_id) REFERENCES vendas (id),
  CONSTRAINT itens_venda_ibfk_4 FOREIGN KEY (produto_codigo) REFERENCES produtos (codigo)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;


-- ignore este comentario eh so ideia de exemplo que foi efetivada gravar senha cifrada
--  apenas comentarios para usar depois senha hash
-- ('admin','scrypt:32768:8:1$Yho1ywWT3RhJFM1g$bb3f2172a8326c302a8a4c6244d1092f583703418476d19e84d74c2ab2300f26760efa2a01bc4223a322c94f17860f17e32b91b960ff27046d093a05c336177e','admin'),
-- ('gerente','scrypt:32768:8:1$hUTUrvumEPFf0EzS$6810300beb878a87c929c63c3acd5de84605feefe88c194c058238f3a1330aaf90f7e7a2d0128410e8ba28dd8fa58747455b64800acd4b100f66f18e2e823937','gerente'),
-- ('caixa','scrypt:32768:8:1$idAz7UZlyVkeuLgE$9154e3f9e6950d374b1e1e6ef1b92d3d5458a41c907f02b4bf2f1ec07583a85f521f833d38b8dac530601c69992b791923bc1dba499c39fd5405108180eb33d2','caixa'),
-- ('cliente','scrypt:32768:8:1$idAz7UZlyVkeuLgE$9154e3f9e6950d374b1e1e6ef1b92d3d5458a41c907f02b4bf2f1ec07583a85f521f833d38b8dac530601c69992b791923bc1dba499c39fd5405108180eb33d2','cliente'),

--  popula/povoa as tabelas do banco

--  insere dados na tabela de usuarios 
--INSERT INTO usuarios (usuario, senha, nivel) VALUES
--('admin','senha123','admin'), -- admins
--('george','1600304','admin'),
--('lais','23227029','admin'),
--('natalia','2202055','admin'),
--('grupopi','grupopi123','admin'),
--('luis','23203431','gerente'), -- gerentes
--('master','master123','gerente'),
--('gerente','gerente123','gerente'),
--('caixa1','caixa123','gerente'),
--('estoquista','estoque','gerente'),
--('caixa','senha789','caixa'), -- caixas
--('caixa2','senha456','caixa'),
--('lindona','lindona123','caixa'),
--('cliente','cliente123','cliente'), -- clientes
--('vivo','vivo123','cliente'),
--('rico','rico123','cliente');

/*
-- Query: SELECT * FROM smart_market.usuarios
LIMIT 0, 1000

-- Date: 2025-11-05 20:57
*/
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('abc','pbkdf2:sha256:260000$NPImcMKTee9ofSCh$04293a7277e70e532ac7b618d8ab1e08f32cf7b3a5c83b482b64f27fdc2efcc0','caixa');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('admin','pbkdf2:sha256:260000$DICKuo7iQ9Qfo9sQ$065ac22a03311e331b3485bcb94819c841b1e78a09fdde263dc3a5538ad4f06c','admin');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('administrador','pbkdf2:sha256:260000$8J2f0a2dhT9PO75l$3b43f6c7a3a0206d8c6239b07524319fa919e5fb42f5ed822d0156cfab76d076','admin');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('ALEXANDRE DE MORAES','pbkdf2:sha256:260000$JgnHaIFact7IJ0xD$195881205cddce495b56b137bf265dd8a637913d681230c45edc0050639ad4c7','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('Bill Gates','pbkdf2:sha256:260000$amegt5oyp9R7xJwE$a96795e8164a42bf1f257a99143f6717f411c2b2caa9c0781689c14f426a1262','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('caixa','pbkdf2:sha256:260000$tWiQGtXoi0MJmBQn$02a24415004f15f37d72117ce1fc080f0bfc64ef8c6684b4dbc074c89cbe0f5c','caixa');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('caixa1','pbkdf2:sha256:260000$sA5VprtVYQHAGRsM$69cec511af881214c2381ea2718acf2721c3c8d9c60ebbc5c25c5a2476effe78','caixa');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('caixa2','pbkdf2:sha256:260000$vYujYeoFpon3tVRN$16106c432509755ff751a754447fcf3f3d3bf018fac9ad757855d235195fa313','caixa');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('cliente','pbkdf2:sha256:260000$F2tQCLK8FkC20RZ3$408daff939d77a67ea1582e9b1ffb53776c819066f04a4d2826122e63512d79f','caixa');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('cliente bom','pbkdf2:sha256:260000$sKseRPV7DXDM4JQ5$1641fb0202360ef5b4820a8ca292cdd96ecdf7c9406c5193eefaed96c2786a67','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('DONA','pbkdf2:sha256:260000$a1PNB81LY2wo0HV1$9fdcc97ddb2336135eae0446ed0dfc5e2f4e8d964e5d937ce2db615a401f0b17','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('estoquista','pbkdf2:sha256:260000$JQFv5B2wHx82e6KV$3f127ad9f971728c83d42538436b3c330b79cc330f9fbc543866d62616bb667f','gerente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('eu','pbkdf2:sha256:260000$JjcmVtNDHCUkpBq4$d2af04d1419867170dc6299badf49d1d4e8ffd05798ae9a0522082dcb98e0749','admin');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('george','pbkdf2:sha256:260000$nI7MYwctBKANzx1p$737aee155d7aa5110f52a9cf91a84d61149e2afed1c439beb1187b03cdb82869','admin');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('george ferreira da silva','pbkdf2:sha256:260000$1s2NboJLTpax1Ype$439d0e8a36d2bb85afde0d5a6311f014ece86521eee4efc5e1ac53ac3e7a3cd4','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('gerente','pbkdf2:sha256:260000$0aggQ7BEm0v9PumQ$6ba3a5d20953c46a00295316b8a8e909e8adc4b398d11a8218d8d5aaaadcb77f','gerente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('grupopi','pbkdf2:sha256:260000$4PqhebIJZNRQ0Y6i$391aaa7db1cbbdd8cd279527f4f8b3811a8878dd347b01e1ad951c4c590b4087','admin');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('Herzog','pbkdf2:sha256:260000$Q2gFHZXbNlYFvhxi$207ed776aa8024e2502605ab60966c068ec09fce7ce71184f4e5a549bff204ad','gerente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('hibrido','pbkdf2:sha256:260000$v7qVThvdEs3Mt0RN$a5794eeaeb368f6411138ac7cd54997e622bcf7468c023d41d6582073b157dc0','admin');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('joas da silva','pbkdf2:sha256:260000$5t5w0DHzYall0lOO$ea692bf38d0d4679f24f5a14219f3f8425e81df12b147d1d430de5f6ed2ad3ec','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('lais','pbkdf2:sha256:260000$gObSpgVrekwgHxmI$957e9d07efcd3afd936094347d9b3abe1d240b6ce215743d9e1bf78e5094f59e','admin');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('lindona','pbkdf2:sha256:260000$XLZTdiOVwT0uE1Es$48ce13671c74916b315a43ca50567bddf8dcf2aefe496158b67cd5934dd137c4','caixa');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('luis','pbkdf2:sha256:260000$nBho7ztZ6Gq72keA$2b805e5d356653c7aad1125246c99f23e8d0657ca1e8acf19b3dd92c6b72ff82','gerente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('maria','pbkdf2:sha256:260000$pZ70iNySixlkXWMy$dd7005fe7742ce2dcd918d764741886b386eed92ff801ecca5626c7aae87b86f','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('Mario Costella','pbkdf2:sha256:260000$NHOslfpEtYhEiOiP$c798a1907580a5a3561cb32d0e87c203e6c9e1ee57cd50e0b1901ccf4b4b0ba5','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('master','pbkdf2:sha256:260000$wXZBepQurFCSzFbk$8e0322a5a618d1306ef60becf2d0b95c37bf4680574251016557a00a30c17c50','gerente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('matrix','pbkdf2:sha256:260000$OXbhwIXWDF548Whx$7296b8972c26863da265178cebea4a7c39468c2b4a973bbab0a00ef43476c0e4','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('natalia','pbkdf2:sha256:260000$dKGRrDf6ElU0lh1X$d226e31b3c3f04ed52d662aeaf971092ddae414a0730b630eb04e1801425a8c2','admin');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('pedro','pbkdf2:sha256:260000$wTL9ZXzfFCc6dgu7$ecc24e6afc9e62e266a531b0201a9e6ff0b97c02c7a68023d4e919df8da53e16','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('Ratinho','pbkdf2:sha256:260000$aR51eRwp6vSOodwX$985d08a27b91ab8003ca3da38235c3a895dd6895f7915073dc862801272b9037','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('rico','pbkdf2:sha256:260000$dttYl2L01j4UwseP$cf705591044b8109284c20913140ec85922c4fc0ceb76bcc55f3e96f279b1f5a','gerente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('Trump','pbkdf2:sha256:260000$Q0Ro78zPFlgk9JUp$5ca0b38150785ce39172752095d078152f86fff204a7f1ade10b24548aac3b95','cliente');
INSERT INTO `usuarios` (`usuario`,`senha`,`nivel`) VALUES ('vivo','pbkdf2:sha256:260000$pV2IHZYlylm6TUGd$5fb65c0995029fd4232d57000e5f874f0f0ed5f2953558660ffaf21df53d83fe','cliente');


-- 
--  insere dados na tabela de produtos (mercadorias do minimercado)
/*
-- Query: SELECT * FROM smart_market.produtos
LIMIT 0, 1000

-- Date: 2025-11-05 21:00
*/
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('1001','Arroz 5 kg','Grãos e Cereais',18.50,25.99,20,'kg','Arroz_5kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('1002','Feijão 1 kg','Grãos e Cereais',7.00,9.99,198,'kg','Feijao_1kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('1003','Óleo de Soja 900 ml','Óleos e Condimentos',8.00,12.50,73,'ml','Oleo_de_Soja_900ml.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('1004','Açúcar 5kg','Açúcares e Doces',12.00,17.99,103,'kg','Acucar_5kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('1005','Sal Cisne 1 kg','Temperos e Condimentos',2.50,4.50,281,'kg','Sal_1kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('15','coca cola 2 lt','Bebidas',12.00,14.00,115,'Lt','coca_cola_2ts.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('2001','Leite UHT 1L','Laticínios',4.00,6.50,176,'l','Leite_UHT_1L.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('2002','Café Torrado 500 g','Bebidas Quentes',9.50,14.99,127,'g','Cafe_Torrado_500g.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('2003','Manteiga 200 g','Laticínios',6.00,8.90,57,'g','Manteiga_200g.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('21','coca cola retornavel','Bebidas',12.00,13.00,93,'Lt','coca_cola_retornavel.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('22','creme dental colgate','Higiene Pessoal',8.00,9.00,4,'gr','creme_dental_colgate.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('23','bandeja ovos 30 Unidades','Hortifruti',10.00,19.00,28,'Un','bandeija_ovos_30_Un.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('24','carvao vegetal ativado 5 kg','Carvão e Churrasco',20.00,28.00,10,'kg','carvao_vegetal_ativado_5kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('25','picanha fatiada 1 kg','Carnes',29.00,36.00,22,'kg','picanha_fatiada_1_kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('26','picanha fatiada friboi 1 pc','Carnes',29.00,31.00,28,'Pc','picanha_fatiada_friboi_1_pc.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('30','sorvete kibon 2 lt','Sorvetes e Sobremesas',13.00,19.00,9,'lt','sorvete_kibon_2t.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('3001','Detergente Líquido 500 ml','Limpeza Doméstica',2.00,3.75,47,'ml','Detergente_Liquido_500ml.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('3002','Papel Higiênico (Rolos)','Higiene Pessoal',5.50,8.75,294,'rolos','Papel_Higienico_4_rolos.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('31','amaciante ype 2 lts','Limpeza Doméstica',8.00,10.00,47,'Lt','amaciante_2lt_ype.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('32','sabao omo em po','Limpeza Doméstica',7.00,10.00,21,'Gr','sabao_em_po_omo.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('33','pao frances kg','Padaria',6.00,7.00,4993,'kg','pao_frances_kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('34','iogourte danone 2 lts','Laticínios',11.00,14.00,26,'Lt','iogourte_danone.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('35','banana nanica 1 kg','Hortifruti',6.00,8.00,92,'Kg','banana_nanica_1kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('36','suco del vale uva 1,5 lt','Bebidas',12.00,15.00,18,'Lt','suco_del_vale_uva.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('37','tabua combo de frios frescos 1 kg','Frios e Embutidos',22.00,27.00,20,'Kg','combo_frios_queijo_prejunto_mortadela_peitoperu_salame_promocao_1kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('38','salsicha hot dog sadia 900 gr','Frios e Embutidos',8.00,10.00,14,'gr','salsicha_hotdog_sadia.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('39','file peito sadia pct','Carnes',9.00,12.00,14,'pct','file_peito_sadia.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('40','file peito frango 1 kg','Carnes',11.00,13.00,12,'Kg','file_peito_frango.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('4001','Macarrão 1 kg','Massas',3.00,5.50,206,'kg','Macarrao_1kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('4002','Farinha de Trigo 1 kg','Farinhas e Grãos',4.50,7.00,181,'kg','Farinha_de_Trigo_1kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('4003','Detox Emagrecedor 2 sabores 2 Lt','Bebidas',15.00,17.00,20,'1 Lt','Detox Emagrecedor 2 sabores.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('41','frango congelado aurora 1kg','Carnes',12.00,16.00,25,'kg','frango_congelado_aurora.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('42','frango passarinho 1 kg','Carnes',10.00,12.00,14,'kg','frango_passarinho.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('43','frango inteiro 1 kg','Carnes',10.00,13.00,15,'Kg','frango_1kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('6000','margarina qualy 250 mg','Laticínios',5.00,6.00,15,'UN','margarina_qualy_250mg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('666','Tilapia 1 Kg','Pescados',15.00,20.00,8,'Kg','Tilapia 1Kg.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('8898','cenoura kg','Hortifruti',8.00,9.00,21,'kg','Cenoura.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('987','cola de tecidos','Papelaria e Utilidades',5.00,7.00,29,'UN','Cola_de_Tecidos.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('988','Tilapia Sadia 1Kg','Pescados',11.00,22.00,20,'PC','File Tilapia 1Kg Sadia.jpg');
INSERT INTO `produtos` (`codigo`,`nome`,`categoria`,`preco_custo`,`preco_venda`,`estoque`,`unidade`,`imagem_url`) VALUES ('989','laranja pera 1 kg','Hortifruti',12.00,14.00,38,'kg','Laranja_pera_kg.jpg');

--INSERT INTO produtos (codigo,nome,categoria,preco_custo,preco_venda,estoque,unidade,imagem_url) VALUES
--('1001','Arroz 5 kg','perecivel',18.5,25.99,42,'kg','Arroz_5kg.jpg'),
--('1002','Feijão 1 kg','perecivel',7.0,9.99,117,'kg','Feijao_1kg.jpg'),
--('1003','Óleo de Soja 900 ml','não perecivel',8.0,12.5,185,'ml','Oleo_de_Soja_900ml.jpg'),
--('1004','Açúcar 5 kg','perecivel',12.0,17.99,115,'kg','Acucar_5kg.jpg'),
--('1005','Sal Cisne 1 kg','perecivel',2.5,4.5,288,'kg','Sal_1kg.jpg'),
--('15','coca cola 2 lt','perecivel',12.0,14.0,98,'Lt','coca_cola_2ts.jpg'),
--('2001','Leite UHT 1L','perecivel',4.0,6.5,219,'l','Leite_UHT_1L.jpg'),
--('2002','Café Torrado 500 g','perecivel',9.5,14.99,141,'g','Cafe_Torrado_500g.jpg'),
--('2003','Manteiga 200 g','perecivel',6.0,8.9,80,'g','Manteiga_200g.jpg'),
--('21','coca cola retornavel','perecivel',12.0,13.0,98,'Lt','coca_cola_retornavel.jpg'),
--('22','creme dental colgate','não perecivel',8.0,9.0,18,'gr','creme_dental_colgate.jpg'),
--('23','bandeja ovos 30 Unidades','perecivel',10.0,19.0,48,'Un','bandeija_ovos_30_Un.jpg'),
--('24','carvao vegetal ativado 5 kg','não perecivel',20.0,28.0,28,'kg','carvao_vegetal_ativado_5kg.jpg'),
--('25','picanha fatiada 1 kg','perecivel',29.0,36.0,18,'kg','picanha_fatiada_1_kg.jpg'),
--('26','picanha fatiada friboi 1 pc','perecivel',29.0,31.0,20,'Pc','picanha_fatiada_friboi_1_pc.jpg'),
--('30','sorvete kibon 2 lt','perecivel',13.0,19.0,19,'lt','sorvete_kibon_2t.jpg'),
--('3001','Detergente Líquido 500 ml','perecivel',2.0,3.75,380,'ml','Detergente_Liquido_500ml.jpg'),
--('3002','Papel Higiênico (Rolos)','não perecivel',5.5,8.75,316,'rolos','Papel_Higienico_4_rolos.jpg'),
--('31','amaciante ype 2 lts','não perecivel',8.0,10.0,29,'Lt','amaciante_2lt_ype.jpg'),
--('32','sabao omo em po','não perecivel',7.0,10.0,14,'Gr','sabao_em_po_omo.jpg'),
--('33','pao frances kg','perecivel',6.0,7.0,4999,'kg','pao_frances_kg.jpg'),
--('34','iogourte danone 2 lts','perecivel',11.0,14.0,12,'Lt','iogourte_danone.jpg'),
--('35','banana nanica 1 kg','perecivel',6.0,8.0,99,'Kg','banana_nanica_1kg.jpg'),
--('36','suco del vale uva 1,5 lt','perecivel',12.0,15.0,24,'Lt','suco_del_vale_uva.jpg'),
--('37','bandejao de combo frios frescos queijos prejunto mortadela peito de peru salame 1 kg','perecivel',22.0,27.0,29,'Kg','combo_frios_queijo_prejunto_mortadela_peitoperu_salame_promocao_1kg.jpg'),
--('38','salsicha hot dog sadia 900 gr','perecivel',8.0,10.0,19,'gr','salsicha_hotdog_sadia.jpg'),
--('39','file peito sadia pct','perecivel',9.0,12.0,19,'pct','file_peito_sadia.jpg'),
--('40','file peito frango 1 kg','perecivel',11.0,13.0,18,'Kg','file_peito_frango.jpg'),
--('4001','Macarrão 1 kg','perecivel',3.0,5.5,212,'kg','Macarrao_1kg.jpg'),
--('4002','Farinha de Trigo 1 kg','perecivel',4.5,7.0,182,'kg','Farinha_de_Trigo_1kg.jpg'),
--('4003','cola panos de tecidos','não perecivel',5.0,7.0,26,'UN','Cola_de_Tecidos.jpg'),
--('41','frango congelado aurora 1 kg','perecivel',12.0,16.0,20,'kg','frango_congelado_aurora.jpg'),
--('42','frango passarinho 1 kg','perecivel',10.0,12.0,19,'kg','frango_passarinho.jpg'),
--('43','frango inteiro 1 kg','perecivel',10.0,13.0,19,'Kg','frango_1kg.jpg'),
--('6000','margarina qualy 250 mg','perecivel',5.0,6.0,1,'UN','margarina_qualy_250mg.jpg'),
--('8898','cenoura kg','perecivel',8.0,9.0,25,'kg','Cenoura.jpg'),
--('987','cola de tecidos','não perecivel',5.0,7.0,27,'UN','Cola_de_Tecidos.jpg'),
--('988','mexidao testa','não perecivel',1.0,2.0,2,'PC','Cola_de_Tecidos.jpg'),
--('989','laranja pera 1 kg','perecivel',12.0,14.0,45,'kg','Laranja_pera_kg.jpg');


-- 
--  insere dados na tabela de vendas efetuadas (vendas feitas ou no caixa ou no cliente)
/*
-- Query: SELECT * FROM smart_market.vendas
LIMIT 0, 1000

-- Date: 2025-11-05 21:02
*/
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (1,'caixa','2025-10-28 14:07:26',51.98,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (2,'caixa','2025-10-28 14:08:13',35.98,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (3,'cliente','2025-10-28 14:10:15',91.97,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (4,'caixa','2025-10-28 14:33:54',27.50,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (5,'cliente','2025-10-28 14:37:43',53.98,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (6,'cliente','2025-10-28 14:41:03',50.59,'PIX','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (7,'cliente','2025-10-28 15:06:25',61.97,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (8,'caixa','2025-10-28 15:09:46',51.98,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (9,'caixa','2025-10-28 15:31:43',57.98,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (10,'cliente','2025-10-28 16:00:37',73.48,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (11,'vivo','2025-10-28 16:02:54',162.47,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (12,'rico','2025-10-28 16:13:05',408.94,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (13,'caixa','2025-10-28 16:15:59',7.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (14,'vivo','2025-10-28 16:33:04',103.21,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (15,'caixa','2025-10-28 16:35:49',6.00,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (16,'caixa','2025-10-28 17:51:27',2.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (17,'caixa','2025-10-28 19:58:59',7.00,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (18,'caixa','2025-10-29 01:08:24',32.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (19,'caixa','2025-10-29 01:28:34',20.49,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (20,'caixa','2025-10-29 01:47:01',62.50,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (21,'caixa','2025-10-29 01:49:09',7.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (22,'caixa','2025-10-29 02:13:20',33.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (23,'caixa','2025-10-29 02:14:02',68.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (24,'caixa','2025-10-29 02:15:30',54.50,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (26,'rico','2025-10-29 04:02:48',491.36,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (27,'vivo','2025-10-30 04:27:54',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (28,'vivo','2025-10-30 04:30:48',31.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (29,'vivo','2025-10-30 16:11:11',54.00,'PIX','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (30,'vivo','2025-10-30 16:13:55',91.49,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (31,'vivo','2025-10-30 19:09:03',72.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (32,'vivo','2025-10-30 21:22:06',88.24,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (33,'vivo','2025-10-30 22:05:17',57.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (34,'vivo','2025-10-30 23:13:01',90.23,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (35,'vivo','2025-10-30 23:15:10',116.90,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (36,'vivo','2025-10-30 23:18:41',85.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (37,'vivo','2025-10-30 23:22:05',155.94,'PIX','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (38,'vivo','2025-10-30 23:25:55',44.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (39,'vivo','2025-10-30 23:32:25',161.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (40,'vivo','2025-10-30 23:35:17',52.90,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (41,'vivo','2025-10-30 23:37:31',16.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (42,'caixa','2025-10-31 03:06:11',43.98,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (43,'caixa','2025-10-31 03:54:46',9.99,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (44,'vivo','2025-10-31 04:02:26',78.39,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (45,'vivo','2025-10-31 04:16:03',87.98,'Dinheiro','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (46,'vivo','2025-10-31 04:23:08',64.49,'Dinheiro','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (47,'vivo','2025-10-31 19:20:26',507.36,'Dinheiro','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (48,'caixa','2025-10-31 19:23:57',38.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (49,'caixa','2025-10-31 20:34:35',62.87,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (50,'caixa','2025-10-31 20:42:33',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (51,'vivo','2025-10-31 20:44:04',87.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (52,'vivo','2025-10-31 20:47:48',108.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (53,'vivo','2025-10-31 21:11:19',43.49,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (54,'caixa','2025-10-31 21:16:00',64.39,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (55,'vivo','2025-10-31 21:24:20',63.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (56,'caixa','2025-10-31 21:25:32',41.39,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (57,'vivo','2025-10-31 21:45:11',59.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (58,'vivo','2025-10-31 22:05:18',285.89,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (59,'vivo','2025-10-31 22:05:35',42.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (60,'caixa','2025-10-31 22:08:45',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (61,'caixa','2025-10-31 22:09:27',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (62,'caixa','2025-10-31 22:10:45',122.72,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (63,'caixa','2025-10-31 22:13:09',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (64,'vivo','2025-10-31 22:42:26',56.99,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (65,'vivo','2025-10-31 22:42:44',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (66,'vivo','2025-10-31 22:42:53',28.00,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (67,'vivo','2025-10-31 22:43:03',19.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (68,'caixa','2025-10-31 22:43:38',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (69,'caixa','2025-10-31 22:53:03',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (70,'caixa','2025-10-31 22:53:37',36.90,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (71,'caixa','2025-11-01 00:34:51',25.99,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (72,'vivo','2025-11-01 00:36:20',92.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (73,'vivo','2025-11-01 00:37:37',108.64,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (74,'caixa','2025-11-01 01:01:38',107.98,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (75,'vivo','2025-11-01 01:47:03',100.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (76,'caixa','2025-11-01 01:48:46',58.89,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (77,'caixa','2025-11-01 01:49:13',38.50,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (78,'caixa','2025-11-01 01:49:56',38.49,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (79,'caixa','2025-11-01 01:50:42',34.40,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (80,'vivo','2025-11-01 01:51:24',44.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (81,'vivo','2025-11-01 01:51:36',44.90,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (82,'vivo','2025-11-01 01:51:48',23.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (83,'vivo','2025-11-01 01:52:14',123.90,'Pix','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (84,'vivo','2025-11-01 02:06:23',164.89,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (85,'vivo','2025-11-01 02:06:41',61.74,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (86,'vivo','2025-11-01 02:07:00',67.49,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (87,'vivo','2025-11-01 02:07:27',92.65,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (88,'vivo','2025-11-01 02:07:50',88.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (89,'vivo','2025-11-01 02:08:06',40.49,'Pix','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (90,'caixa','2025-11-01 02:09:08',168.89,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (91,'caixa','2025-11-01 02:09:41',28.00,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (92,'caixa','2025-11-01 02:09:57',31.00,'PIX','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (93,'caixa','2025-11-01 02:10:36',92.50,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (94,'vivo','2025-11-01 02:35:35',60.74,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (95,'vivo','2025-11-01 02:35:41',25.99,'Pix','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (96,'vivo','2025-11-01 02:35:50',19.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (97,'vivo','2025-11-01 02:36:02',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (98,'vivo','2025-11-01 02:36:09',19.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (99,'vivo','2025-11-01 02:36:16',6.50,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (100,'caixa','2025-11-01 02:36:48',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (101,'caixa','2025-11-01 02:37:05',3.75,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (102,'caixa','2025-11-01 02:37:18',19.00,'PIX','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (103,'caixa','2025-11-01 02:37:37',31.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (104,'caixa','2025-11-01 03:05:23',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (105,'caixa','2025-11-01 04:46:00',259.90,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (106,'vivo','2025-11-01 04:47:07',389.85,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (107,'caixa','2025-11-02 00:58:55',159.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (108,'rico','2025-11-02 01:03:05',204.24,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (109,'DONA','2025-11-02 01:08:00',241.09,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (110,'ALEXANDRE DE MORAES','2025-11-02 01:11:28',497.11,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (111,'rico','2025-11-02 01:19:09',487.26,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (112,'rico','2025-11-02 01:20:40',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (113,'rico','2025-11-02 01:30:38',25.99,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (114,'caixa','2025-11-02 01:33:21',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (115,'rico','2025-11-02 01:45:26',29.74,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (116,'rico','2025-11-02 01:55:46',38.74,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (117,'rico','2025-11-02 02:01:55',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (118,'rico','2025-11-02 02:29:46',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (119,'rico','2025-11-02 02:35:33',28.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (120,'rico','2025-11-02 02:39:43',8.75,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (121,'rico','2025-11-02 02:43:30',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (122,'rico','2025-11-02 02:49:14',19.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (123,'caixa','2025-11-02 02:50:10',36.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (124,'DONA','2025-11-02 02:51:17',13.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (125,'DONA','2025-11-02 02:51:29',13.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (126,'DONA','2025-11-02 02:51:36',14.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (127,'ALEXANDRE DE MORAES','2025-11-02 02:52:11',13.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (128,'ALEXANDRE DE MORAES','2025-11-02 02:52:23',8.90,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (129,'ALEXANDRE DE MORAES','2025-11-02 02:52:32',12.50,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (130,'rico','2025-11-02 03:30:28',9.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (131,'DONA','2025-11-02 03:31:16',44.75,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (132,'DONA','2025-11-02 03:31:30',17.99,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (133,'DONA','2025-11-02 03:31:39',12.50,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (134,'ALEXANDRE DE MORAES','2025-11-02 03:32:21',8.75,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (135,'ALEXANDRE DE MORAES','2025-11-02 03:32:29',13.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (136,'ALEXANDRE DE MORAES','2025-11-02 03:32:37',6.50,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (137,'vivo','2025-11-02 03:33:08',19.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (138,'vivo','2025-11-02 03:33:16',9.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (139,'vivo','2025-11-02 03:33:23',8.75,'Pix','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (140,'vivo','2025-11-02 03:47:59',8.90,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (141,'rico','2025-11-02 03:50:22',19.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (142,'caixa','2025-11-02 03:52:42',8.75,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (143,'lindona','2025-11-02 03:54:27',21.50,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (144,'caixa','2025-11-02 04:00:35',8.75,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (145,'caixa','2025-11-03 16:21:30',2318.93,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (146,'caixa','2025-11-03 16:21:36',2318.93,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (147,'caixa','2025-11-03 16:22:21',1368.75,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (148,'caixa','2025-11-03 16:22:48',1190.00,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (149,'caixa','2025-11-03 16:22:52',1190.00,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (150,'caixa','2025-11-03 16:23:28',570.00,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (151,'caixa','2025-11-04 23:21:16',35.98,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (152,'joas da silva','2025-11-05 02:11:00',25.99,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (153,'caixa','2025-11-05 02:13:22',56.50,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (154,'abc','2025-11-05 04:50:11',25.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (155,'Bill Gates','2025-11-05 04:52:33',47.64,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (156,'caixa','2025-11-05 04:56:59',213.47,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (157,'george ferreira da silva','2025-11-05 13:40:28',25.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (158,'george ferreira da silva','2025-11-05 13:40:41',25.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (159,'caixa','2025-11-05 13:41:54',63.99,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (160,'Ratinho','2025-11-05 19:50:41',69.99,'À Vista','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (161,'lindona','2025-11-05 19:54:03',50.00,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (162,'vivo','2025-11-05 20:31:24',110.47,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (163,'caixa','2025-11-05 20:39:59',3.75,'Cartão de Crédito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (164,'caixa','2025-11-05 20:40:36',13.00,'Cartão de Débito','finalizada');
INSERT INTO `vendas` (`id`,`usuario`,`data`,`total`,`forma_pagamento`,`status`) VALUES (165,'Trump','2025-11-05 20:42:19',8.75,'Pix','finalizada');

--INSERT INTO vendas (id,data,usuario,total,forma_pagamento,status) VALUES
--(1,'2025-10-28 14:07:26','caixa',51.98,'Cartão de Crédito','finalizada'),
--(2,'2025-10-28 14:08:13','caixa',35.98,'Cartão de Crédito','finalizada'),
--(3,'2025-10-28 14:10:15','cliente',91.97,'Cartão de Crédito','finalizada'),
--(4,'2025-10-28 14:33:54','caixa',27.5,'À Vista','finalizada'),
--(5,'2025-10-28 14:37:43','cliente',53.98,'Cartão de Crédito','finalizada'),
--(6,'2025-10-28 14:41:03','cliente',50.59,'PIX','finalizada'),
--(7,'2025-10-28 15:06:25','cliente',61.97,'Cartão de Crédito','finalizada'),
--(8,'2025-10-28 15:09:46','caixa',51.98,'Cartão de Crédito','finalizada'),
--(9,'2025-10-28 15:31:43','caixa',57.98,'À Vista','finalizada'),
--(10,'2025-10-28 16:00:37','cliente',73.48,'Cartão de Crédito','finalizada'),
--(11,'2025-10-28 16:02:54','vivo',162.47,'Cartão de Crédito','finalizada'),
--(12,'2025-10-28 16:13:05','rico',408.94,'Cartão de Débito','finalizada'),
--(13,'2025-10-28 16:15:59','caixa',7.0,'À Vista','finalizada'),
--(14,'2025-10-28 16:33:04','vivo',103.21,'Cartão de Crédito','finalizada'),
--(15,'2025-10-28 16:35:49','caixa',6.0,'Cartão de Débito','finalizada'),
--(16,'2025-10-28 17:51:27','caixa',2.0,'Cartão de Crédito','finalizada'),
--(17,'2025-10-28 19:58:59','caixa',7.0,'Cartão de Débito','finalizada'),
--(18,'2025-10-29 01:08:24','caixa',32.99,'Cartão de Crédito','finalizada'),
--(19,'2025-10-29 01:28:34','caixa',20.49,'À Vista','finalizada'),
--(20,'2025-10-29 01:47:01','caixa',62.5,'Cartão de Débito','finalizada'),
--(21,'2025-10-29 01:49:09','caixa',7.0,'Cartão de Crédito','finalizada'),
--(22,'2025-10-29 02:13:20','caixa',33.0,'À Vista','finalizada'),
--(23,'2025-10-29 02:14:02','caixa',68.0,'Cartão de Crédito','finalizada'),
--(24,'2025-10-29 02:15:30','caixa',54.5,'À Vista','finalizada'),
--(26,'2025-10-29 04:02:48','rico',491.36,'Cartão de Crédito','finalizada');


-- 
--  insere dados na tabela de itens_vendas ( produtos das vendas inseridos feitas ou no caixa ou no cliente))
/*
-- Query: SELECT * FROM smart_market.itens_venda
LIMIT 0, 1000

-- Date: 2025-11-05 21:06
*/
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (1,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (1,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (2,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (2,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (3,'989',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (3,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (3,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (3,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (4,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (4,'989',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (4,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (4,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (5,'988',1,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (5,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (5,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (6,'2003',2,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (6,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (6,'2003',2,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (7,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (7,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (7,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (8,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (8,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (9,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (9,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (9,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (10,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (10,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (10,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (10,'4003',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (10,'8898',2,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (11,'3002',6,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (11,'2002',3,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (11,'2001',10,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'1001',3,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'1002',5,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'1003',2,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'2001',5,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'2002',2,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'2003',2,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'3001',3,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'3002',10,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'4001',1,5.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'4003',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'6000',2,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'8898',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (12,'989',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (13,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (14,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (15,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (16,'988',1,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (17,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (18,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (18,'987',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (19,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (19,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (19,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (20,'1003',5,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (21,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (22,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (22,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (23,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (23,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (23,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (24,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (24,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (24,'4001',1,5.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'31',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'32',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'33',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'34',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'35',1,8.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'36',1,15.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'37',1,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'38',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'39',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'40',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'4001',1,5.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'4003',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'42',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'43',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'8898',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'987',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'988',1,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (26,'989',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (27,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (28,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (29,'37',2,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (30,'38',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (30,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (30,'36',1,15.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (30,'42',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (30,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (30,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (30,'34',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (31,'22',8,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (32,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (32,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (32,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (32,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (32,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (32,'40',2,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (32,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (33,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (33,'41',2,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (34,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (34,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (34,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (34,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (34,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (35,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (35,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (35,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (35,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (35,'43',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (36,'22',9,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (36,'988',2,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (37,'1001',6,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (38,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (38,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'37',1,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'42',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'33',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'2001',5,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'8898',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (39,'4001',2,5.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (40,'988',3,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (40,'989',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (40,'35',1,8.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (40,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (40,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (41,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (41,'988',5,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (42,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (42,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (43,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (44,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (44,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (44,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (44,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (45,'1001',2,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (45,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (46,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (46,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (46,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (46,'4003',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (46,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'31',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'32',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'33',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'34',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'35',1,8.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'36',1,15.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'37',1,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'38',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'39',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'40',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'4001',1,5.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'4003',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'42',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'43',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'8898',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'987',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'988',1,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (47,'989',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (48,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (48,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (48,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (49,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (49,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (49,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (49,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (50,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (51,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (51,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (51,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (51,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (51,'4003',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (51,'37',1,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (52,'26',2,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (52,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (52,'22',2,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (53,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (53,'3002',2,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (54,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (54,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (54,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (54,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (55,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (55,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (55,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (56,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (56,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (56,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (57,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (57,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (57,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (58,'1001',11,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (59,'15',3,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (60,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (61,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (62,'1001',3,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (62,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (62,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (63,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (64,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (64,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (64,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (65,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (66,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (67,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (68,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (69,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (70,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (70,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (71,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (72,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (72,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (72,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (72,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'33',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'37',1,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'35',1,8.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'34',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (73,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (74,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (74,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (74,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (74,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (74,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (74,'39',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (75,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (75,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (75,'24',2,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (76,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (76,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (76,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (76,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (77,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (77,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (77,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (78,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (78,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (79,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (79,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (79,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (80,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (80,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (81,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (81,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (82,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (82,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (83,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (83,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (83,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (83,'2001',10,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (84,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (84,'23',2,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (84,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (84,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (84,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (84,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (84,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (84,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (85,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (85,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (85,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (85,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (86,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (86,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (86,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (86,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (87,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (87,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (87,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (87,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (87,'988',1,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (87,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (87,'39',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (88,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (88,'23',2,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (88,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (88,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (89,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (89,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (89,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (90,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (90,'26',2,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (90,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (90,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (90,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (90,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (90,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (91,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (92,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (93,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (93,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (93,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (93,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (94,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (94,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (94,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (95,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (96,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (97,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (98,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (99,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (100,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (101,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (102,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (103,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (104,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (105,'1001',10,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (106,'1001',15,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (107,'22',3,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (107,'2001',12,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (107,'3002',4,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (107,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'4001',1,5.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'36',1,15.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'989',3,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (108,'35',2,8.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'30',2,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'26',2,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'2002',2,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (109,'1004',3,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'3001',2,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'31',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'32',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'33',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'35',1,8.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'36',1,15.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'37',1,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'38',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'39',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'40',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'4001',1,5.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'4003',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'42',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'43',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'8898',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'987',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'988',1,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (110,'989',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'15',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'2003',2,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'31',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'32',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'33',2,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'34',2,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'35',1,8.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'36',1,15.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'37',1,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'38',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'39',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'40',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'4001',1,5.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'4002',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'4003',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'41',1,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'42',1,12.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'43',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'6000',1,6.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'8898',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'987',1,7.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'988',1,2.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (111,'989',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (112,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (113,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (114,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (115,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (115,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (116,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (116,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (116,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (117,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (118,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (119,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (120,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (121,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (122,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (123,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (124,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (125,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (126,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (127,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (128,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (129,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (130,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (131,'25',1,36.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (131,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (132,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (133,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (134,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (135,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (136,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (137,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (138,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (139,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (140,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (141,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (142,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (143,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (143,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (143,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (144,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (145,'1002',107,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (145,'1003',100,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (146,'1002',107,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (146,'1003',100,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (147,'3001',365,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (148,'15',85,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (149,'15',85,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (150,'23',30,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (151,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (151,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (152,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (153,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (153,'3002',1,8.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (153,'21',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (153,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (154,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (155,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (155,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (155,'22',1,9.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (155,'2003',1,8.90);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'1002',1,9.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'1003',1,12.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'2001',1,6.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'2002',1,14.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'37',1,27.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'36',1,15.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'34',1,14.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'26',1,31.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'24',1,28.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (156,'41',2,16.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (157,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (158,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (159,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (159,'30',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (159,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (160,'1001',1,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (160,'988',2,22.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (161,'666',2,20.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (161,'38',1,10.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (162,'1001',2,25.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (162,'1004',1,17.99);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (162,'1005',1,4.50);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (162,'23',1,19.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (162,'4003',1,17.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (163,'3001',1,3.75);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (164,'40',1,13.00);
INSERT INTO `itens_venda` (`venda_id`,`produto_codigo`,`quantidade`,`preco_unitario`) VALUES (165,'3002',1,8.75);


--Insert into itens_venda (venda_id,produto_codigo,quantidade,preco_unitario) values
--(1,'1001',1,25.99),
--(1,'1001',1,25.99),
--(2,'1002',1,9.99),
--(2,'1001',1,25.99),
--(3,'989',1,14.0),
--(3,'1001',1,25.99),
--(3,'1001',1,25.99),
--(3,'1001',1,25.99),
--(4,'3001',1,3.75),
--(4,'989',1,14.0),
--(4,'6000',1,6.0),
--(4,'3001',1,3.75),
--(5,'988',1,2.0),
--(5,'1001',1,25.99),
--(5,'1001',1,25.99),
--(6,'2003',2,8.9),
--(6,'2002',1,14.99),
--(6,'2003',2,8.9),
--(7,'1002',1,9.99),
--(7,'1001',1,25.99),
--(7,'1001',1,25.99),
--(8,'1001',1,25.99),
--(8,'1001',1,25.99),
--(9,'6000',1,6.0),
--(9,'1001',1,25.99),
--(9,'1001',1,25.99),
--(10,'1001',1,25.99),
--(10,'1002',1,9.99),
--(10,'1003',1,12.5),
--(10,'4003',1,7.0),
--(10,'8898',2,9.0),
--(11,'3002',6,8.75),
--(11,'2002',3,14.99),
--(11,'2001',10,6.5),
--(12,'1001',3,25.99),
--(12,'1002',5,9.99),
--(12,'1003',2,12.5),
--(12,'1004',1,17.99),
--(12,'1005',1,4.5),
--(12,'2001',5,6.5),
--(12,'2002',2,14.99),
--(12,'2003',2,8.9),
--(12,'3001',3,3.75),
--(12,'3002',10,8.75),
--(12,'4001',1,5.5),
--(12,'4002',1,7.0),
--(12,'4003',1,7.0),
--(12,'6000',2,6.0),
--(12,'8898',1,9.0),
--(12,'989',1,14.0),
--(13,'4002',1,7.0),
--(14,'1001',1,25.99),
--(14,'1002',1,9.99),
--(14,'1003',1,12.5),
--(14,'1004',1,17.99),
--(14,'1005',1,4.5),
--(14,'2001',1,6.5),
--(14,'2002',1,14.99),
--(14,'3001',1,3.75),
--(14,'4002',1,7.0),
--(15,'6000',1,6.0),
--(16,'988',1,2.0),
--(17,'4002',1,7.0),
--(18,'1001',1,25.99),
--(18,'987',1,7.0),
--(19,'1005',1,4.5),
--(19,'1002',1,9.99),
--(19,'6000',1,6.0),
--(20,'1003',5,12.5),
--(21,'4002',1,7.0),
--(22,'15',1,14.0),
--(22,'23',1,19.0),
--(23,'22',1,9.0),
--(23,'24',1,28.0),
--(23,'26',1,31.0),
--(24,'25',1,36.0),
--(24,'21',1,13.0),
--(24,'4001',1,5.5),
--(26,'1001',1,25.99),
--(26,'1002',1,9.99),
--(26,'1003',1,12.5),
--(26,'1004',1,17.99),
--(26,'1005',1,4.5),
--(26,'15',1,14.0),
--(26,'2001',1,6.5),
--(26,'2002',1,14.99),
--(26,'2003',1,8.9),
--(26,'21',1,13.0),
--(26,'22',1,9.0),
--(26,'23',1,19.0),
--(26,'24',1,28.0),
--(26,'25',1,36.0),
--(26,'26',1,31.0),
--(26,'30',1,19.0),
--(26,'3001',1,3.75),
--(26,'3002',1,8.75),
--(26,'31',1,10.0),
--(26,'32',1,10.0),
--(26,'33',1,7.0),
--(26,'34',1,14.0),
--(26,'35',1,8.0),
--(26,'36',1,15.0),
--(26,'37',1,27.0),
--(26,'38',1,10.0),
--(26,'39',1,12.0),
--(26,'40',1,13.0),
--(26,'4001',1,5.5),
--(26,'4002',1,7.0),
--(26,'4003',1,7.0),
--(26,'42',1,12.0),
--(26,'43',1,13.0),
--(26,'6000',1,6.0),
--(26,'8898',1,9.0),
--(26,'987',1,7.0),
--(26,'988',1,2.0),
--(26,'989',1,14.0);


-- fim da criação do banco de dados smart_market
-- fim de criação das tabelas
-- fim da insercao de dados nas tabelas
-- fim do script 
-- 31/10/25