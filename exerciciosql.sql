-- 1.1
create database clinica_bicho_saudavel charset utf8mb4;
use clinica_bicho_saudavel;
create table clinica( 
idclinica int primary key auto_increment,
nome varchar(80) not null unique,
cidade varchar(30) not null); 

-- 1.2

create table veterinario(
idveterinario int primary key auto_increment,
nome varchar (80) not null,
ano_formaçao int,
especialidade varchar (30));

-- 1.3
create table animal(
idanimal int primary key auto_increment,
nome varchar (80) not null,
especie varchar (30) not null,
ano_de_nascimento int not null,
peso_kg decimal(5,2) not null,
fk_idclinica int not null,
foreign key (fk_idclinica) references clinica(idclinica),
fk_idveterinario int not null,
foreign key (fk_idveterinario) references veterinario(idveterinario));


create table tutor(
idtutor int primary key auto_increment,
nome varchar (80) not null,
email varchar (50) not null unique,
cidade varchar (50) not null,
telefone varchar (20));


create table consulta(
idconsulta int primary key auto_increment,
data_consulta date not null, 
fk_idtutor int not null,
foreign key(fk_idtutor) references tutor(idtutor),
fk_idanimal int not null,
foreign key(fk_idanimal) references animal(idanimal),
quantidade_de_sessoes int not null default 1,
valor_sessao decimal (10,2) not null);

  -- drop database clinica_bicho_saudavel
 -- 1.3
 alter table animal add observacoes varchar(200);
 -- 1.4
  alter table animal modify peso_kg decimal(5,2) not null;
  -- 1.5
  alter table animal add check(peso_kg>0);
  
  -- 1.6
-- A tabela clinica precisa ser criada antes da tabela animal porque animal possui uma
-- chave estrangeira que referencia clinica, O banco só aceita criar essa referência se a
-- tabela de destino já existir. O mesmo vale para veterinario, que também deve existir
-- antes de animal, e para tutor e animal, que devem existir antes de consulta
-- Em resumo, uma tabela só pode ser criada depois daquelas às quais faz referência.
--
-- Para remover as tabelas com DROP TABLE, a ordem deve ser a inversa: primeiro as tabelas
-- que contêm chaves estrangeiras e, depois, as que são referenciadas. O MySQL não permite
-- apagar uma tabela enquanto outra ainda depende dela
-- Ordem correta: consulta, tutor, animal, veterinario e, por último, clinica.

-- 2.1
insert into clinica (idclinica,nome,cidade)values
(1, 'clinica barreiro', 'belo horizonte'),
(2, 'clinica sao paulo', 'guarulhos'),
(3, 'clinica alagoas', 'maceio'),
(4, 'clinica amazonas', 'manaus'),
(5, 'clinica vitoria', 'bahia');

select * from clinica;

update clinica
set nome = 'clinica bahia', cidade = 'salvador'
where idclinica = 5;

alter table veterinario rename column ano_formaçao to ano_formacao;

-- 2.2
insert into veterinario(idveterinario,nome,ano_formacao,especialidade) values
(1, 'claudio',2000,'cardiologista'),
(2, 'henrique',1995, 'dermatologista'),
(3, 'flavio',1998,'neurologista'),
(4, 'luiz',1993,'odontologista'),
(5, 'marcelo',1992,'oncologista'); 

select * from veterinario;

-- 2.3
insert into animal(idanimal,nome,especie,ano_de_nascimento,peso_kg,fk_idclinica,fk_idveterinario) values
(1,'thor','cachorro',2020,6,1,1),
(2,'luna','gato',2021,5,2,2),
(3,'max','cachorro',2022,27.8,3,3),
(4,'nina','cachorro',2019,7,4,4),
(5,'rock','cachorro',2018,6,4,5),
(6,'mingau','gato',2024,5,4,5),
(7,'zeus','cachorro',2024,30.2,2,1),
(8, 'mel', 'gato', 2023,6,1,3);

select * from animal;

-- 2.4

insert into tutor(idtutor,nome,email,cidade,telefone)values
(1,'severino','severino22@gmail.com','salvador','1198452731'),
(2,'adenor','denor33@gmail.com','belo horizonte','4477668891'),
(3,'batista','batista69@gmail.com','guarulhos','3788996324'),
(4,'leonardo','leo91@gmail.com', 'maceio','77214455778'),
(5,'michel','michel345@gmail.com','contagem',null),
(6,'jordan','jordan34@gmail.com','contagem',null);

select * from tutor;

-- 2.5
insert into consulta(idconsulta,data_consulta,fk_idtutor,
fk_idanimal,quantidade_de_sessoes,valor_sessao) values
(1,'2026-03-15',1,1,2,65.5),
(2,'2026-03-18',2,2,1,50),
(3,'2026-03-26',3,3,3,95),
(4,'2026-04-27',4,4,5,85.5),
(5,'2026-04-10',4,5,4,90),
(6,'2026-05-12',4,6,7,70),
(7,'2026-06-13',3,7,6,100),
(8,'2026-06-18',5,8,8,75),
(9,'2026-07-19',5,8,7,130),
(10,'2026-07-24',2,2,8,125);

select * from consulta;

-- 2.6
update consulta
join animal on consulta.fk_idanimal=animal.idanimal
set valor_sessao = valor_sessao *1.1
where animal.fk_idclinica = 3;

select * from consulta;


-- 2.7
update tutor
set telefone ='4399765542'
where email  = 'jordan34@gmail.com';

select * from tutor;
-- 2.8
insert into tutor(idtutor,nome,email,cidade,telefone) values
(8,'severino','severino22@gmail.com','contagem','4499770022');

 -- Mensagem de erro: Error Code: 1062. Duplicate entry 'severino22@gmail.com' for key 'tutor.email'
-- explicacacao sobre o erro, o erro aconetece pois na hora da criacao da coluna
-- eu coloquei a constraint UNIQUE que impossibilita q o valor ja escrito
-- seja usado na mesma tabela novamente.


-- 2.9
 insert into animal (idanimal, nome, especie, ano_de_nascimento, peso_kg, fk_idclinica, fk_idveterinario)
 values (9, 'teste', 'cachorro', 2022, 10, 99, 1);
 -- Mensagem de erro: Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails
-- Motivo: fk_idclinica é chave estrangeira de clinica(idclinica), e não existe clínica com id 99
-- O banco só aceita um animal ligado a uma clínica que já exista.

-- 3.0

-- 3.1
select nome, especie, ano_de_nascimento, peso_kg from animal;

-- 3.2
select nome, peso_kg as `peso em kg` from animal;

-- 3.3
select * from animal where ano_de_nascimento >= 2020;

-- 3.4
select * from animal where peso_kg between 3 and 25;

-- 3.5
select * from animal where nome like '%a';

-- 3.6
select * from veterinario where nome like '_a%';

-- 3.7
select * from tutor where telefone is null;

-- 3.8
select distinct cidade from tutor;

-- 3.9
select * from consulta order by valor_sessao desc limit 3;

-- 3.10
select count(*) as total_animais, avg(peso_kg) as media_peso,
       max(peso_kg) as maior_peso, min(peso_kg) as menor_peso
from animal;

-- 3.11
select c.nome, count(a.idanimal) as total_animais
from clinica c
left join animal a on a.fk_idclinica = c.idclinica
group by c.idclinica, c.nome;

-- 3.12
select c.nome, count(a.idanimal) as total_animais
from clinica c
left join animal a on a.fk_idclinica = c.idclinica
group by c.idclinica, c.nome
having count(a.idanimal) >= 2;

-- 3.13
select a.nome as animal, c.nome as clinica
from animal a
join clinica c on a.fk_idclinica = c.idclinica
where a.peso_kg > 20;

-- 3.14
select t.nome as tutor, a.nome as animal, co.data_consulta
from consulta co
join tutor t on co.fk_idtutor = t.idtutor
join animal a on co.fk_idanimal = a.idanimal;

-- 3.15
select t.nome, sum(co.quantidade_de_sessoes * co.valor_sessao) as total_gasto
from tutor t
join consulta co on co.fk_idtutor = t.idtutor
group by t.idtutor, t.nome
order by total_gasto desc;

-- 3.16
select * from tutor
where idtutor not in (select fk_idtutor from consulta);

-- 3.17
select year(data_consulta) as ano, month(data_consulta) as mes,
       sum(quantidade_de_sessoes * valor_sessao) as faturamento
from consulta
group by year(data_consulta), month(data_consulta)
order by ano, mes;

-- 3.18
select a.nome as animal, v.nome as veterinario, sum(co.quantidade_de_sessoes) as total_sessoes
from consulta co
join animal a on co.fk_idanimal = a.idanimal
join veterinario v on a.fk_idveterinario = v.idveterinario
group by a.idanimal, a.nome, v.nome
order by total_sessoes desc
limit 1;















