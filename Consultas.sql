USE CampusPizzaSebas;

-- consultas

-- 1
SELECT p.nombre AS Producto, COUNT(pp.idProducto) AS Veces_Vendido
FROM Pedidos_Productos pp
JOIN Productos p ON p.idProducto = pp.idProducto
GROUP BY p.idProducto;

-- 2
SELECT c.nombre AS Combo, SUM(c.precio) AS Total_Ingresos
FROM Pedidos_Combos pc
JOIN Combos c ON c.idCombo = pc.idCombo
GROUP BY c.idCombo;

-- 3
SELECT tp.nombre AS Tipo_Pedido, COUNT(p.idPedido) AS Cantidad
FROM Pedidos p
JOIN TipoPedidos tp ON tp.idTipo = p.idTipo
WHERE tp.nombre IN ('programado', 'Comer en tineda')
GROUP BY tp.nombre;

-- 4
SELECT a.nombre AS Adicion, COUNT(pa.idAdicion) AS Veces_Solicitada
FROM Pedidos_Adiciones pa
JOIN Adiciones a ON a.idAdicion = pa.idAdicion
GROUP BY a.idAdicion
ORDER BY Veces_Solicitada DESC;

-- 5
SELECT c.nombre AS Categoria, COUNT(pp.idProducto) AS Cantidad_Vendida
FROM Pedidos_Productos pp
JOIN Productos p ON p.idProducto = pp.idProducto
JOIN Categorias c ON c.idCategoria = p.idCategoria
GROUP BY c.idCategoria;

-- 6
SELECT c.nombre, c.apellido, AVG(sub.cantidad_pizzas) AS Promedio_Pizzas
FROM (
  SELECT p.idPedido, COUNT(pp.idProducto) AS cantidad_pizzas, pe.idCliente
  FROM Pedidos_Productos pp
  JOIN Productos p2 ON pp.idProducto = p2.idProducto
  JOIN Categorias cat ON cat.idCategoria = p2.idCategoria
  JOIN Pedidos pe ON pe.idPedido = pp.idPedido
  WHERE cat.nombre = 'Pizzas'
  GROUP BY pp.idPedido
) sub
JOIN Clientes c ON c.idCliente = sub.idCliente
GROUP BY c.idCliente;

-- 7
SELECT DAYNAME(fecha) AS Dia, SUM(precio) AS Total_Ventas
FROM Pedidos
GROUP BY Dia;


-- 8
SELECT COUNT(*) AS Total_Panzarottis_ExtraQueso
FROM Pedidos_Productos pp
JOIN Productos p ON p.idProducto = pp.idProducto
JOIN Pedidos_Adiciones pa ON pa.idPedido = pp.idPedido
JOIN Adiciones a ON a.idAdicion = pa.idAdicion
WHERE p.nombre LIKE '%panzarotti%' AND a.nombre LIKE '%queso%';

-- 9
SELECT DISTINCT pc.idPedido
FROM Pedidos_Combos pc
JOIN Productos_Combos prc ON prc.idCombo = pc.idCombo
JOIN Productos p ON p.idProducto = prc.idProducto
JOIN Categorias c ON c.idCategoria = p.idCategoria
WHERE c.nombre IN ('Gaseosas', 'Jugos');

-- 10
SELECT c.nombre, c.apellido, COUNT(p.idPedido) AS Total_Pedidos
FROM Pedidos p
JOIN Clientes c ON c.idCliente = p.idCliente
WHERE MONTH(p.fecha) = MONTH(CURDATE()) - 1
GROUP BY c.idCliente
HAVING COUNT(p.idPedido) > 5;

-- 11
SELECT SUM(p.precio) AS Total_No_Elaborados
FROM Productos p
JOIN Categorias c ON c.idCategoria = p.idCategoria
WHERE c.nombre IN ('Gaseosas', 'Jugos');

-- 12
SELECT AVG(cantidad_adiciones) AS Promedio_Adiciones
FROM (
  SELECT idPedido, COUNT(idAdicion) AS cantidad_adiciones
  FROM Pedidos_Adiciones
  GROUP BY idPedido
) sub;

-- 13
SELECT COUNT(pc.idCombo) AS Total_Combos
FROM Pedidos_Combos pc
JOIN Pedidos p ON p.idPedido = pc.idPedido
WHERE MONTH(p.fecha) = MONTH(CURDATE()) - 1;

-- 14
SELECT c.idCliente, c.nombre, c.apellido
FROM Pedidos p
JOIN Clientes c ON c.idCliente = p.idCliente
JOIN TipoPedidos tp ON tp.idTipo = p.idTipo
WHERE tp.nombre IN ('programado', 'Comer en tineda')
GROUP BY c.idCliente
HAVING COUNT(DISTINCT tp.nombre) = 2;

-- 15
SELECT COUNT(DISTINCT pa.idPedido) AS Pedidos_Personalizados
FROM Pedidos_Adiciones pa;

-- 16
SELECT idPedido, COUNT(idProducto) AS Cantidad_Productos
FROM Pedidos_Productos
GROUP BY idPedido
HAVING COUNT(idProducto) > 3;

-- 17
SELECT ROUND(AVG(Total_Diario),2) AS Promedio_Ingresos_Diario
FROM (
  SELECT DATE(fecha) AS Dia, SUM(precio) AS Total_Diario
  FROM Pedidos
  GROUP BY Dia
) sub;

-- 18
SELECT c.idCliente, c.nombre, 
       (COUNT(DISTINCT CASE WHEN cat.nombre = 'Pizzas' AND pa.idAdicion IS NOT NULL THEN p.idPedido END) * 100 / COUNT(DISTINCT p.idPedido)) AS Porcentaje
FROM Pedidos p
JOIN Clientes c ON c.idCliente = p.idCliente
LEFT JOIN Pedidos_Productos pp ON pp.idPedido = p.idPedido
LEFT JOIN Productos pr ON pr.idProducto = pp.idProducto
LEFT JOIN Categorias cat ON cat.idCategoria = pr.idCategoria
LEFT JOIN Pedidos_Adiciones pa ON pa.idPedido = p.idPedido
GROUP BY c.idCliente
HAVING Porcentaje > 50;

-- 19
SELECT 
  (SUM(CASE WHEN c.nombre IN ('Gaseosas', 'Jugos') THEN p.precio ELSE 0 END) * 100 / SUM(p.precio)) AS Porcentaje_No_Elaborados
FROM Productos p
JOIN Categorias c ON c.idCategoria = p.idCategoria;

-- 20
SELECT DAYNAME(fecha) AS Dia, COUNT(*) AS Pedidos_Recoger
FROM Pedidos p
JOIN TipoPedidos tp ON tp.idTipo = p.idTipo
WHERE tp.nombre = 'programado'
GROUP BY Dia
ORDER BY Pedidos_Recoger DESC
LIMIT 1;
