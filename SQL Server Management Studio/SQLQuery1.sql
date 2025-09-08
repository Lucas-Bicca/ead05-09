﻿CREATE DATABASE LojaDB;
USE LojaDB;

CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(50) NOT NULL,
    Cidade NVARCHAR(50) NOT NULL
);

CREATE TABLE Pedidos (
    IdPedido INT PRIMARY KEY IDENTITY(1,1),
    IdCliente INT NOT NULL,
    DataPedido DATE NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente)
);

INSERT INTO Clientes (Nome, Cidade) VALUES
('Ana Souza', 'Rio de Janeiro'),
('Bruno Lima', 'S�o Paulo'),
('Carla Mendes', 'Belo Horizonte'),
('Diego Rocha', 'Curitiba'),
('Fernanda Alves', 'Rio de Janeiro'),
('Gustavo Santos', 'Porto Alegre'),
('Helena Nogueira', 'S�o Paulo'),
('Igor Martins', 'Salvador');

INSERT INTO Pedidos (IdCliente, DataPedido, Valor) VALUES
(1, '2024-11-15', 500.00),
(2, '2025-01-20', 1200.00),
(2, '2025-02-05', 800.00),
(3, '2025-03-10', 200.00),
(3, '2024-08-14', 300.00),
(3, '2025-04-02', 150.00),
(4, '2025-05-12', 950.00),
(5, '2024-09-01', 400.00),
(6, '2025-06-18', 1300.00),
(7, '2025-07-07', 700.00),
(7, '2025-07-15', 850.00),
(7, '2025-08-01', 600.00),
(7, '2025-08-20', 750.00),
(8, '2025-01-25', 300.00);

-- 1 - Liste todos os nomes dos clientes cadastrados.
SELECT Nome FROM Clientes;

-- 2 - Mostre o nome e a cidade de todos os clientes que n�o moram em "Rio de Janeiro".
SELECT Nome
	   Cidade
FROM Clientes
WHERE Cidade <> 'Rio de Janeiro';

-- 3 - Exiba os pedidos ordenados pelo valor do maior para o menor.
SELECT Valor
FROM Pedidos
ORDER BY Valor DESC;

-- 4 - Liste os pedidos feitos em 2025.
SELECT DataPedido
FROM Pedidos
WHERE YEAR(DataPedido) = 2025;

-- 5 - Mostre o nome do cliente e a quantidade de pedidos que ele realizou.
SELECT Clientes.Nome, COUNT(Pedidos.IdPedido) AS QuantidadePedidos
FROM Clientes 
LEFT JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Clientes.Nome;

-- 6 - Exiba o valor total gasto em pedidos por cliente.
SELECT Clientes.Nome, SUM(Pedidos.Valor) AS TotalGasto
FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Clientes.Nome;

-- 7 - Liste os clientes que n�o possuem nenhum pedido.
SELECT Clientes.Nome
FROM Clientes 
LEFT JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
WHERE Pedidos.IdPedido IS NULL;

-- 8 - Mostre os clientes e o valor do seu maior pedido.
SELECT Clientes.Nome, MAX(Pedidos.Valor) AS MaiorPedido
FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Clientes.Nome;

-- 9 - Liste o nome do cliente e a m�dia de valor de seus pedidos, apenas para clientes que tenham feito mais de 3 pedidos.
SELECT Clientes.Nome, AVG(Pedidos.Valor) AS MediaPedidos
FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Clientes.Nome
HAVING COUNT(Pedidos.IdPedido) > 3;

-- 10 - Exiba todos os clientes que realizaram pedidos com valor superior � m�dia de todos os pedidos.
SELECT Clientes.Nome
FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
WHERE Pedidos.Valor > (SELECT AVG(Valor) FROM Pedidos);

-- 11 - Liste os 5 clientes que mais gastaram no total, mostrando nome e valor total gasto.
SELECT TOP 5 Clientes.Nome, SUM(Pedidos.Valor) AS TotalGasto
FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Clientes.Nome
ORDER BY TotalGasto DESC;

-- 12 - Liste o n�mero de pedidos por cidade, mostrando apenas cidades que tenham mais de 2 pedidos no total.
SELECT Clientes.Cidade, COUNT(Pedidos.IdPedido) AS TotalPedidos
FROM Clientes 
JOIN Pedidos ON Clientes.IdCliente = Pedidos.IdCliente
GROUP BY Clientes.Cidade
HAVING COUNT(Pedidos.IdPedido) > 2;