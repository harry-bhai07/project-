-- ============================================
-- Employee & Sales Data Analysis - SQL Practice
-- ============================================

-- TABLE STRUCTURE
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    join_date DATE,
    salary INT
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    emp_id INT,
    product VARCHAR(50),
    quantity INT,
    sale_amount INT,
    sale_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- SAMPLE DATA
INSERT INTO employees VALUES
(1, 'Rahul Sharma', 'Sales', '2023-01-15', 28000),
(2, 'Priya Singh', 'Sales', '2023-03-10', 30000),
(3, 'Amit Kumar', 'Marketing', '2022-11-05', 32000),
(4, 'Neha Verma', 'Sales', '2023-06-20', 27000),
(5, 'Vikas Yadav', 'Marketing', '2023-02-01', 29000);

INSERT INTO sales VALUES
(101, 1, 'Laptop', 2, 90000, '2024-01-05'),
(102, 1, 'Mouse', 10, 5000, '2024-01-10'),
(103, 2, 'Keyboard', 5, 7500, '2024-01-12'),
(104, 4, 'Laptop', 1, 45000, '2024-02-01'),
(105, 2, 'Monitor', 3, 24000, '2024-02-15'),
(106, 1, 'Laptop', 1, 45000, '2024-03-01');


-- 1. All employees in Sales department
SELECT name, join_date, salary
FROM employees
WHERE department = 'Sales';


-- 2. Total sales amount by each employee
SELECT e.name, SUM(s.sale_amount) AS total_sales
FROM employees e
JOIN sales s ON e.emp_id = s.emp_id
GROUP BY e.name
ORDER BY total_sales DESC;


-- 3. Top-selling product by quantity
SELECT product, SUM(quantity) AS total_qty
FROM sales
GROUP BY product
ORDER BY total_qty DESC
LIMIT 1;


-- 4. Employees with total sales above 50,000
SELECT e.name, SUM(s.sale_amount) AS total_sales
FROM employees e
JOIN sales s ON e.emp_id = s.emp_id
GROUP BY e.name
HAVING SUM(s.sale_amount) > 50000;


-- 5. Month-wise sales summary
SELECT strftime('%Y-%m', sale_date) AS month, SUM(sale_amount) AS monthly_total
FROM sales
GROUP BY month
ORDER BY month;


-- 6. Employees with no recorded sales (LEFT JOIN)
SELECT e.name
FROM employees e
LEFT JOIN sales s ON e.emp_id = s.emp_id
WHERE s.sale_id IS NULL;
