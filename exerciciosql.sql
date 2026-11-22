create database clinica_bicho_saudavel charset utf8mb4;
use clinica_bicho_saudavel;
create table clinica( 
idclinica int primary key auto_increment,
nome varchar(80) not null unique,
cidade varchar(30) not null); 

create table veterinario(
idveterinario int primary key auto_increment,
nome varchar (80) not null,
ano_formaçao int,
especialidade varchar (30));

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
  alter table animal add observacoes varchar(200);
  alter table animal modify peso_kg decimal(5,2) not null;
  alter table animal add check(peso_kg>0);
  
  
  







