
CREATE DATABASE IF NOT EXISTS bd_vendas;
USE bd_vendas;

-- Criação da tabela ENDERECO
-- Ela precisa vir primeiro porque a tabela cliente dependerá do CEP cadastrado aqui.
CREATE TABLE IF NOT EXISTS endereco (
    cep VARCHAR(10) NOT NULL,
    rua VARCHAR(100) NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    estado VARCHAR(2) NOT NULL,
    PRIMARY KEY (cep)
) ENGINE=InnoDB;

-- Criação da tabela CLIENTE
CREATE TABLE IF NOT EXISTS cliente (
    id INT(11) NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    numero VARCHAR(10) NOT NULL,
    complemento VARCHAR(50),
    cep VARCHAR(10) NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (cep) REFERENCES endereco(cep)
) ENGINE=InnoDB;

-- Criação da tabela PRODUTO
CREATE TABLE IF NOT EXISTS produto (
    id INT(11) NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT(11) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

-- Criação da tabela PEDIDO
CREATE TABLE IF NOT EXISTS pedido (
    id INT(11) NOT NULL AUTO_INCREMENT,
    id_cliente INT(11) NOT NULL,
    data_pedido DATETIME NOT NULL,
    status ENUM('Pendente', 'Pago', 'Enviado', 'Cancelado') NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id)
) ENGINE=InnoDB;

-- Criação da tabela associativa PEDIDO_PRODUTO (Muitos para Muitos)
CREATE TABLE IF NOT EXISTS pedido_produto (
    id_pedido INT(11) NOT NULL,
    id_produto INT(11) NOT NULL,
    quantidade INT(11) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido) REFERENCES pedido(id),
    FOREIGN KEY (id_produto) REFERENCES produto(id)
) ENGINE=InnoDB;


/*INSERT INTO endereco
(cep,rua,bairro,cidade,estado)
VALUES
('06700-000',
'Rua das Flores',
'Centro',
'Embu das Artes',
'SP');*/

/*INSERT INTO cliente (nome,email,telefone,numero,complemento,cep)
VALUES
('João Silva','joao@gmail.com','11911111111','100','Casa','06700-000'),
('Maria Souza','maria@gmail.com','11922222222','101','Ap 1','06700-000'),
('Pedro Santos','pedro@gmail.com','11933333333','102','','06700-000'),
('Ana Costa','ana@gmail.com','11944444444','103','Fundos','06700-000'),
('Lucas Lima','lucas@gmail.com','11955555555','104','','06700-000'),
('Fernanda Rocha','fernanda@gmail.com','11966666666','105','Casa','06700-000'),
('Carlos Alves','carlos@gmail.com','11977777777','106','','06700-000'),
('Juliana Martins','juliana@gmail.com','11988888888','107','Ap 2','06700-000'),
('Ricardo Gomes','ricardo@gmail.com','11999999999','108','','06700-000'),
('Beatriz Oliveira','bia@gmail.com','11910101010','109','Casa','06700-000');
*/

/*INSERT INTO produto
(nome,descricao,preco,estoque)
VALUES
('Mouse Gamer','RGB',89.90,50),
('Teclado Mecânico','Switch Blue',199.90,40),
('Monitor 24','Full HD',899.90,20),
('Headset','USB',149.90,30),
('Webcam','1080p',129.90,25),
('Notebook','i5',3500.00,10),
('SSD 480GB','SATA',249.90,35),
('SSD 1TB','NVME',499.90,20),
('Memória 8GB','DDR4',149.90,40),
('Memória 16GB','DDR4',279.90,25),
('Placa Mãe','B550',699.90,15),
('Processador Ryzen 5','5600G',899.90,12),
('Fonte 600W','80 Plus',299.90,18),
('Gabinete Gamer','Vidro',349.90,10),
('Mouse Pad','Grande',49.90,60),
('Cadeira Gamer','Ergonômica',999.90,8),
('HD Externo','1TB',399.90,15),
('Pen Drive','64GB',39.90,70),
('Roteador','Wi-Fi 6',329.90,12),
('Impressora','Multifuncional',799.90,6);*/


/*
INSERINDO PEDIDOS DOS CLIENTES
INSERT INTO pedido
(id_cliente,data_pedido,status)
VALUES
(21,NOW(),'Pago'),
(22,NOW(),'Enviado'),
(23,NOW(),'Pendente'),
(24,NOW(),'Pago'),
(25,NOW(),'Enviado');
*/

/*
PEDIDO 1 COM 3 PRODUTOS
INSERT INTO pedido_produto
VALUES
(11,1,2,89.90),
(11,2,1,199.90),
(11,3,1,899.90);
*/

/*
PEDIDO 2 COM 3 PRODUTOS
INSERT INTO pedido_produto
VALUES
(12,4,1,89.90),
(12,5,2,19.90),
(12,6,1,99.90);*/

/*
PEDIDO 3 COM 3 PRODUTOS
INSERT INTO pedido_produto
VALUES
(13,7,2,189.90),
(13,8,1,299.90),
(13,9,4,320.90);
*/

/*
PEDIDO 4 COM 3 PRODUTOS
INSERT INTO pedido_produto
VALUES
(14,10,2,189.90),
(14,11,1,299.90),
(14,12,4,320.90);*/

/*
PEDIDO 5 COM 3 PRODUTOS
INSERT INTO pedido_produto
VALUES
(15,13,2,389.90),
(15,14,1,99.90),
(15,15,4,20.90);*/