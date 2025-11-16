-- BAIS SQLite Coding Challenge
-- Tool used: VS Code + SQLTools + SQLite driver.
-- Validation: I ran each query against bais_sqlite_lab.db and checked that:
--   1) The query ran without errors.
--   2) Row counts and totals made sense when I spot-checked a few rows.

-- TASK 1: Top 5 customers by total spend

SELECT
  customers.first_name || ' ' || customers.last_name AS customer_name,
  SUM(order_items.quantity * order_items.unit_price) AS total_spend
FROM customers
JOIN orders
  ON orders.customer_id = customers.id
JOIN order_items
  ON order_items.order_id = orders.id
GROUP BY customers.id
ORDER BY total_spend DESC
LIMIT 5;

-- TASK 2: Total revenue by product category (all orders)

SELECT
  products.category,
  SUM(order_items.quantity * order_items.unit_price) AS total_revenue
FROM order_items
JOIN products
  ON order_items.product_id = products.id
JOIN orders
  ON order_items.order_id = orders.id
GROUP BY products.category
ORDER BY total_revenue DESC;

-- TASK 3: Employees earning above their department average

SELECT
  employees.first_name,
  employees.last_name,
  departments.name AS department_name,
  employees.salary AS employee_salary,
  (
    SELECT AVG(e2.salary)
    FROM employees AS e2
    WHERE e2.department_id = employees.department_id
  ) AS department_average_salary
FROM employees
JOIN departments
  ON employees.department_id = departments.id
WHERE employees.salary > (
  SELECT AVG(e3.salary)
  FROM employees AS e3
  WHERE e3.department_id = employees.department_id
)
ORDER BY department_name,
         employee_salary DESC;

-- TASK 4: Cities with the most Gold loyalty customers

SELECT
  customers.city,
  COUNT(*) AS gold_customer_count
FROM customers
WHERE customers.loyalty_level = 'Gold'
GROUP BY customers.city
HAVING COUNT(*) > 0
ORDER BY gold_customer_count DESC,
         customers.city ASC;

-- TASK 4B (extension): Loyalty level distribution by city

SELECT
  city,
  loyalty_level,
  COUNT(*) AS customer_count
FROM customers
GROUP BY
  city,
  loyalty_level
HAVING
  COUNT(*) > 0
ORDER BY
  city ASC,
  loyalty_level ASC;

