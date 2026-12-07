-- 01_subquery_orders_above_average.sql
-- Question: Which orders have a quantity above the average?
-- Date: 2026-12-07
-- Tables: platillos, pedidos (fictional taquería "El Compa")
/* Findings:
The average quantity across all 10 orders is 4.1. Using only completed orders (8), it rises to 4.75.
In all three queries, the same 4 orders are above the average (ids 1, 4, 6 and 8), so the 2 cancelled orders don't change the result here.
Taco al pastor appears twice in this list, so it's the dish that most often comes in large orders.
Note: these are the biggest orders, not necessarily the best-selling dishes. For that, I'd need SUM(cantidad) grouped by dish.
*/

-- A) Orders with quantity above the average (all orders)
SELECT pedidos.id,
       pedidos.platillo_id,
       pedidos.cantidad
FROM pedidos
WHERE pedidos.cantidad > (SELECT AVG(cantidad) FROM pedidos);

-- B) Same as A, showing the dish name
SELECT pedidos.id,
       platillos.nombre,
       pedidos.cantidad
FROM pedidos
INNER JOIN platillos
  ON pedidos.platillo_id = platillos.id
WHERE pedidos.cantidad > (SELECT AVG(cantidad) FROM pedidos);

-- C) Completed orders only (filter in the outer query and inside the subquery)
SELECT pedidos.id,
       platillos.nombre,
       pedidos.cantidad
FROM pedidos
INNER JOIN platillos
  ON pedidos.platillo_id = platillos.id
WHERE pedidos.status = 'completed'
  AND pedidos.cantidad > (
      SELECT AVG(cantidad)
      FROM pedidos
      WHERE status = 'completed'
  );