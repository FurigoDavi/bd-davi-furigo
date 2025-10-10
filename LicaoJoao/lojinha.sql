/* Lógico: */
CREATE DATABASE IF NOT EXISTS Loja;

DROP TABLE IF EXISTS Compra;
DROP TABLE IF EXISTS Produto;
DROP TABLE IF EXISTS Cliente;
DROP TABLE IF EXISTS Vendedor;

USE Loja;

CREATE TABLE Vendedor (
    Nome varchar(50),
    Telefone int,
    Id_vendedor int PRIMARY KEY
);

CREATE TABLE Produto (
    Id_produto int PRIMARY KEY,
    Preco float,
    Estoque int,
    Id_vendedor int
);

CREATE TABLE Cliente (
    Id_cliente int PRIMARY KEY,
    CPF varchar(15),
    email varchar(50)
);

CREATE TABLE Compra (
    Id_produto int,
    Id_cliente int,
    Id_compra int PRIMARY KEY,
    Data_compra date
);
 
ALTER TABLE Produto ADD CONSTRAINT FK_Produto_2
    FOREIGN KEY (Id_vendedor)
    REFERENCES Vendedor (Id_vendedor)
    ON DELETE CASCADE;
 
ALTER TABLE Compra ADD CONSTRAINT FK_Compra_1
    FOREIGN KEY (Id_produto)
    REFERENCES Produto (Id_produto)
    ON DELETE RESTRICT;
 
ALTER TABLE Compra ADD CONSTRAINT FK_Compra_2
    FOREIGN KEY (Id_cliente)
    REFERENCES Cliente (Id_cliente)
    ON DELETE SET NULL;

INSERT INTO Vendedor (Nome, Telefone, Id_vendedor)
VALUES 
('Ana Beatriz', 40028922, 1010),
('Maria Celeste', 12345678, 0101),
('Angelo Ricardo', 87654321, 1001);

INSERT INTO Produto (Id_produto, Preco, Estoque, Id_vendedor)
VALUES 
(0001, 15000.00, 1, 1010),
(0002, 5000.00, 2, 0101),
(0003, 7000.00, 8, 1001);

INSERT INTO Cliente (Id_cliente, CPF, email)
VALUES 
(3449,'123.456.789-09', 'davifurigo@gmail.com' ),
(1550,'987.654.321-19','pedrofurigo@gmail.com' ),
(8887,'222.222.222-23', 'princesafurigo@gmail.com');

INSERT INTO Compra (Id_produto, Id_cliente, Id_compra, Data_compra)
VALUES 
(0001, 3449, 1001, '2025-05-21'),
(0002, 1550, 2002, '2025-09-29'),
(0003, 8887, 3003, '2025-10-09');