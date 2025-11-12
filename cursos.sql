create table cursos(
codigo integer not null,
nome varchar(100) not null,
primary key(codigo)
);
INSERT INTO cursos  VALUES
(1, 'Introdução à Programação'),
(2, 'Banco de Dados'),
(3, 'Desenvolvimento Web');
select * from cursos;
SELECT nome FROM cursos WHERE codigo = 1;
SELECT nome FROM cursos;

CREATE TABLE prerequisitos (
curso INTEGER NOT NULL,
prerequisito INTEGER NOT NULL,
PRIMARY KEY (curso, prerequisito),
FOREIGN KEY (curso) REFERENCES cursos (codigo),
FOREIGN KEY (prerequisito) REFERENCES cursos (codigo)
);
INSERT INTO prerequisitos  VALUES
(2, 1), 
(3, 1);
select * from prerequisitos;
SELECT prerequisito FROM prerequisitos WHERE curso = 2;
SELECT curso, COUNT(prerequisito) FROM prerequisitos GROUP BY curso;

create table locais(
codigo integer not null,
descricao varchar(100) not null,
capacidade integer not null,
primary key(codigo)
);
INSERT INTO locais  VALUES
(1, 'Laboratório 1', 25),
(2, 'Laboratório 2', 20);
select * from locais;
SELECT descricao, capacidade FROM locais WHERE codigo = 1;
SELECT descricao FROM locais;

create table professores(
codigo integer not null,
nome varchar(100) not null,
primary key(codigo)
);
INSERT INTO professores VALUES
(1, 'Prof. Ana Lima'),
(2, 'Prof. Carlos Mendes');
SELECT * FROM professores;
SELECT * FROM professores WHERE nome = 'Prof. Ana Lima';
SELECT * FROM professores WHERE codigo = 1;

create table cursos_oferecidos(
codigo integer not null,
inicio date not null,
termino date not null,
vagas integer not null,
curso integer not null,
professor integer not null,
local integer not null,
primary key(codigo),
foreign key (curso) references cursos (codigo),
foreign key (professor) references professores (codigo),
foreign key (local) references locais (codigo)
);
INSERT INTO cursos_oferecidos  VALUES
(100, '2025-02-01', '2025-06-30', 25, 1, 1, 1),
(101, '2025-03-01', '2025-07-30', 20, 2, 2, 2);
SELECT * FROM cursos_oferecidos;
SELECT * FROM cursos_oferecidos WHERE curso = 1;
SELECT inicio, termino FROM cursos_oferecidos;

create table alunos(
codigo integer not null,
nome varchar(100) not null,
primary key(codigo)
);
INSERT INTO alunos VALUES
(1, 'João Pereira'),
(2, 'Maria Souza');
SELECT * FROM alunos;
SELECT nome FROM alunos WHERE codigo = 2;
SELECT nome FROM alunos;

create table bolsas(
codigo integer not null,
descricao varchar(100) not null,
tipo char(1) not null check (tipo in('1','2')),
valor numeric(10,2) not null,
primary key(codigo)
);
INSERT INTO bolsas  VALUES
(1, 'Bolsa Integral', '1', 1000.00),
(2, 'Bolsa Parcial 50%', '2', 500.00);
SELECT * FROM bolsas;
SELECT descricao, valor FROM bolsas WHERE tipo = '1';
SELECT descricao, valor FROM bolsas;

create table matriculas(
curso_oferecido bigint not null,
aluno integer not null,
bolsa integer null,
codigo bigint not null,
primary key(codigo),
foreign key (curso_oferecido) references cursos_oferecidos (codigo),
foreign key (aluno) references alunos (codigo),
foreign key (bolsa) references bolsas (codigo)
);
INSERT INTO matriculas  VALUES
(100, 1, 1, 1),
(101, 2, 2, 2);
SELECT * FROM matriculas;
SELECT * FROM matriculas WHERE aluno = 1;
SELECT curso_oferecido, bolsa FROM matriculas;