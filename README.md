# SQL: consultas de una tienda

Proyecto de práctica de DAM para consolidar SQL más allá del `SELECT` básico:
consultas con varias tablas, agrupaciones y subconsultas sobre un esquema
pequeño pero realista de tienda (clientes, productos, pedidos y líneas).

## Qué practica

- **JOIN** entre 4 tablas para el detalle de cada pedido.
- **LEFT JOIN** para encontrar clientes sin pedidos.
- **GROUP BY** para totales por cliente, por categoría y por mes.
- **HAVING** para filtrar grupos (categorías con más de 100 € en ventas).
- **Subconsultas**: productos por encima del precio medio y, con una
  subconsulta correlacionada, el pedido más reciente de cada cliente.
- **Índices** en las columnas por las que más se consulta.
- **Transacciones**: registrar un pedido y descontar el stock a la vez,
  para que no quede nada a medias si algo falla.
- Restricciones `CHECK`, claves ajenas y unicidad en el esquema.

Los pedidos cancelados no cuentan como ventas en las consultas de importes,
igual que pasaría en una tienda real.

## Archivos

| Archivo | Contenido |
|---|---|
| `esquema.sql` | Tablas, claves, restricciones e índices |
| `datos.sql` | Datos de ejemplo ficticios |
| `consultas.sql` | 9 consultas comentadas, de menor a mayor dificultad |

## Cómo ejecutarlo

Con SQLite (sin instalar servidor):

```bash
sqlite3 tienda.db < esquema.sql
sqlite3 tienda.db < datos.sql
sqlite3 -header -column tienda.db < consultas.sql
```

El esquema usa SQL estándar salvo el `PRAGMA` inicial, así que se adapta
fácilmente a PostgreSQL o MySQL cambiando los tipos (`TEXT`/`REAL` por
`VARCHAR`/`NUMERIC`).

## Resultado de ejemplo

Total gastado por cliente (consulta 2):

```text
nombre        pedidos  total_gastado
------------  -------  -------------
Carmen Ortiz  2        373.25
Lucía Martín  2        233.4
Pablo Ruiz    1        88.99
Hugo Serrano  1        39.99
```

## Tecnologías

SQL · SQLite · modelado relacional
