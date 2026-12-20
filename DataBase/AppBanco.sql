// Código MYSQL para a criação do banco de dados do AppBanco com as entidades Cliente, Agência, Conta e Movimentação.


CREATE DATABASE IF NOT EXISTS AppBanco 
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE AppBanco;

CREATE TABLE cliente(
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR (150) NOT NULL,
    cpf  VARCHAR (14)  NOT NULL UNIQUE,
    endereco VARCHAR (150) NOT NULL,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR (15) NOT NULL,
    email VARCHAR (150) NOT NULL,
    senha VARCHAR (8) NOT NULL
);

CREATE TABLE agencia(
    id_agencia INT AUTO_INCREMENT PRIMARY KEY,
    numero_agencia VARCHAR (10) NOT NULL UNIQUE,
    nome VARCHAR (150) NOT NULL,
    endereco VARCHAR (150) NOT NULL,
    descricao TEXT NOT NULL
);

CREATE TABLE conta(
    id_conta INT AUTO_INCREMENT PRIMARY KEY,
    numero_conta VARCHAR (9) NOT NULL UNIQUE,
    saldo DECIMAL (15,2) NOT NULL DEFAULT 0.00,
    tipo_conta ENUM ("Poupança","Corrente") NOT NULL,
    data_abertura DATE NOT NULL,
    status ENUM ("Ativa","Bloqueada","Encerrada") NOT NULL DEFAULT "Ativa",
    id_cliente INT NOT NULL,
    id_agencia INT NOT NULL,


    CONSTRAINT fk_conta_cliente 
         FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente),
    CONSTRAINT fk_conta_agencia
        FOREIGN KEY (id_agencia) REFERENCES agencia (id_agencia)   
);

CREATE TABLE movimentacao(
    id_movimentacao INT AUTO_INCREMENT PRIMARY KEY,
    transacao ENUM ("Transferencia","Pix","Cartão","Saque") NOT NULL,
    tipo_movimentacao ENUM ("Débito","Crédito") NOT NULL,
    valor DECIMAL (15,2) NOT NULL,
    registro_movimentacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    descricao TEXT NOT NULL,
    id_conta_origem INT NOT NULL,
    id_conta_destino INT NOT NULL,

    FOREIGN KEY (id_conta_origem) REFERENCES conta (id_conta),
    FOREIGN KEY (id_conta_destino) REFERENCES conta (id_conta)

);