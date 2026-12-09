-- 02_hospital_subqueries.sql
-- Question: Which appointments cost more than the average? Does excluding non-completed appointments change the result?
-- Date: 2026-12-08
-- Tables: citas (fictional hospital "San Rafael")

/* Findings:
The average cost across all 24 appointments is $156.04. Using only completed appointments (17), it drops to $153.23.
Query A returns 9 appointments above the average. Queries B and C both return 6, because the 3 extra appointments in A were not completed (1 cancelada, 2 no_show).
Even though the average changed, B and C return the same appointments because costs jump from $150.00 (Dermatologia) to $230.00 (Cardiologia), and both averages fall in that gap.
Note: the correct approach is to filter in both places (C), since with different data the results could change.
*/

-- A) All appointments vs. overall average
SELECT id, costo
FROM citas
WHERE costo > (
  SELECT AVG(costo) FROM citas
);

-- B) Completed appointments vs. overall average
SELECT id, costo
FROM citas
WHERE estado = 'completada'
  AND costo > (
    SELECT AVG(costo) FROM citas
  );

-- C) Completed appointments vs. completed average (correct approach)
SELECT id, costo
FROM citas
WHERE estado = 'completada'
  AND costo > (
    SELECT AVG(costo)
    FROM citas
    WHERE estado = 'completada'
  );