-- Consultas de práctica: JOIN, GROUP BY, HAVING, subconsultas y transacciones.
-- Los pedidos cancelados no cuentan como ventas en las consultas de importes.

-- 1) JOIN: detalle de cada pedido con cliente y producto.
SELECT p.id AS pedido, c.nombre AS cliente, pr.nombre AS producto,
       l.cantidad, l.precio_unitario,
       ROUND(l.cantidad * l.precio_unitario, 2) AS importe_linea
FROM pedidos p
JOIN clientes c       ON c.id = p.cliente_id
JOIN lineas_pedido l  ON l.pedido_id = p.id
JOIN productos pr     ON pr.id = l.producto_id
WHERE p.estado <> 'cancelado'
ORDER BY p.id, pr.nombre;

-- 2) GROUP BY: total gastado por cliente (solo pedidos no cancelados).
SELECT c.nombre, COUNT(DISTINCT p.id) AS pedidos,
       ROUND(SUM(l.cantidad * l.precio_unitario), 2) AS total_gastado
FROM clientes c
JOIN pedidos p       ON p.cliente_id = c.id
JOIN lineas_pedido l ON l.pedido_id = p.id
WHERE p.estado <> 'cancelado'
GROUP BY c.id, c.nombre
ORDER BY total_gastado DESC;

-- 3) GROUP BY + HAVING: categorías con más de 100 € en ventas.
SELECT pr.categoria,
       SUM(l.cantidad) AS unidades,
       ROUND(SUM(l.cantidad * l.precio_unitario), 2) AS ventas
FROM productos pr
JOIN lineas_pedido l ON l.producto_id = pr.id
JOIN pedidos p       ON p.id = l.pedido_id
WHERE p.estado <> 'cancelado'
GROUP BY pr.categoria
HAVING ventas > 100
ORDER BY ventas DESC;

-- 4) LEFT JOIN: clientes que todavía no han hecho ningún pedido.
SELECT c.nombre, c.ciudad
FROM clientes c
LEFT JOIN pedidos p ON p.cliente_id = c.id
WHERE p.id IS NULL;

-- 5) Subconsulta: productos más caros que el precio medio.
SELECT nombre, categoria, precio
FROM productos
WHERE precio > (SELECT AVG(precio) FROM productos)
ORDER BY precio DESC;

-- 6) Subconsulta correlacionada: el pedido más reciente de cada cliente.
SELECT c.nombre, p.id AS ultimo_pedido, p.fecha, p.estado
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.id
WHERE p.fecha = (SELECT MAX(p2.fecha) FROM pedidos p2 WHERE p2.cliente_id = c.id)
ORDER BY c.nombre;

-- 7) Producto más vendido en unidades.
SELECT pr.nombre, SUM(l.cantidad) AS unidades_vendidas
FROM productos pr
JOIN lineas_pedido l ON l.producto_id = pr.id
JOIN pedidos p       ON p.id = l.pedido_id
WHERE p.estado <> 'cancelado'
GROUP BY pr.id, pr.nombre
ORDER BY unidades_vendidas DESC
LIMIT 1;

-- 8) Ventas por mes.
SELECT substr(p.fecha, 1, 7) AS mes,
       COUNT(DISTINCT p.id) AS pedidos,
       ROUND(SUM(l.cantidad * l.precio_unitario), 2) AS ventas
FROM pedidos p
JOIN lineas_pedido l ON l.pedido_id = p.id
WHERE p.estado <> 'cancelado'
GROUP BY mes
ORDER BY mes;

-- 9) Transacción de ejemplo: registrar un pedido y descontar stock a la vez.
--    Si algo falla, ROLLBACK deshace todo y no queda el pedido a medias.
BEGIN TRANSACTION;
INSERT INTO pedidos (id, cliente_id, fecha, estado) VALUES (8, 5, '2026-12-15', 'pendiente');
INSERT INTO lineas_pedido (pedido_id, producto_id, cantidad, precio_unitario)
VALUES (8, 2, 1, 24.50);
UPDATE productos SET stock = stock - 1 WHERE id = 2 AND stock >= 1;
COMMIT;
