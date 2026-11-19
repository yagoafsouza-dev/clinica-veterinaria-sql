create database clinica_bicho_saudavel charset utf8mb4;
use clinica_bicho_saudavel;
create table clinica( 
idclinica int primary key auto_increment,
nome varchar(80) not null unique,
cidade varchar(30) not null);
