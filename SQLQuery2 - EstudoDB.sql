CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(100) NOT NULL,
    Cidade NVARCHAR(100) NOT NULL
);

CREATE TABLE Pedidos (
    IdPedido INT PRIMARY KEY IDENTITY(1,1),
    IdCliente INT NOT NULL,
    DataPedido DATE NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente)
);

INSERT INTO Clientes (Nome, Cidade) VALUES
('João Silva', 'Rio de Janeiro'),
('Maria Oliveira', 'São Paulo'),
('Pedro Santos', 'Belo Horizonte'),
('Ana Costa', 'Curitiba'),
('Lucas Pereira', 'Rio de Janeiro'),
('Fernanda Lima', 'Salvador'),
('Rafael Souza', 'São Paulo'),
('Juliana Alves', 'Fortaleza'),
('Carla Mendes', 'Porto Alegre'),
('Diego Rocha', 'Recife');

INSERT INTO Pedidos (IdCliente, DataPedido, Valor) VALUES
(1, '2024-11-15', 120.50),
(1, '2025-01-10', 300.00),
(2, '2025-03-05', 500.00),
(2, '2025-05-20', 150.00),
(3, '2023-07-22', 200.00),
(3, '2025-02-14', 350.00),
(3, '2025-04-01', 100.00),
(3, '2025-06-10', 400.00),
(4, '2025-08-01', 250.00),
(5, '2024-09-10', 180.00),
(6, '2025-01-22', 600.00),
(7, '2025-05-15', 75.00),
(7, '2025-07-05', 220.00),
(8, '2025-08-12', 900.00),
(9, '2025-03-09', 110.00);

-- 1
SELECT Nome FROM Clientes;


-- 2.
SELECT Nome, Cidade
FROM Clientes
WHERE Cidade <> 'Rio de Janeiro';

-- 3
SELECT * 
FROM Pedidos
ORDER BY Valor DESC;

-- 4.
SELECT * 
FROM Pedidos
WHERE YEAR(DataPedido) = 2025;

-- 5
SELECT C.Nome, COUNT(P.IdPedido) AS QtdPedidos
FROM Clientes C
LEFT JOIN Pedidos P ON C.IdCliente = P.IdCliente
GROUP BY C.Nome;

-- 6
SELECT C.Nome, SUM(P.Valor) AS TotalGasto
FROM Clientes C
JOIN Pedidos P ON C.IdCliente = P.IdCliente
GROUP BY C.Nome;

-- 7
SELECT C.Nome
FROM Clientes C
LEFT JOIN Pedidos P ON C.IdCliente = P.IdCliente
WHERE P.IdPedido IS NULL;

-- 8
SELECT C.Nome, MAX(P.Valor) AS MaiorPedido
FROM Clientes C
JOIN Pedidos P ON C.IdCliente = P.IdCliente
GROUP BY C.Nome;

-- 9.
SELECT C.Nome, AVG(P.Valor) AS MediaPedidos
FROM Clientes C
JOIN Pedidos P ON C.IdCliente = P.IdCliente
GROUP BY C.Nome
HAVING COUNT(P.IdPedido) > 3;



-- 10.
SELECT DISTINCT C.Nome, P.Valor
FROM Clientes C
JOIN Pedidos P ON C.IdCliente = P.IdCliente
WHERE P.Valor > (SELECT AVG(Valor) FROM Pedidos);

-- 11.
SELECT TOP 5 C.Nome, SUM(P.Valor) AS TotalGasto
FROM Clientes C
JOIN Pedidos P ON C.IdCliente = P.IdCliente
GROUP BY C.Nome
ORDER BY TotalGasto DESC;

-- 12.

SELECT C.Cidade, COUNT(P.IdPedido) AS QtdPedidos
FROM Clientes C
JOIN Pedidos P ON C.IdCliente = P.IdCliente
GROUP BY C.Cidade
HAVING COUNT(P.IdPedido) > 2;
