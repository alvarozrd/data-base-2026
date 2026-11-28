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

-- QUESTAO 9
-- Exibir os clientes com idade acima de 40 anos, dos mais velhos para os mais
-- novos. A consulta deve mostrar ID, nome, sexo, idade, codigo de area e
-- telefone.

SELECT ID,
       Nome,
       Sexo,
       Idade,
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Idade > 40
ORDER BY Idade DESC;
GO

-- WHERE Idade > 40 seleciona apenas os clientes cuja idade seja superior a
-- 40 anos. ORDER BY Idade DESC organiza o resultado do maior para o menor.

-- QUESTAO 10
-- Exibir os clientes que usam o e-mail padrao ou que nao possuem telefone
-- cadastrado, em ordem alfabetica pelo nome.

SELECT ID,
       Nome,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Email = 'meu@email.com'
   OR Telefone IS NULL
ORDER BY Nome ASC;
GO

-- O operador OR permite que o cliente atenda a um dos dois criterios. IS NULL
-- verifica a ausencia de telefone, pois NULL nao deve ser comparado com =.

-- QUESTAO 11
-- Exibir os clientes do sexo masculino com idade entre 20 e 50 anos, dos mais
-- novos para os mais velhos e, em caso de empate, pelo nome.

SELECT ID,
       Nome,
       Sexo,
       Idade,
       Email AS [E-mail]
FROM CLIENTES
WHERE Sexo = 'M'
  AND Idade BETWEEN 20 AND 50
ORDER BY Idade ASC,
         Nome ASC;
GO

-- BETWEEN inclui os dois limites informados. AND exige que sexo e idade
-- atendam simultaneamente aos criterios definidos.

-- QUESTAO 12
-- Exibir somente os clientes que possuem telefone cadastrado, em ordem
-- alfabetica pelo nome.

SELECT ID,
       Nome,
       CPF,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Telefone IS NOT NULL
ORDER BY Nome ASC;
GO

-- IS NOT NULL seleciona apenas os registros cujo telefone foi informado.

-- QUESTAO 13
-- Verificar se existe algum cliente sem telefone cadastrado.

IF EXISTS (SELECT 1 FROM CLIENTES WHERE Telefone IS NULL)
    SELECT 'Atencao: existem clientes que ainda nao realizaram o cadastro do numero de telefone!' AS Mensagem;
ELSE
    SELECT 'Todos os clientes ja realizaram o cadastro do seu numero de telefone.' AS Mensagem;
GO

-- EXISTS testa a existencia de ao menos um registro que satisfaca a condicao.
-- A expressao SELECT 1 e suficiente porque importa apenas a existencia da linha.

-- QUESTAO 14
-- Exibir os clientes cujo DDD seja 11 ou 15, ou cuja idade esteja entre os
-- valores definidos no enunciado.

SELECT ID,
       Nome,
       Idade,
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE DDD IN ('11', '15')
   OR Idade IN (19, 20, 22, 32, 70)
ORDER BY Idade ASC,
         DDD ASC;
GO

-- IN simplifica a comparacao de uma coluna com varios valores possiveis.

-- QUESTAO 15
-- Exibir os clientes cujo nome comece com a letra A.

SELECT ID,
       Nome,
       Sexo,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Nome LIKE 'A%'
ORDER BY Nome ASC;
GO

-- Em LIKE, o simbolo % representa qualquer sequencia de caracteres apos A.

-- QUESTAO 16
-- Exibir os clientes cujo nome comece com A, D ou S.

SELECT ID,
       Nome,
       Sexo,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Nome LIKE '[ADS]%'
ORDER BY Nome ASC;
GO

-- A expressao [ADS] representa uma unica letra dentre A, D ou S.

-- QUESTAO 17
-- Exibir os clientes que possuem o sobrenome Lima.

SELECT ID,
       Nome,
       Sexo,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Nome LIKE '% Lima'
ORDER BY Nome ASC;
GO

-- O espaco antes de Lima garante que a busca seja realizada pelo sobrenome.

-- QUESTAO 18
-- Exibir os clientes que possuem o sobrenome Lima ou Pereira.

SELECT ID,
       Nome,
       Sexo,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Nome LIKE '% Lima'
   OR Nome LIKE '% Pereira'
ORDER BY Nome ASC;
GO

-- Cada condicao LIKE identifica um dos sobrenomes solicitados pelo enunciado.

-- QUESTAO 19
-- Exibir os clientes cujo telefone comece com o algarismo 9.

SELECT ID,
       Nome,
       Sexo,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Telefone LIKE '9%'
ORDER BY Sexo ASC,
         Nome ASC;
GO

-- LIKE '9%' seleciona os valores de telefone cujo primeiro caractere seja 9.

-- QUESTAO 20
-- Exibir os clientes com e-mail do Gmail, DDD cadastrado e idade acima de
-- 20 anos.

SELECT ID,
       Nome,
       Sexo,
       Idade,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Email LIKE '%@gmail.com'
  AND DDD IS NOT NULL
  AND Idade > 20
ORDER BY Email ASC,
         Nome ASC;
GO

-- Os tres criterios sao ligados por AND, portanto todos devem ser verdadeiros.

-- QUESTAO 21
-- Exibir os clientes cujo nome nao comece com M e termine com O, cujo telefone
-- termine com 7 e cujo sexo esteja informado.

SELECT ID,
       Nome,
       Sexo,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Nome NOT LIKE 'M%'
  AND Nome LIKE '%O'
  AND Telefone LIKE '%7'
  AND Sexo IS NOT NULL
ORDER BY Nome ASC;
GO

-- NOT LIKE exclui os nomes iniciados por M. Os dois demais usos de LIKE
-- verificam os caracteres finais solicitados.

-- QUESTAO 22
-- Criar a view clientesFEMININO com nome, sexo, idade e e-mail das clientes.

CREATE VIEW clientesFEMININO AS
SELECT Nome,
       Sexo,
       Idade,
       Email
FROM CLIENTES
WHERE Sexo = 'F';
GO

-- A view armazena a definicao da consulta, permitindo reutilizar o filtro
-- para clientes do sexo feminino.

-- QUESTAO 23
-- Criar a view clientesMASCULINO com os dados solicitados dos clientes do
-- sexo masculino.

CREATE VIEW clientesMASCULINO AS
SELECT Nome,
       Sexo,
       Idade,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Sexo = 'M';
GO

-- Os aliases definidos na view passam a ser os nomes de suas colunas.

-- QUESTAO 24
-- Alterar a view clientesMASCULINO para retornar somente os clientes do sexo
-- masculino que possuem telefone e, em seguida, consultar essa view.

ALTER VIEW clientesMASCULINO AS
SELECT Nome,
       Sexo,
       Idade,
       Email AS [E-mail],
       DDD AS [Codigo de Area],
       Telefone
FROM CLIENTES
WHERE Sexo = 'M'
  AND Telefone IS NOT NULL;
GO

SELECT Nome,
       [E-mail],
       [Codigo de Area],
       Telefone
FROM clientesMASCULINO
ORDER BY [Codigo de Area] ASC;
GO

-- ALTER VIEW substitui a definicao anterior da view sem a necessidade de
-- exclui-la. A consulta final utiliza a view ja modificada.

-- QUESTAO 25
-- Excluir as views clientesFEMININO e clientesMASCULINO.

DROP VIEW clientesFEMININO;
DROP VIEW clientesMASCULINO;
GO

-- DROP VIEW remove somente a definicao das views; a tabela CLIENTES e seus
-- dados permanecem inalterados.
