# Clínica Veterinária "Bicho Saudável" — Banco de Dados MySQL

Exercício acadêmico de banco de dados em MySQL. O projeto modela uma rede de clínicas veterinárias, com suas unidades, veterinários, animais, tutores e consultas. Ele cobre a criação da estrutura (DDL), a manipulação dos dados (DML) e as consultas (DQL).

## Tecnologias

- MySQL 8.0.16 ou superior (necessário para a restrição `CHECK`)
- MySQL Workbench

## Modelo de dados

```mermaid
erDiagram
    CLINICA ||--o{ ANIMAL : "atende"
    VETERINARIO ||--o{ ANIMAL : "é responsável por"
    TUTOR ||--o{ CONSULTA : "contrata"
    ANIMAL ||--o{ CONSULTA : "recebe"
```

- Uma clínica atende vários animais, e cada animal pertence a uma clínica.
- Um veterinário é responsável por vários animais, e cada animal tem um veterinário.
- Cada consulta liga um tutor a um animal. Tutores e animais podem ter várias consultas.

## Tabelas

**clinica**
- `idclinica` (chave primária, automática)
- `nome` (obrigatório e único)
- `cidade` (obrigatória)

**veterinario**
- `idveterinario` (chave primária, automática)
- `nome` (obrigatório)
- `especialidade` (opcional)
- `ano_formacao` (opcional)

**animal**
- `idanimal` (chave primária, automática)
- `nome`, `especie`, `ano_de_nascimento` (obrigatórios)
- `peso_kg` (`DECIMAL(5,2)`, obrigatório, deve ser maior que zero)
- `fk_idclinica` (chave estrangeira para `clinica`, obrigatória)
- `fk_idveterinario` (chave estrangeira para `veterinario`, obrigatória)
- `observacoes` (`VARCHAR(200)`, opcional, adicionada com `ALTER TABLE`)

**tutor**
- `idtutor` (chave primária, automática)
- `nome` e `cidade` (obrigatórios)
- `email` (obrigatório e único)
- `telefone` (opcional)

**consulta**
- `idconsulta` (chave primária, automática)
- `data_consulta` (obrigatória)
- `fk_idtutor` (chave estrangeira para `tutor`)
- `fk_idanimal` (chave estrangeira para `animal`)
- `quantidade_de_sessoes` (valor padrão 1)
- `valor_sessao` (`DECIMAL(10,2)`, obrigatório)

## Como executar

1. Instale o MySQL (8.0.16 ou superior) e o MySQL Workbench.
2. Abra o arquivo `exerciciosql.sql` no Workbench.
3. Execute o script inteiro (`Ctrl + Shift + Enter`). Ele cria o banco `clinica_bicho_saudavel`, as tabelas, insere os dados e roda as consultas.
4. Para recomeçar do zero, apague o banco com `DROP DATABASE clinica_bicho_saudavel;` e execute o script de novo.

> Os itens 2.8 e 2.9 provocam erros de propósito (e-mail duplicado e chave estrangeira inexistente). Se for executar o script inteiro de uma vez, mantenha esses dois comandos comentados.

## O que o script cobre

**Parte 1 — DDL (1.1 a 1.6)**
- Criação do banco com `utf8mb4` e das cinco tabelas, na ordem das dependências.
- `ALTER TABLE` com `ADD` (nova coluna), `MODIFY` (mudança de tipo) e `ADD CHECK` (nova regra).
- Explicação da ordem de criação e de remoção das tabelas por causa das chaves estrangeiras.

**Parte 2 — DML (2.1 a 2.9)**
- `INSERT` com várias linhas, valores `NULL` e datas.
- `UPDATE` com `JOIN` (aumento de 10% nas consultas da clínica 3) e `UPDATE` com condição por e-mail.
- Teste de erros: violação de `UNIQUE` e de chave estrangeira.

**Parte 3 — DQL (3.1 a 3.18)**
- Filtros com `WHERE`, `BETWEEN`, `LIKE` e `IS NULL`.
- `DISTINCT`, `ORDER BY` e `LIMIT`.
- Funções de agregação (`COUNT`, `SUM`, `AVG`, `MAX`, `MIN`), `GROUP BY` e `HAVING`.
- `JOIN` e `LEFT JOIN` entre duas ou três tabelas.
- Subconsulta com `NOT IN` e funções de data (`YEAR`, `MONTH`).

## Regras do exercício

- Não são permitidos `DELETE`, `TRUNCATE` nem `ON DELETE CASCADE`.
- Correções de dados são feitas apenas com `UPDATE`.

## Autor

[Yago Arthur Fernandes de Souza](https://github.com/yagoafsouza-dev)
