
create table predios(
codigo integer not null,
nome text not null,
enderco text not null,
cep char(8) not null,
complemento text,
primary key(codigo)
);
insert into predios values 
(1, 'residencial amanhecer', 'rua general flores, 113', '12345678', 'predio amarelo');

select * from predios;
SELECT * FROM predios WHERE cep = '12345678';
SELECT COUNT(codigo) FROM predios;

create table apartamentos(
codigo integer not null,
numero integer not null,
area double precision not null,
predio integer not null,
primary key(codigo),
foreign key (predio) references predios (codigo)  
);
INSERT INTO apartamentos VALUES 
(1, 101, 75.5, 1),
(2, 102, 80.0, 1);
select * from apartamentos;
SELECT * FROM apartamentos WHERE area > 75;
SELECT predio, COUNT(codigo) FROM apartamentos GROUP BY predio;

create table pessoas (
codigo integer not null,
nome text not null,
cpf char(11) not null unique,
primary key(codigo)
);
INSERT INTO pessoas VALUES
(1, 'João Silva', '12345678901'),
(2, 'Maria Souza', '23456789012');
select * from pessoas;
SELECT * FROM pessoas WHERE nome = 'João Silva';
SELECT COUNT(codigo) FROM pessoas;

create table proprietarios(
pessoa integer not null,
apartamento integer not null,
porcentagem numeric(5,2) not null,
primary key(pessoa,apartamento),
foreign key (pessoa) references pessoas (codigo),
foreign key (apartamento) references apartamentos (codigo)  
);
INSERT INTO proprietarios VALUES
(1, 1, 70.00),
(2, 1, 30.00);
SELECT * FROM proprietarios;
SELECT * FROM proprietarios WHERE porcentagem > 50;
SELECT apartamento, COUNT(pessoa) FROM proprietarios GROUP BY apartamento;

create table alugueis(
codigo integer not null,
duracao int not null,
multa numeric(4,2) not null,
juros numeric(4,2) not null,
valor numeric(10,2) not null,
adm numeric(4,2) not null,
data_inicio date not null,
dia_vcto smallint not null,
apartamento integer,
pessoa integer,
primary key(codigo),
foreign key (pessoa) references pessoas (codigo),
foreign key (apartamento) references apartamentos (codigo)
);
INSERT INTO alugueis VALUES
(1, 12, 2.00, 1.00, 2500.00, 5.00, '2025-11-01', 5, 1, 1);
SELECT * FROM alugueis;
SELECT * FROM alugueis WHERE valor > 2000;
SELECT pessoa, COUNT(codigo) FROM alugueis GROUP BY pessoa;

create table valores(
codigo integer not null,
aluguel bigint not null,
pagamento date ,
valor numeric(10,2) not null default 0,
vencimento date not null,
primary key(codigo),
foreign key (aluguel) references alugueis (codigo)
);
INSERT INTO valores VALUES
(1, 1, '2025-11-05', 2500.00, '2025-11-05');
SELECT * FROM valores;
SELECT * FROM valores WHERE valor = 2500;
SELECT aluguel, COUNT(codigo) FROM valores GROUP BY aluguel;