-- Esquema de una tienda pequeña para practicar consultas SQL.
-- Compatible con SQLite y fácil de adaptar a PostgreSQL/MySQL.
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS lineas_pedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE clientes (
    id        INTEGER PRIMARY KEY,
    nombre    TEXT NOT NULL,
    ciudad    TEXT NOT NULL,
    email     TEXT NOT NULL UNIQUE
);

CREATE TABLE productos (
    id        INTEGER PRIMARY KEY,
    nombre    TEXT NOT NULL,
    categoria TEXT NOT NULL,
    precio    REAL NOT NULL CHECK (precio >= 0),
    stock     INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE pedidos (
    id         INTEGER PRIMARY KEY,
    cliente_id INTEGER NOT NULL REFERENCES clientes(id),
    fecha      TEXT NOT NULL,               -- formato ISO: AAAA-MM-DD
    estado     TEXT NOT NULL DEFAULT 'pendiente'
               CHECK (estado IN ('pendiente', 'enviado', 'entregado', 'cancelado'))
);

CREATE TABLE lineas_pedido (
    pedido_id   INTEGER NOT NULL REFERENCES pedidos(id),
    producto_id INTEGER NOT NULL REFERENCES productos(id),
    cantidad    INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario REAL NOT NULL CHECK (precio_unitario >= 0),
    PRIMARY KEY (pedido_id, producto_id)
);

-- Índices para las consultas más habituales: pedidos por cliente y por fecha,
-- y líneas por producto (para saber qué se vende más).
CREATE INDEX idx_pedidos_cliente ON pedidos (cliente_id);
CREATE INDEX idx_pedidos_fecha   ON pedidos (fecha);
CREATE INDEX idx_lineas_producto ON lineas_pedido (producto_id);
