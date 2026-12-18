-- Datos de ejemplo (ficticios) para probar las consultas.
INSERT INTO clientes (id, nombre, ciudad, email) VALUES
    (1, 'Lucía Martín',  'Madrid',    'lucia@example.com'),
    (2, 'Pablo Ruiz',    'Valencia',  'pablo@example.com'),
    (3, 'Carmen Ortiz',  'Madrid',    'carmen@example.com'),
    (4, 'Hugo Serrano',  'Sevilla',   'hugo@example.com'),
    (5, 'Nora Vidal',    'Barcelona', 'nora@example.com');

INSERT INTO productos (id, nombre, categoria, precio, stock) VALUES
    (1, 'Teclado mecánico',   'periféricos', 59.90, 25),
    (2, 'Ratón inalámbrico',  'periféricos', 24.50, 80),
    (3, 'Monitor 24 pulgadas','pantallas',  149.00, 12),
    (4, 'Auriculares USB',    'audio',       39.99, 40),
    (5, 'Disco SSD 1 TB',     'almacenamiento', 79.95, 30),
    (6, 'Webcam HD',          'periféricos', 34.90,  0);

INSERT INTO pedidos (id, cliente_id, fecha, estado) VALUES
    (1, 1, '2026-11-03', 'entregado'),
    (2, 1, '2026-11-20', 'entregado'),
    (3, 2, '2026-11-21', 'enviado'),
    (4, 3, '2026-12-01', 'entregado'),
    (5, 4, '2026-12-05', 'pendiente'),
    (6, 2, '2026-12-10', 'cancelado'),
    (7, 3, '2026-12-12', 'enviado');

INSERT INTO lineas_pedido (pedido_id, producto_id, cantidad, precio_unitario) VALUES
    (1, 1, 1, 59.90),
    (1, 2, 1, 24.50),
    (2, 3, 1, 149.00),
    (3, 2, 2, 24.50),
    (3, 4, 1, 39.99),
    (4, 5, 2, 79.95),
    (4, 1, 1, 59.90),
    (5, 4, 1, 39.99),
    (6, 3, 1, 149.00),
    (7, 2, 3, 24.50),
    (7, 5, 1, 79.95);
