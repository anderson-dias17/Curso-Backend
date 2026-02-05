SHOW DATABASES;
USE energiamais;

DROP TABLE IF EXISTS usina;

	CREATE TABLE usina (
		id INT NOT NULL AUTO_INCREMENT,
		PRIMARY KEY (id),
		nome VARCHAR(100) NOT NULL,
		tipo VARCHAR(25) NOT NULL,
        localizacao VARCHAR(100),
        statusUsina tinyint(1)
    );
/*    
ALTER TABLE usina ADD statusUsina tinyint(1);
*/
    
    CREATE TABLE producaoRegistro(
    	id INT NOT NULL,
        diaCompleto DATETIME,
		id_usina INT NOT NULL,
		foreign key(id_usina) REFERENCES usina(id),
        producao DECIMAL (12, 2) NOT NULL
    );
    
    CREATE TABLE manutencao (
        id INT NOT NULL,
        PRIMARY KEY(id),
        tipo VARCHAR(45),
        dataInicio DATETIME,
        dataFim DATETIME,
		id_usina INT NOT NULL,
		foreign key(id_usina) REFERENCES usina(id)
    );
    
    DROP TABLE IF EXISTS regiao;
    	CREATE TABLE regiao(
		id INT NOT NULL,
        PRIMARY KEY (id),
		nome VARCHAR(100) NOT NULL UNIQUE,
        estado VARCHAR(50) NOT NULL UNIQUE
    );
    
    CREATE TABLE cliente(
		id INT NOT NULL,
		tipo VARCHAR(45),
		documento VARCHAR(14),
		endereco VARCHAR(100),
		regiao_id INT NOT NULL,    
		foreign key(regiao_id) REFERENCES regiao (id)
    );
    SHOW TABLES;
    
    SELECT * FROM producaoRegistro;