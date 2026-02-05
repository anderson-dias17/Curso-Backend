CREATE DATABASE novaAula;

USE novaAula;

SHOW DATABASES;
SHOW TABLES;

CREATE TABLE estado (
	id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    uf CHAR(2) NOT NULL,
    populacao int,
    PRIMARY KEY (ID)
);

CREATE TABLE jogosFavoritos (
	id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    anoLancamento int,
    publicadora VARCHAR(100),
	genero VARCHAR(100),
    protagonista VARCHAR(70),
	PRIMARY KEY (id)
);


INSERT INTO jogosFavoritos (id, nome, anoLancamento, publicadora, genero, protagonista) VALUE (null, "The Legend of Zelda: Tears of the Kingom", 2023, "Nintendo", "Aventura", "Link");

INSERT INTO estado (id, nome, uf, populacao) VALUE (null, "Rio Grande do Sul", "RS", 754);

UPDATE estado SET id = 10, nome = "BAHIA", uf = "BA", populacao = 2000 WHERE id = 1;


DELETE FROM estado WHERE id = 6;



SELECT * FROM jogosFavoritos; 