--me haces un docker compose con mysq, 
--para probar las tablas 
--Tabla 1: Clientes
-- id_cliente nombre ciudad
-- 1 Ana Madrid
-- 2 Bruno Barcelona
-- 3 Carla Madrid
-- 4 David Sevilla

-- Tabla 2: Pedidos
-- id_pedido id_cliente monto
-- 101             1                  50.00
-- 102             2                   120.00
-- 103             1                   75.50
-- 104             3                   25.00
-- 105             2                   80.00

-- Crear tabla Clientes
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(50),
    ciudad VARCHAR(50)
);

-- Crear tabla Pedidos
CREATE TABLE Pedidos (
    id_pedido INT PRIMARY KEY,
    id_cliente INT,
    monto DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

-- Insertar datos en Clientes
INSERT INTO Clientes (id_cliente, nombre, ciudad) VALUES
(1, 'Ana', 'Madrid'),
(2, 'Bruno', 'Barcelona'),
(3, 'Carla', 'Madrid'),
(4, 'David', 'Sevilla');

-- Insertar datos en Pedidos
INSERT INTO Pedidos (id_pedido, id_cliente, monto) VALUES
(101, 1, 50.00),
(102, 2, 120.00),
(103, 1, 75.50),
(104, 3, 25.00),
(105, 2, 80.00);

--query
SELECT c.ciudad AS ciudad, AVG(p.monto) AS gasto_promedio_por_cliente
FROM Clientes AS c
INNER JOIN Pedidos AS p
ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.ciudad;

