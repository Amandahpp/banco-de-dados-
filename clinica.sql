create table pacientes(
codigo integer not null,
nome varchar(100) not null unique,
rg char(10) unique,
cpf char(11) unique,
nascimento date not null,
primary key(codigo)
);
INSERT INTO pacientes VALUES
(1, 'João Silva', '1234567890', '12345678901', '1985-05-12'),
(2, 'Maria Souza', '2345678901', '23456789012', '1990-07-20');

select * from pacientes;
SELECT * FROM pacientes WHERE nome = 'João Silva';
SELECT * FROM pacientes WHERE nascimento > '1990-01-01';

create table pacientes_telefones(
paciente integer not null,
telefone char(10) not null,
primary key(paciente,telefone),
foreign key (paciente) references pacientes (codigo)
);
INSERT INTO pacientes_telefones VALUES
(1, '1234567890'),
(1, '1199999000');
select * from pacientes_telefones;
SELECT telefone FROM pacientes_telefones WHERE paciente = 1;
SELECT paciente, COUNT(telefone) FROM pacientes_telefones GROUP BY paciente;

create table especialidades(
codigo integer not null,
descricao varchar(100) not null,
primary key(codigo)
);
INSERT INTO especialidades VALUES
(1, 'Cardiologia'),
(2, 'Pediatria');
select * from especialidades;
SELECT descricao FROM especialidades WHERE codigo = 1;
SELECT COUNT(*) FROM especialidades;

create table medicos(
crm integer not null,
nome varchar(100) not null,
salario numeric(10,2) not null,
primary key(crm)
);
INSERT INTO medicos  VALUES
(101, 'Dr. Ana Martins', 12000.00),
(102, 'Dr. Paulo Lima', 15000.00);
SELECT * FROM medicos;
SELECT nome FROM medicos;
SELECT * FROM medicos WHERE salario > 13000;

create table medicos_especialidades(
medico integer not null,
especialidade integer not null,
principal char(1) not null check (principal in('s','n')),
PRIMARY KEY (medico, especialidade),
FOREIGN KEY (medico) REFERENCES medicos (crm),
FOREIGN KEY (especialidade) REFERENCES especialidades (codigo)
);
INSERT INTO medicos_especialidades VALUES
(101, 1, 's'),
(101, 2, 'n');
SELECT * FROM medicos_especialidades;
SELECT * FROM medicos_especialidades WHERE principal = 's';
SELECT medico, COUNT(especialidade) FROM medicos_especialidades GROUP BY medico;

create table leitos(
codigo integer not null,
descricao varchar(100) not null,
numero_quarto integer not null,
andar integer not null,
primary key(codigo)
);
INSERT INTO leitos (codigo, descricao, numero_quarto, andar) VALUES
(1, 'Leito A1', 101, 1),
(2, 'Leito A2', 101, 1);
SELECT * FROM leitos;
SELECT * FROM leitos WHERE andar = 1;
SELECT numero_quarto, descricao FROM leitos;

create table atendimentos(
codigo  bigint not null,
data date not null,
hora time not null,
paciente integer not null,
leito integer not null,
primary key(codigo),
FOREIGN KEY (paciente) REFERENCES pacientes (codigo),
FOREIGN KEY (leito) REFERENCES leitos (codigo)
);
INSERT INTO atendimentos VALUES
(1001, '2025-11-05', '09:00:00', 1, 1),
(1002, '2025-11-05', '10:00:00', 2, 2);
SELECT * FROM atendimentos;
SELECT * FROM atendimentos WHERE paciente = 1;
SELECT data, hora FROM atendimentos;

create table atendimentos_medicos(
medico integer not null,
atendimento bigint not null,
hora_visita time not null,
responsavel char(1) not null check (responsavel in('s','n')),
primary key(medico,atendimento),
FOREIGN KEY (medico) REFERENCES medicos (crm),
fOREIGN KEY (atendimento) REFERENCES atendimentos (codigo)
);
INSERT INTO atendimentos_medicos VALUES
(101, 1001, '09:15:00', 's'),
(101, 1001, '09:30:00', 'n');
SELECT * FROM atendimentos_medicos;
SELECT * FROM atendimentos_medicos WHERE medico = 101;
SELECT hora_visita, responsavel FROM atendimentos_medicos;