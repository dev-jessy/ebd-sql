-- CRIANDO BANCO DE DADOS
create database ebd;
--------------------------------------------------------------------------------
use ebd;
--------------------------------------------------------------------------------
-- CRIANDO TABELA DE RESPONSAVEIS
CREATE TABLE responsaveis (
    id_responsavel INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(50) NOT NULL,
    telefone VARCHAR(20));
--------------------------------------------------------------------------------    
-- CRIANDO TABELA DE ALUNOS
    CREATE TABLE alunos (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(50) NOT NULL,
    idade INT,
    data_nascimento DATE,
    id_responsavel INT,
    FOREIGN KEY (id_responsavel) REFERENCES responsaveis(id_responsavel));
--------------------------------------------------------------------------------
-- CRIANDO TABELA DE PONTOS
create table pontuacao (
    id_pontuacao INT PRIMARY KEY auto_increment,
    nome varchar(50) not null,
    valor INT not null
);
-- INSERINDO INFORMAÇÕES NA TABELA DE PONTOS
INSERT INTO pontuacao (nome, valor) 
VALUES('presenca', 5),
('biblia', 10),
('pasta', 5),
('atividades', 3),
('comportamento', 5);