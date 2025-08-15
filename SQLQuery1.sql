CREATE DATABASE senai;
USE senai;

CREATE TABLE Alunos(
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (255)
);

CREATE TABLE Professores(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255),
salario float 
);

CREATE TABLE Cursos(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR (255),
carga_horaria INT,
id_professor INT  
FOREIGN KEY (id_professor) REFERENCES  Professores (id)
);

CREATE TABLE matricula (
id  INT PRIMARY KEY IDENTITY(1,1),
id_aluno INT,
id_curso INT,
FOREIGN KEY (id_aluno) REFERENCES Alunos(id),
FOREIGN KEY (id_curso) REFERENCES Cursos (id),
);

select *from matricula;
