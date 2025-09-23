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