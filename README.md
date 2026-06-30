# Data Analytics Practice Projects

This repo has two small projects I built while learning Excel and SQL on my own — one is an Excel-based MIS dispatch tracker, the other is a basic SQL practice project on employee & sales data.

---

## 1. Dispatch_MIS_Tracker.xlsx (Excel Project)

I built this to practice MIS reporting. I used to work with dispatch/logistics data earlier, so I made this tracker to simulate how a daily dispatch report works in an e-commerce company — tracking orders, dispatch status, and delays.

**What's inside:**
- **RawData sheet** — Order ID, Customer Name, Order Date, Dispatch Date, Courier, Status, Delay (days)
- **CourierRef sheet** — reference table with courier service type & average TAT
- **Summary sheet** — total orders, on-time vs delayed %, courier-wise dispatch count (built using formulas, no manual pivoting needed)

**Key formulas used:**
- `IF()` / Nested `IF()` — status & delay logic
- `COUNTIF()` / `COUNTIFS()` — counting on-time, delayed, pending orders
- Conditional formatting — highlights delayed orders in red

**What I learned:** how to structure raw data so summaries update automatically, difference between using formulas vs manual reporting, and how conditional formatting + formulas make a report self-updating.

---

## 2. employee_sales_analysis.sql (SQL Project)

A simple SQL project where I created an Employee + Sales database and wrote queries to answer common business questions like "who sold the most" and "which products are top sellers."

**Tables:**
- `employees` — emp_id, name, department, join_date, salary
- `sales` — sale_id, emp_id, product, quantity, sale_amount, sale_date (linked via foreign key)

**Queries included:**
1. Employees in a specific department
2. Total sales per employee (JOIN + GROUP BY)
3. Top-selling product by quantity
4. Employees with sales above a threshold (HAVING)
5. Month-wise sales summary
6. Employees with no sales (LEFT JOIN)

**What I learned:** how JOINs connect related tables, difference between WHERE and HAVING, and using GROUP BY with aggregate functions like SUM().

---

These were both practice projects to get comfortable with real data instead of just theory.
