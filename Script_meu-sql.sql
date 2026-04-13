SELECT * 
FROM Customer

-- PROJEÇÃO:

 -- Limite

SELECT * 
FROM Customer
LIMIT 10;

 -- Contador

SELECT COUNT(*)
FROM Customer

SELECT
  FirstName,
  LastName,
  City
FROM Customer 
LIMIT  10

 -- Ordenação em Ordem alfabetica (ASC) E (DESC)
  
SELECT
  FirstName,
  LastName,
  City
FROM Customer 
ORDER BY FirstName ASC


SELECT
  FirstName,
  LastName,
  City
FROM Customer 
ORDER BY 2 DESC

-- Apelidos, alias

SELECT
  FirstName as 'Nome',
  LastName as 'Sobrenome',
  City as 'Cidade dos Cliente'
FROM Customer 
ORDER BY 3 DESC

--SELEÇÃO FILTRO:

SELECT *
FROM Album
WHERE Title = 'Big Ones'
LIMIT 20

SELECT *
FROM Album
WHERE ArtistId = 1

  --Selecionando valores Nulos e não Nulos

SELECT  *
FROM Album
WHERE Title NOTNULL

SELECT  *
FROM Album
WHERE Title is NULL

  --Filtro com Valores Lógicos

SELECT  *
FROM ALBUM
WHERE AlbumId >= 100

SELECT *
FROM Album 
WHERE AlbumId 
  BETWEEN 10 and 30
  
SELECT  *
FROM ALBUM
WHERE AlbumId >= 100
 AND ArtistId = 22

SELECT  *
FROM ALBUM
WHERE AlbumId >= 100
 OR ArtistId = 22 
 
  --Usando Like
   --like com caracter coringo % desconsiderar o que vier depois do %
 SELECT * 
 FROM Album
WHERE Title like 'BIg%'


   --desconsiderar tudo que vem antes do %
SELECT * 
 FROM Album
WHERE Title like '%VIVO'

   -- trazer tudo que tenha a palavra disc
SELECT *
 FROM Album
WHERE Title like '%DISC%' 

  --like com _
  SELECT  *
  FROM Artist
  WHERE Name like 'AC_DC'
  
--MANIPULAÇÃO DE DADOS

 SELECT * 
 FROM Genre 
 LIMIT 10
  
SELECT *
FROM Genre 
WHERE name like 'MPB'

  --Adicionando dados
INSERT  INTO Genre (GenreId, Name)
VALUES (NULL, 'MPB') -- ID 26
  
 

SELECT * 
FROM Artist
WHERE Name like "TOQUINHO"

INSERT INTO Artist (ArtistId, Name)
VALUES (NULL, 'TOQUINHO') -- ID 276

SELECT *
FROM Track 

INSERT INTO TRACK 
VALUES 
(NULL, 'Aquarela', NULL, 1, 26, 'Toquinho e Vinicius', 250000, 8000000, 5.99),
(NULL, 'Samba da Benção', NULL, 1, 26, 'Toquinho e Vinicius', 250000, 8000000, 8.99),
(NULL, 'Wave', NULL, 1, 26, 'Toquinho e Tom', 250000, 8000000, 5.99)

SELECT *
FROM Track
WHERE GenreId = 26

SELECT *
FROM Track
WHERE Composer like "%TOQUINHO%"

  --Atualização de Dados de uma tabela

SELECT *
FROM Customer 
LIMIT 10

SELECT *
FROM Customer 
WHERE CustomerId = 2

UPDATE Customer 
SET Company = 'EBAC' --Daqui pra cima atualizar todos os registros da tabela
WHERE CustomerId = 2 -- apenas quem pertence a esse id

SELECT *
FROM Customer 
WHERE CustomerId = 2 

SELECT *
FROM Customer 
WHERE Country like 'Bra_il'

  --atualizadno para brasil com s

UPDATE Customer 
SET Country = 'Brasil'
WHERE Country like 'Brazil'

  --Exclusão de Registro DELETE

SELECT * 
FROM Invoice 
WHERE total >= 20
  AND BillingCountry like 'USA'
  
DELETE
FROM invoice
WHERE total >= 20
  AND BillingCountry like 'USA'
  
-- JUNÇÃO DOS DADOS:

SELECT * 
FROM Album

SELECT *
FROM Artist

-- Forma errada de juntar base de dados, multiplicou um pelo outro.
SELECT *
FROM Album, Artist

-- Join
SELECT 
  Album.Title, 
  Artist.Name
FROM Album 
INNER JOIN Artist
   ON ALBUM.ArtistId = Artist.ArtistId
   
SELECT 
  Album.Title, 
  Artist.Name
FROM Album 
INNER JOIN Artist
   ON ALBUM.ArtistId = Artist.ArtistId
WHERE Name like 'Iron Maiden'   

-- Juntar 3 tabelas com join e usando apelido
SELECT 
  Album.Title as "Titulo do Album", 
  Artist.Name as "Nome do Artista",
  Track.Name as "Nome da Música"
FROM Album 
INNER JOIN Artist
   ON ALBUM.ArtistId = Artist.ArtistId
INNER JOIN Track 
  ON Album.AlbumId = Track.AlbumId 
  
--Criar Tabelas
CREATE TABLE Alunos(
 AlunoId INTEGER PRIMARY KEY AUTOINCREMENT,
 Nome VARCHAR (30),
 Matricula Integer (5)
);  

SELECT * 
FROM  Alunos

INSERT INTO Alunos (Nome, Matricula)
VALUES
('joaquim', 123),
('Pedro', 321),
('José', 213)

--Excluindo Tabela

DROP TABLE Alunos 