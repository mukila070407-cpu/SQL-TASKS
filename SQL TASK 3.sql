CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2) CHECK (salary > 0)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);
CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT CHECK (quantity > 0),
    unit_price DECIMAL(10,2) CHECK (unit_price > 0),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) CHECK (amount > 0),
    payment_date DATE DEFAULT CURRENT_DATE,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';
INSERT INTO Customers
(customer_id, name, email, city, registration_date)
VALUES
(1, 'Arun', 'arun@gmail.com', 'Chennai', '2025-01-10'),
(2, 'Priya', 'priya@gmail.com', 'Coimbatore', '2025-02-15'),
(3, 'Karthik', 'karthik@gmail.com', 'Chennai', '2025-03-20'),
(4, 'Divya', 'divya@gmail.com', 'Madurai', '2025-04-12'),
(5, 'Ravi', 'ravi@gmail.com', 'Salem', '2025-05-18'),
(6, 'Meena', 'meena@gmail.com', 'Chennai', '2025-06-22'),
(7, 'Suresh', 'suresh@gmail.com', 'Trichy', '2025-07-14'),
(8, 'Anitha', 'anitha@gmail.com', 'Madurai', '2025-08-09'),
(9, 'Vijay', 'vijay@gmail.com', 'Coimbatore', '2025-09-11'),
(10, 'Sneha', 'sneha@gmail.com', 'Chennai', '2025-10-25');
SELECT * FROM Customers;
INSERT INTO Products
(product_id, product_name, category, price, stock)
VALUES
(101, 'Laptop', 'Electronics', 45000, 20),
(102, 'Mobile', 'Electronics', 15000, 30),
(103, 'Headphones', 'Electronics', 2000, 50),
(104, 'Keyboard', 'Accessories', 1200, 40),
(105, 'Mouse', 'Accessories', 800, 60),
(106, 'Chair', 'Furniture', 5000, 15),
(107, 'Table', 'Furniture', 7000, 10),
(108, 'Watch', 'Accessories', 3000, 25);
SELECT * FROM Products;
INSERT INTO Employees
(employee_id, name, department, salary)
VALUES
(201, 'Ramesh', 'Sales', 25000),
(202, 'Lakshmi', 'HR', 30000),
(203, 'Sanjay', 'IT', 45000),
(204, 'Kavitha', 'Finance', 35000),
(205, 'Manoj', 'Sales', 28000);
SELECT * FROM Employees;
INSERT INTO Orders
(order_id, customer_id, order_date, status)
VALUES
(301, 1, '2025-01-15', 'Completed'),
(302, 2, '2025-02-20', 'Completed'),
(303, 3, '2025-03-10', 'Pending'),
(304, 4, '2025-04-18', 'Completed'),
(305, 5, '2025-05-22', 'Cancelled'),
(306, 6, '2025-06-12', 'Completed'),
(307, 7, '2025-07-25', 'Pending'),
(308, 8, '2025-08-14', 'Completed'),
(309, 9, '2025-09-19', 'Completed'),
(310, 10, '2025-10-28', 'Pending');
SELECT * FROM Orders;
INSERT INTO Order_Items
(item_id, order_id, product_id, quantity, unit_price)
VALUES
(401, 301, 101, 1, 45000),
(402, 301, 103, 2, 2000),
(403, 302, 102, 1, 15000),
(404, 302, 105, 2, 800),
(405, 303, 104, 1, 1200),
(406, 303, 108, 1, 3000),
(407, 304, 106, 2, 5000),
(408, 304, 105, 1, 800),
(409, 305, 107, 1, 7000),
(410, 306, 101, 1, 45000),
(411, 306, 108, 2, 3000),
(412, 307, 103, 3, 2000),
(413, 308, 102, 2, 15000),
(414, 309, 104, 2, 1200),
(415, 310, 106, 1, 5000);
SELECT * FROM Order_Items;
ALTER TABLE Products
ALTER COLUMN price TYPE DECIMAL(12,2);
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'products';
ALTER TABLE Customers
RENAME COLUMN name TO customer_name;
SELECT * FROM Customers;
UPDATE Products
SET price = price * 1.10
WHERE category = 'Electronics';
SELECT product_id, product_name, category, price
FROM Products
WHERE category = 'Electronics';
DELETE FROM Payments
WHERE order_id IN (
    SELECT order_id
    FROM Orders
    WHERE status = 'Cancelled'
);
DELETE FROM Order_Items
WHERE order_id IN (
    SELECT order_id
    FROM Orders
    WHERE status = 'Cancelled'
);
DELETE FROM Orders
WHERE status = 'Cancelled';
SELECT * FROM Orders;
INSERT INTO Products
(product_id, product_name, category, price, stock)
VALUES
(109, 'Printer', 'Electronics', 12000, 15);
SELECT * FROM Products
WHERE product_id = 109;
UPDATE Products
SET price = 13500
WHERE product_id = 109;
SELECT * FROM Products
WHERE product_id = 109;
SELECT *
FROM Customers
WHERE city = 'Chennai';
SELECT *
FROM Products
WHERE price BETWEEN 500 AND 5000;
SELECT city, COUNT(*) AS total_customers
FROM Customers
GROUP BY city;
SELECT
    AVG(price) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM Products;
SELECT SUM(quantity * unit_price) AS total_revenue
FROM Order_Items;
SELECT UPPER(customer_name) AS uppercase_name
FROM Customers;
SELECT
    order_id,
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month
FROM Orders;
SELECT
    customer_id,
    customer_name,
    registration_date,
    CURRENT_DATE - registration_date AS days_since_registration
FROM Customers;
SELECT *
FROM Customers
WHERE customer_name ILIKE '%a%';
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(order_id) AS total_orders
FROM Orders
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY order_year, order_month;
SELECT
    Customers.customer_id,
    Customers.customer_name,
    Orders.order_id,
    Orders.order_date,
    Orders.status
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;
SELECT
    Customers.customer_id,
    Customers.customer_name,
    Orders.order_id,
    Orders.order_date,
    Orders.status
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;
SELECT
    Products.product_name,
    Order_Items.quantity
FROM Products
INNER JOIN Order_Items
ON Products.product_id = Order_Items.product_id;
SELECT
    Customers.customer_id,
    Customers.customer_name
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;
SELECT
    product_id,
    product_name,
    price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > (
    SELECT AVG(order_count)
    FROM (
        SELECT COUNT(order_id) AS order_count
        FROM Orders
        GROUP BY customer_id
    ) AS customer_orders
);
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_purchase_amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
INNER JOIN Order_Items oi
ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM Products p
LEFT JOIN Order_Items oi
ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
WITH CustomerPurchases AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_purchase
    FROM Customers c
    INNER JOIN Orders o
    ON c.customer_id = o.customer_id
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM CustomerPurchases
WHERE total_purchase > 20000;
WITH CustomerSales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM Customers c
    INNER JOIN Orders o
    ON c.customer_id = o.customer_id
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM CustomerSales
ORDER BY total_sales DESC
LIMIT 5;
WITH MonthlyRevenue AS (
    SELECT
        EXTRACT(YEAR FROM o.order_date) AS order_year,
        EXTRACT(MONTH FROM o.order_date) AS order_month,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM Orders o
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY
        EXTRACT(YEAR FROM o.order_date),
        EXTRACT(MONTH FROM o.order_date)
)
SELECT *
FROM MonthlyRevenue
ORDER BY order_year, order_month;
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.quantity) AS total_quantity
    FROM Products p
    INNER JOIN Order_Items oi
    ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT *
FROM ProductSales
WHERE total_quantity > (
    SELECT AVG(total_quantity)
    FROM ProductSales
);
WITH CustomerOrders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM Orders
    GROUP BY customer_id
),
CustomerRevenue AS (
    SELECT
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM Orders o
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY o.customer_id
)
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(co.total_orders, 0) AS total_orders,
    COALESCE(cr.total_revenue, 0) AS total_revenue
FROM Customers c
LEFT JOIN CustomerOrders co
ON c.customer_id = co.customer_id
LEFT JOIN CustomerRevenue cr
ON c.customer_id = cr.customer_id;
SELECT
    employee_id,
    name,
    department,
    salary,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS average_department_salary
FROM Employees;
SELECT
    product_id,
    product_name,
    price,
    RANK() OVER (
        ORDER BY price DESC
    ) AS product_rank
FROM Products;
SELECT
    employee_id,
    name,
    department,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM Employees;
SELECT
    o.order_id,
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS order_revenue,
    SUM(SUM(oi.quantity * oi.unit_price)) OVER (
        ORDER BY o.order_date, o.order_id
    ) AS running_total_revenue
FROM Orders o
INNER JOIN Order_Items oi
ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date
ORDER BY o.order_date, o.order_id;
SELECT *
FROM (
    SELECT
        c.customer_id,
        c.customer_name,
        o.order_id,
        o.order_date,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_id
            ORDER BY o.order_date DESC
        ) AS row_num
    FROM Customers c
    INNER JOIN Orders o
    ON c.customer_id = o.customer_id
) AS LatestOrders
WHERE row_num = 1;
SELECT
    product_id,
    product_name,
    category,
    price,
    RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS category_rank
FROM Products;
WITH MonthlyRevenue AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS month,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM Orders o
    INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
    GROUP BY DATE_TRUNC('month', o.order_date)
)
SELECT
    month,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY month
    ) AS previous_month_revenue
FROM MonthlyRevenue
ORDER BY month;
CREATE VIEW Customer_Order_Summary AS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_purchase_amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
LEFT JOIN Order_Items oi
ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name;
SELECT * FROM Customer_Order_Summary;
CREATE VIEW Product_Stock_Status AS
SELECT
    product_id,
    product_name,
    category,
    stock,
    CASE
        WHEN stock = 0 THEN 'Out of Stock'
        WHEN stock <= 10 THEN 'Low Stock'
        ELSE 'Available'
    END AS stock_status
FROM Products;
SELECT * FROM Product_Stock_Status;
CREATE VIEW Monthly_Revenue AS
SELECT
    EXTRACT(YEAR FROM o.order_date) AS order_year,
    EXTRACT(MONTH FROM o.order_date) AS order_month,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Orders o
INNER JOIN Order_Items oi
ON o.order_id = oi.order_id
GROUP BY
    EXTRACT(YEAR FROM o.order_date),
    EXTRACT(MONTH FROM o.order_date);
	SELECT *
FROM Monthly_Revenue
ORDER BY order_year, order_month;
SELECT *
FROM Customer_Order_Summary
ORDER BY total_purchase_amount DESC;
SELECT *
FROM Product_Stock_Status
ORDER BY stock ASC;
SELECT *
FROM Monthly_Revenue
ORDER BY total_revenue DESC;
CREATE OR REPLACE PROCEDURE GetCustomerOrders(
    IN p_customer_id INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Customers
        WHERE customer_id = p_customer_id
    ) THEN
        RAISE EXCEPTION 'Customer ID does not exist';
    END IF;

    SELECT *
    FROM Orders
    WHERE customer_id = p_customer_id;
END;
$$;
CREATE OR REPLACE PROCEDURE GetCustomerOrders(
    IN p_customer_id INT,
    INOUT p_result REFCURSOR
)
LANGUAGE plpgsql
AS $$
BEGIN
    OPEN p_result FOR
    SELECT *
    FROM Orders
    WHERE customer_id = p_customer_id;
END;
$$;
CREATE OR REPLACE PROCEDURE UpdateProductPrice(
    IN p_product_id INT,
    IN p_percentage NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_percentage <= -100 THEN
        RAISE EXCEPTION 'Invalid percentage';
    END IF;

    UPDATE Products
    SET price = price + (price * p_percentage / 100)
    WHERE product_id = p_product_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Product ID not found';
    END IF;
END;
$$;
CALL UpdateProductPrice(101, 10);
CALL UpdateProductPrice(101, -10);
CREATE OR REPLACE PROCEDURE RegisterNewOrder(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_quantity INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_order_id INT;
    v_price NUMERIC;
    v_stock INT;
BEGIN
    IF p_quantity <= 0 THEN
        RAISE EXCEPTION 'Quantity must be greater than zero';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM Customers
        WHERE customer_id = p_customer_id
    ) THEN
        RAISE EXCEPTION 'Customer not found';
    END IF;

    SELECT price, stock
    INTO v_price, v_stock
    FROM Products
    WHERE product_id = p_product_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Product not found';
    END IF;

    IF v_stock < p_quantity THEN
        RAISE EXCEPTION 'Insufficient stock';
    END IF;

    INSERT INTO Orders (customer_id, order_date, status)
    VALUES (p_customer_id, CURRENT_DATE, 'Pending')
    RETURNING order_id INTO v_order_id;

    INSERT INTO Order_Items (
        order_id, product_id, quantity, unit_price
    )
    VALUES (
        v_order_id, p_product_id, p_quantity, v_price
    );

    UPDATE Products
    SET stock = stock - p_quantity
    WHERE product_id = p_product_id;

END;
$$;
BEGIN;
CALL GetCustomerOrders(1, 'customer_orders');
FETCH ALL FROM customer_orders;
COMMIT;
CALL UpdateProductPrice(101, 10);
CALL RegisterNewOrder(1, 101, 2);
BEGIN;

CALL RegisterNewOrder(1, 101, 2);

COMMIT;
ROLLBACK;
CREATE OR REPLACE FUNCTION ReduceProductStock()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE Products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;

    RETURN NEW;
END;
$$;
CREATE TRIGGER trg_reduce_stock
AFTER INSERT ON Order_Items
FOR EACH ROW
EXECUTE FUNCTION ReduceProductStock();
INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price)
VALUES (1, 101, 2, 500);
SELECT product_id, product_name, stock
FROM Products
WHERE product_id = 101;
CREATE OR REPLACE FUNCTION CheckProductStock()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    available_stock INT;
BEGIN
    SELECT stock
    INTO available_stock
    FROM Products
    WHERE product_id = NEW.product_id;

    IF available_stock IS NULL THEN
        RAISE EXCEPTION 'Product not found';
    END IF;

    IF NEW.quantity <= 0 THEN
        RAISE EXCEPTION 'Quantity must be greater than zero';
    END IF;

    IF available_stock < NEW.quantity THEN
        RAISE EXCEPTION 'Insufficient stock available';
    END IF;

    RETURN NEW;
END;
$$;
CREATE TRIGGER trg_check_stock
BEFORE INSERT ON Order_Items
FOR EACH ROW
EXECUTE FUNCTION CheckProductStock();
INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price)
VALUES (1, 101, 10000, 500);
ERROR:Insufficient stock available
SELECT product_id, product_name, stock
FROM Products
WHERE product_id = 101;
ALTER TABLE Products
ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;	
CREATE OR REPLACE FUNCTION UpdateProductTimestamp()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;
CREATE TRIGGER trg_update_timestamp
BEFORE UPDATE ON Products
FOR EACH ROW
EXECUTE FUNCTION UpdateProductTimestamp();
UPDATE Products
SET price = price + 100
WHERE product_id = 101;
SELECT product_id, product_name, price, updated_at
FROM Products
WHERE product_id = 101;
CREATE TABLE Product_Price_Audit (
    audit_id SERIAL PRIMARY KEY,
    product_id INT,
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM Product_Price_Audit;
CREATE OR REPLACE FUNCTION AuditProductPrice()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO Product_Price_Audit
        (product_id, old_price, new_price, changed_at)
        VALUES
        (OLD.product_id, OLD.price, NEW.price, CURRENT_TIMESTAMP);
    END IF;

    RETURN NEW;
END;
$$;
CREATE TRIGGER trg_product_price_audit
AFTER UPDATE ON Products
FOR EACH ROW
EXECUTE FUNCTION AuditProductPrice();
UPDATE Products
SET price = price + 100
WHERE product_id = 101;
SELECT * FROM Product_Price_Audit;
SELECT
    c.customer_id,
    c.name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC
LIMIT 5;
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Products p
JOIN Order_Items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 1;
SELECT
    p.product_id,
    p.product_name,
    p.stock,
    SUM(oi.quantity) AS total_sold
FROM Products p
JOIN Order_Items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.stock
HAVING
    p.stock < 10
    AND SUM(oi.quantity) > 50
ORDER BY total_sold DESC;
SELECT
    employee_id,
    name,
    department,
    salary
FROM Employees
WHERE department IN (
    SELECT department
    FROM Employees
    GROUP BY department
    HAVING AVG(salary) > (
        SELECT AVG(salary)
        FROM Employees
    )
);
SELECT
    c.customer_id,
    c.name,
    c.email,
    c.city
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.customer_id = c.customer_id
    AND o.order_date >= CURRENT_DATE - INTERVAL '90 days'
);
SELECT
    TO_CHAR(o.order_date, 'YYYY-MM') AS month,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Orders o
JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY total_revenue DESC
LIMIT 1;
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Products p
JOIN Order_Items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
OFFSET 1 LIMIT 1;
WITH CustomerSales AS (
    SELECT
        c.customer_id,
        c.name,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM Customers c
    JOIN Orders o
        ON c.customer_id = o.customer_id
    JOIN Order_Items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.name
)

SELECT
    customer_id,
    name,
    total_orders,
    total_spending,
    RANK() OVER (
        ORDER BY total_spending DESC
    ) AS customer_rank
FROM CustomerSales
ORDER BY customer_rank;
SELECT
    employee_id,
    name,
    department,
    salary
FROM
(
    SELECT
        employee_id,
        name,
        department,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM Employees
) AS ranked_employees
WHERE salary_rank = 3;
WITH MonthlyOrders AS (
    SELECT DISTINCT
        customer_id,
        DATE_TRUNC('month', order_date) AS order_month
    FROM Orders
),

RankedOrders AS (
    SELECT
        customer_id,
        order_month,
        LAG(order_month, 1) OVER (
            PARTITION BY customer_id
            ORDER BY order_month
        ) AS previous_month,

        LAG(order_month, 2) OVER (
            PARTITION BY customer_id
            ORDER BY order_month
        ) AS two_months_before
    FROM MonthlyOrders
)

SELECT DISTINCT
    c.customer_id,
    c.name
FROM RankedOrders r
JOIN Customers c
    ON r.customer_id = c.customer_id
WHERE
    previous_month = order_month - INTERVAL '1 month'
    AND two_months_before = order_month - INTERVAL '2 months';
	SELECT
    email,
    COUNT(*) AS duplicate_count
FROM Customers
GROUP BY email
HAVING COUNT(*) > 1;
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(oi.quantity) AS total_sold
    FROM Products p
    JOIN Order_Items oi
        ON p.product_id = oi.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),

RankedProducts AS (
    SELECT
        *,
        RANK() OVER (
            PARTITION BY category
            ORDER BY total_sold DESC
        ) AS sales_rank
    FROM ProductSales
)

SELECT
    product_id,
    product_name,
    category,
    total_sold
FROM RankedProducts
WHERE sales_rank = 1;
-- Start transaction
BEGIN;

-- Update product price
UPDATE Products
SET price = price + 100
WHERE product_id = 101;

-- Check updated price
SELECT *
FROM Products
WHERE product_id = 101;

-- Save changes
COMMIT;
BEGIN;

UPDATE Products
SET price = price + 500
WHERE product_id = 101;

-- Cancel the changes
ROLLBACK;