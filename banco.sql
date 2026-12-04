create database atividade_pets;

use atividade_pets;


CREATE TABLE tutores (
    id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE pets (
    id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(100) NOT NULL,
    tutorId INT,
    FOREIGN KEY (tutorId) REFERENCES tutores(id)
);

CREATE USER IF NOT EXISTS 'atividade_pets'@'localhost'
IDENTIFIED BY 'atividade_pets';

ALTER USER 'atividade_pets'@'localhost' IDENTIFIED BY 'atividade_pets';

GRANT SELECT, INSERT, UPDATE, DELETE
ON atividade_pets.*
TO 'atividade_pets'@'localhost';

INSERT INTO tutores (nome, telefone) VALUES
('Ana Souza', '(47) 99123-4567'),
('Carlos Mendes', '(47) 98876-5432'),
('Mariana Lima', '(48) 99654-3210'),
('Roberto Alves', '(48) 99654-3210');

INSERT INTO pets (nome, especie, tutorId) VALUES
('Rex', 'Cachorro', 1),
('Mel', 'Gato', 1),
('Thor', 'Cachorro', 2),
('Nina', 'Coelho', 3),
('Bolinha', 'Hamster', 3),
('Pipoca', 'Gato', 4);

SELECT * FROM pets;