-- habilita o contexto do banco Loja IFSP
IF DB_ID (N'LojaIFSP') IS NULL
    PRINT 'O Bando de Dados LojaIFSP não existe!';
ELSE
    USE LojaIFSP;
GO

-- Exibe a data de criação e o nome das tabelas
-- que existem no banco de dados em uso

SELECT  create_date AS 'Data de Criação',
        name AS 'Nome da Tabela'
FROM sys.tables;
GO 

-- exibe infos sobre a estrutura da tabela
SELECT  TABLE_CATALOG       AS 'Banco de Dados',
        TABLE_NAME          AS 'Tabela',
        ORDINAL_POSITION    AS 'Posição',
        COLUMN_NAME         AS 'Coluna',
        DATA_TYPE           AS 'Tipo de dado',
        COLLATION_NAME      AS 'Tipo de Coluna',
        IS_NULLABLE         AS 'Aceita Nulo?'
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'CLIENTES';
GO

-- exibe todos os registros da tabela CLIENTES
SELECT * FROM CLIENTES;
GO

-- EXERCICIOSSSS

-- QUESTAO 1
-- Alterar a estrutura da tabela CLIENTES, adicionando as colunas DDD e
-- Telefone. A coluna DDD deve usar CHAR(2), e a coluna Telefone deve usar
-- CHAR(10).

ALTER TABLE CLIENTES
    ADD DDD CHAR(2) NULL,
        Telefone CHAR(10) NULL;
GO

-- ALTER TABLE modifica a estrutura de uma tabela ja existente.
-- ADD indica que novas colunas serao adicionadas.
-- As colunas foram definidas como NULL para permitir que existam clientes
-- sem codigo de area ou sem telefone cadastrado.
-- CHAR(2) armazena exatamente 2 caracteres para o DDD.
-- CHAR(10) armazena exatamente 10 caracteres para o telefone.

-- A consulta abaixo mostra novamente a estrutura da tabela CLIENTES para
-- verificar se as colunas DDD e Telefone foram adicionadas corretamente.

SELECT  TABLE_CATALOG       AS 'Banco de Dados',
        TABLE_NAME          AS 'Tabela',
        ORDINAL_POSITION    AS 'Posicao',
        COLUMN_NAME         AS 'Coluna',
        DATA_TYPE           AS 'Tipo de Dado',
        COLLATION_NAME      AS 'Tipo de Coluna',
        IS_NULLABLE         AS 'Aceita Nulo?'
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'CLIENTES';
GO

-- QUESTAO 2
-- Atualizar os registros dos clientes cadastrados, preenchendo os campos DDD
-- e Telefone.

-- Os valores abaixo reproduzem a Figura 3 da lista de exercicios.

UPDATE CLIENTES SET DDD = '12', Telefone = '3664-5060' WHERE ID = 1;
UPDATE CLIENTES SET DDD = '12', Telefone = '3664-8090' WHERE ID = 2;
UPDATE CLIENTES SET DDD = '12', Telefone = '3663-1070' WHERE ID = 3;
UPDATE CLIENTES SET DDD = NULL, Telefone = NULL        WHERE ID = 4;
UPDATE CLIENTES SET DDD = '12', Telefone = '3664-6070' WHERE ID = 5;
UPDATE CLIENTES SET DDD = NULL, Telefone = NULL        WHERE ID = 6;
UPDATE CLIENTES SET DDD = '12', Telefone = '98790-6070' WHERE ID = 7;
UPDATE CLIENTES SET DDD = NULL, Telefone = NULL        WHERE ID = 8;
UPDATE CLIENTES SET DDD = '12', Telefone = '97070-6070' WHERE ID = 9;
UPDATE CLIENTES SET DDD = NULL, Telefone = NULL        WHERE ID = 10;
UPDATE CLIENTES SET DDD = NULL, Telefone = NULL        WHERE ID = 11;
UPDATE CLIENTES SET DDD = '11', Telefone = '99555-0001' WHERE ID = 12;
UPDATE CLIENTES SET DDD = '11', Telefone = '97890-1010' WHERE ID = 13;
UPDATE CLIENTES SET DDD = NULL, Telefone = NULL        WHERE ID = 14;
UPDATE CLIENTES SET DDD = NULL, Telefone = '98888-0102' WHERE ID = 15;
GO

-- UPDATE altera os dados de registros ja cadastrados.
-- SET informa quais colunas receberao novos valores.
-- WHERE ID = ... garante que apenas o cliente indicado seja atualizado.
-- Quando DDD ou Telefone recebe NULL, significa que o dado nao foi cadastrado.

-- A consulta abaixo exibe os clientes depois das atualizacoes.

SELECT ID, Nome, DDD, Telefone
FROM CLIENTES
ORDER BY ID ASC;
GO

-- QUESTAO 3
-- Copiar os dados da tabela CLIENTES para uma tabela temporaria global chamada
-- ##clientesCOPIA, adicionar uma chave primaria nomeada na coluna ID e exibir
-- as restricoes existentes nessa nova tabela.

SELECT *
INTO ##clientesCOPIA
FROM CLIENTES;
GO

ALTER TABLE ##clientesCOPIA
    ADD CONSTRAINT PK_clientesCOPIA PRIMARY KEY (ID);
GO

SELECT  tc.CONSTRAINT_CATALOG AS 'Banco de Dados',
        tc.TABLE_NAME         AS 'Tabela',
        tc.CONSTRAINT_TYPE    AS 'Tipo de Restricao',
        tc.CONSTRAINT_NAME    AS 'Nome da Restricao'
FROM tempdb.INFORMATION_SCHEMA.TABLE_CONSTRAINTS AS tc
WHERE tc.TABLE_NAME LIKE '##clientesCOPIA%';
GO

-- SELECT INTO cria uma nova tabela com base no resultado de uma consulta.
-- Como a questao pede uma tabela temporaria global no SQL Server, o nome da
-- tabela recebe dois sinais de cerquilha: ##clientesCOPIA.
-- A tabela temporaria global pode ser acessada por outras sessoes enquanto
-- a sessao que a criou ainda estiver aberta.
-- ALTER TABLE ADD CONSTRAINT cria a restricao PK_clientesCOPIA.
-- PRIMARY KEY (ID) define a coluna ID como identificador unico da tabela.
-- A consulta em tempdb.INFORMATION_SCHEMA.TABLE_CONSTRAINTS exibe as
-- restricoes da tabela temporaria, pois tabelas temporarias ficam no tempdb.

-- QUESTAO 4
-- Copiar para uma nova tabela chamada CLIENTES2 apenas os clientes que possuem
-- telefone cadastrado.

SELECT *
INTO CLIENTES2
FROM CLIENTES
WHERE Telefone IS NOT NULL;
GO

-- SELECT INTO cria a tabela CLIENTES2 e copia os dados selecionados.
-- WHERE Telefone IS NOT NULL filtra apenas os clientes cujo telefone foi
-- preenchido. Registros com telefone NULL ficam fora da copia.

-- A consulta abaixo exibe os registros inseridos na tabela CLIENTES2.

SELECT *
FROM CLIENTES2
ORDER BY ID ASC;
GO

-- QUESTAO 5
-- Remover da tabela CLIENTES2 os clientes que nao possuem DDD cadastrado ou
-- cujo DDD seja igual a 11. Exibir a tabela antes e depois da exclusao.


-- Antes da exclusao:
SELECT *
FROM CLIENTES2
ORDER BY ID ASC;
GO

DELETE FROM CLIENTES2
WHERE DDD IS NULL
   OR DDD = '11';
GO

-- Depois da exclusao:
SELECT *
FROM CLIENTES2
ORDER BY ID ASC;
GO

-- Explicacao:
-- DELETE remove registros de uma tabela.
-- WHERE limita a exclusao somente aos registros que atendem ao criterio.
-- DDD IS NULL identifica clientes sem codigo de area cadastrado.
-- OR DDD = '11' tambem remove clientes cujo codigo de area seja 11.
-- O operador OR significa que basta uma das condicoes ser verdadeira para o
-- registro ser excluido.

-- QUESTAO 6
-- Excluir todos os registros da tabela CLIENTES2 usando TRUNCATE.

TRUNCATE TABLE CLIENTES2;
GO
-- TRUNCATE TABLE remove todos os registros da tabela de forma direta.
-- Diferentemente do DELETE usado sem WHERE, o TRUNCATE nao remove linha por
-- linha e nao permite escolher registros especificos.
-- A estrutura da tabela CLIENTES2 continua existindo, mas fica sem dados.


-- A consulta abaixo mostra que a tabela CLIENTES2 ficou vazia.

SELECT *
FROM CLIENTES2;
GO

-- QUESTAO 7

-- Excluir a tabela CLIENTES2.

DROP TABLE CLIENTES2;
GO

-- DROP TABLE remove a tabela inteira do banco de dados.
-- Depois desse comando, a estrutura e os registros de CLIENTES2 deixam de
-- existir. Para usar CLIENTES2 novamente, seria necessario cria-la outra vez.

-- QUESTAO 8

-- Atualizar a cliente Fernanda Pereira, alterando o e-mail para
-- fernanda.pereira@uol.com.br e o DDD para 15. Depois, exibir o conteudo da
-- tabela CLIENTES.


UPDATE CLIENTES
SET Email = 'fernanda.pereira@uol.com.br',
    DDD = '15'
WHERE Nome = 'Fernanda Pereira';
GO

SELECT *
FROM CLIENTES
ORDER BY ID ASC;
GO

-- UPDATE altera os dados da cliente ja cadastrada.
-- SET modifica as colunas Email e DDD ao mesmo tempo.
-- WHERE Nome = 'Fernanda Pereira' limita a alteracao apenas a essa cliente.
-- A consulta SELECT final exibe todos os registros da tabela CLIENTES depois
-- da atualizacao.
