-- Criando database
Create database MeioAmbiente
Go

-- Acessando database MeioAmbiente
Use MeioAmbiente
Go

-- Criando as tabelas
Create Table Alunos 
(CodigoAluno int primary key identity(1,1) not null,
NomeAluno varchar(80) Not null,
DataNascimento date Not null,
IdadeAluno int not null,
SexoAluno Char(1) not null,
CodigoCurso Int not null)
Go


Create table Cursos
(CodigoCurso Int primary key identity(1,1) not null,
NomeCurso varchar(50) not null,
NomeProfessor varchar(80) not null)
go

Create Table NotaAlunos
(CodigoAluno int Primary Key Not null,
NomeAluno Varchar(80) not null,
CodigoCurso Int not null,
NomeCurso varchar(50) not null,
NotaFinal decimal not null)
Go

-- Inserindo os dados nas tabelas --
Insert into Alunos (NomeAluno, DataNascimento, IdadeAluno, SexoAluno, CodigoCurso)
Values 
      ('Alison', '2002-01-20', 23, 'M', 1),
	  ('Barbara', '2006-02-10', 19, 'F', 2),
	  ('Carlos', '2004-11-28', 20, 'M', 3),
	  ('Daniel', '2002-10-30', 22, 'M', 4),
	  ('Elena', '2005-08-12', 19, 'F', 5),
	  ('Fernanda', '2000-01-29', 24, 'F', 4),
	  ('Gabriel', '2006-05-25', 19, 'M', 3),
	  ('Hector', '2003-09-15', 21, 'M', 2),
	  ('Ivone', '1994-07-13', 30, 'F', 1),
	  ('Agatha', '1998-06-10', 26, 'F', 5)
Go

Insert Into Cursos (NomeCurso, NomeProfessor)
values 
   ('Ciências Biológicas', 'Pedro'),
   ('Engenharia Ambiental', 'Adriano'),
   ('Gestão Ambiental', 'Ana'),
   ('Ecologia', 'João'),
   ('Saneamento Ambiental', 'Letícia')
Go

Insert into NotaAlunos (CodigoAluno, NomeAluno, CodigoCurso, NomeCurso, NotaFinal)
Values 
      (1, 'Alison', 1, 'Ciências Biológicas', 8),
	  (2, 'Barbara', 2, 'Engenharia Ambiental', 7),
	  (3, 'Carlos', 3,  'Gestão Ambiental', 6),
	  (4, 'Daniel', 4, 'Ecologia', 8),
	  (5, 'Elena', 5, 'Saneamento Ambiental', 9),
	  (6, 'Fernanda', 4, 'Ecologia', 8),
	  (7, 'Gabriel', 3, 'Gestão Ambiental', 10),
	  (8, 'Hector', 2, 'Engenharia Ambiental', 5),
	  (9, 'Ivone', 1, 'Ciências Biológicas', 7),
	  (10, 'Agatha', 5, 'Saneamento Ambiental', 6)
Go

-- Criando os relacionamentos entre as tabelas --
Alter Table Cursos 
Add Constraint FK_CodigoCurso_Cursos foreign key (CodigoCurso)
References Alunos(CodigoAluno)
Go

Alter Table Alunos 
Add Constraint FK_CodigoAluno_Alunos foreign key (CodigoAluno)
References NotaAlunos(CodigoAluno)
Go

-- Respondendo as questões
-- Escreva uma consulta SQL para selecionar os nomes e idades dos alunos que têm mais de 20 anos.

Select NomeAluno, IdadeAluno from Alunos
Where IdadeAluno > 20
Go

-- Escreva uma consulta SQL para selecionar os nomes e notas dos alunos, ordenando os resultados pela nota em ordem decrescente.
Select NomeAluno, NotaFinal From NotaAlunos
Order by NotaFInal desc
Go

-- Escreva uma consulta SQL para selecionar os nomes dos alunos e os nomes dos cursos em que estão matriculados, utilizando uma junção entre as tabelas alunos e cursos.
Select A.NomeAluno, C.NomeCurso
From Cursos C Inner Join Alunos A on C.CodigoCurso = A.CodigoCurso
Go

-- Escreva uma consulta SQL para calcular a média das notas dos alunos, agrupando os resultados por curso.
Select AVG(NotaFinal) as MediaCurso, NomeCurso 
from NotaAlunos
Group by NomeCurso
Go

-- Escreva uma consulta SQL para selecionar o nome do aluno mais velho.
Select IdadeAluno, NomeAluno from Alunos
Where IdadeAluno = (select Max(IdadeAluno) From Alunos)
Go

-- Escreva uma consulta SQL para selecionar os nomes e os Codigos dos cursos dos alunos que têm mais de 20 anos e nota superior a 7.
Select A.CodigoAluno, A.NomeAluno, A.IdadeAluno, C.CodigoCurso, C.NomeCurso, N.NotaFinal
From Alunos A inner Join Cursos C on A.CodigoCurso = C.CodigoCurso
              inner Join NotaAlunos N on A.CodigoAluno = N.CodigoAluno
Where A.IdadeAluno >= 20
Go


-- Escreva uma consulta SQL para selecionar os nomes dos alunos que começam com a letra 'A'.
Select * from Alunos
Where NomeAluno Like 'A%'
Go

-- Escreva uma consulta SQL para selecionar os nomes e idades dos alunos que têm entre 18 e 25 anos.
Select NomeAluno, IdadeAluno from Alunos
Where IdadeAluno between 18 and 25
Go

--Escreva uma consulta SQL para contar o número total de alunos em cada curso.
Select C.NomeCurso, Count(A.CodigoAluno) as 'Total Alunos Matrículados'
From Alunos A inner join Cursos C on A.CodigoCurso = C.CodigoCurso
Group By C.NomeCurso
Go

--Escreva uma consulta SQL para selecionar os diferentes Codigos de cursos em que os alunos estão matriculados.
Select C.CodigoCurso, MIN(A.NomeAluno) as 'Nome do Aluno'
From Cursos C inner join Alunos A on C.CodigoCurso = A.CodigoCurso
Group by C.CodigoCurso
Go

