USE company;

-- ДЗ 1 (спосіб 1): замовлені товари з клієнтами та часом транзакції; equijoin: таблиці через кому у FROM, зв'язки в WHERE
SELECT
    orders.orders_id AS 'Orders ID',
    product.product_name AS 'Product name',
    product.category AS 'Product category',
    invoice.invoice_id AS 'Invoice ID',
    invoice.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Customer last name',
    customer.first_name AS 'Customer first name'
FROM
    orders,
    product,
    invoice,
    customer
WHERE
    orders.product_id = product.product_id
    AND orders.invoice_id = invoice.invoice_id
    AND invoice.customer_id = customer.customer_id
ORDER BY
    orders.orders_id;

-- ДЗ 1 (спосіб 2): те саме через INNER JOIN ... ON, кожну умову з'єднання записано окремо
SELECT
    orders.orders_id AS 'Orders ID',
    product.product_name AS 'Product name',
    product.category AS 'Product category',
    invoice.invoice_id AS 'Invoice ID',
    invoice.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Customer last name',
    customer.first_name AS 'Customer first name'
FROM
    orders
JOIN
    product ON orders.product_id = product.product_id
JOIN
    invoice ON orders.invoice_id = invoice.invoice_id
JOIN
    customer ON invoice.customer_id = customer.customer_id
ORDER BY
    orders.orders_id;

-- ДЗ 1 (спосіб 3): через JOIN ... USING; запис коротший, бо стовпці зв'язку мають однакові назви
SELECT
    orders.orders_id AS 'Orders ID',
    product.product_name AS 'Product name',
    product.category AS 'Product category',
    invoice.invoice_id AS 'Invoice ID',
    invoice.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Customer last name',
    customer.first_name AS 'Customer first name'
FROM
    orders
JOIN
    product USING (product_id)
JOIN
    invoice USING (invoice_id)
JOIN
    customer USING (customer_id)
ORDER BY
    orders.orders_id;

-- ДЗ 1 (спосіб 4): через NATURAL JOIN; MySQL сам бере однойменні стовпці (product_id, invoice_id, customer_id)
SELECT
    orders.orders_id AS 'Orders ID',
    product.product_name AS 'Product name',
    product.category AS 'Product category',
    invoice.invoice_id AS 'Invoice ID',
    invoice.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Customer last name',
    customer.first_name AS 'Customer first name'
FROM
    orders
NATURAL JOIN
    product
NATURAL JOIN
    invoice
NATURAL JOIN
    customer
ORDER BY
    orders.orders_id;

-- ДЗ 1 (спосіб 5): LEFT JOIN для customer; показує всі замовлення, зокрема від неавторизованих клієнтів (там клієнт = NULL)
SELECT
    orders.orders_id AS 'Orders ID',
    product.product_name AS 'Product name',
    product.category AS 'Product category',
    invoice.invoice_id AS 'Invoice ID',
    invoice.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Customer last name',
    customer.first_name AS 'Customer first name'
FROM
    orders
JOIN
    product ON orders.product_id = product.product_id
JOIN
    invoice ON orders.invoice_id = invoice.invoice_id
LEFT JOIN
    customer ON invoice.customer_id = customer.customer_id
ORDER BY
    orders.orders_id;

-- ДЗ 2: працівники відділу Mercury і товари, які вони продали з 2023-07-01 по 2023-10-01 (з'єднано шість таблиць)
SELECT
    orders.orders_id AS 'Orders ID',
    employee.last_name AS 'Employee last name',
    employee.first_name AS 'Employee first name',
    department.department_name AS 'Department',
    product.product_name AS 'Product name',
    product.category AS 'Product category',
    invoice.invoice_id AS 'Invoice ID',
    invoice.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Customer last name',
    customer.first_name AS 'Customer first name'
FROM
    orders
JOIN
    product ON orders.product_id = product.product_id
JOIN
    invoice ON orders.invoice_id = invoice.invoice_id
JOIN
    employee ON invoice.employee_id = employee.employee_id
JOIN
    department ON employee.department_id = department.department_id
LEFT JOIN
    customer ON invoice.customer_id = customer.customer_id
WHERE
    department.department_name = 'Mercury'
    AND invoice.transaction_moment BETWEEN '2023-07-01' AND '2023-10-01'
ORDER BY
    orders.orders_id;

-- ДЗ 3: усі клієнти, клієнти без замовлень і замовлення без клієнтів; FULL JOIN у MySQL немає, тому LEFT JOIN + UNION + RIGHT JOIN
SELECT
    c.customer_id AS 'Customer ID',
    c.last_name AS 'Last Name',
    c.first_name AS 'First Name',
    i.invoice_id AS 'Invoice ID',
    i.transaction_moment AS 'Transaction Moment'
FROM
    customer AS c
LEFT JOIN
    invoice AS i ON c.customer_id = i.customer_id
UNION
SELECT
    c.customer_id AS 'Customer ID',
    c.last_name AS 'Last Name',
    c.first_name AS 'First Name',
    i.invoice_id AS 'Invoice ID',
    i.transaction_moment AS 'Transaction Moment'
FROM
    customer AS c
RIGHT JOIN
    invoice AS i ON c.customer_id = i.customer_id
ORDER BY
    `Invoice ID`;
