USE company;

-- 5.1: Вибираємо керівників компанії (посади CEO та Manager) і даємо стовпцям зрозумілі назви через псевдоніми AS
SELECT
    employee_id "Manager ID",
    last_name "Manager Last Name",
    first_name 'Manager First Name',
    position 'Manager Title',
    employment_date AS 'Manager Hire Date'
FROM
    employee AS Managers
WHERE
    position IN ('CEO', 'Manager');

-- 5.2: Працівники разом зі своїми керівниками: таблицю employee з'єднуємо саму з собою (self join)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    e.employment_date AS 'Employee Hire Date',
    e.manager_id "Employee Manager ID",
    m.employee_id "Manager ID",
    m.last_name "Manager Last Name",
    m.first_name 'Manager First Name',
    m.position 'Manager Title',
    m.employment_date AS 'Manager Hire Date'
FROM
    employee AS e,
    employee AS m
WHERE
    e.manager_id = m.employee_id;

-- 5.3: Працівники та назви їхніх департаментів: equijoin, зв'язок між таблицями задано в WHERE
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    e.department_id "Employee Department ID",
    d.department_id "Department ID",
    d.department_name "Department name"
FROM
    employee AS e,
    department AS d
WHERE
    e.department_id = d.department_id;

-- 5.4: Працівники, які оформлювали продажі: INNER JOIN з умовою з'єднання в ON
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.transaction_moment 'Transaction moment'
FROM
    employee AS e
JOIN
    invoice AS i
ON
    e.employee_id = i.employee_id
ORDER BY
    i.transaction_moment;

-- 5.4 (варіант 2): той самий результат через JOIN ... USING; запис коротший, бо стовпець зв'язку в обох таблицях називається однаково
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.transaction_moment 'Transaction moment'
FROM
    employee AS e
JOIN
    invoice AS i
USING (employee_id)
ORDER BY
    i.transaction_moment;

-- 5.5: Той самий результат через NATURAL JOIN: MySQL сам з'єднує таблиці за однойменними стовпцями (тут employee_id), тому умову не пишемо
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.transaction_moment 'Transaction moment'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
ORDER BY
    i.transaction_moment;

-- 5.6: Працівники, їхні продажі та клієнти (три таблиці). employee й invoice з'єднано через NATURAL JOIN, а customer додано через USING (customer_id): у employee та customer однакові first_name і last_name, тож NATURAL JOIN помилково зіставив би ще й їх
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.employee_id "Invoice Employee ID",
    i.invoice_id 'Invoice',
    i.customer_id 'Invoice Customer ID',
    i.transaction_moment 'Transaction moment',
    c.customer_id 'Customer ID',
    c.last_name 'Customer Last Name',
    c.first_name 'Customer First Name'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
JOIN
    customer AS c
USING (customer_id)
ORDER BY
    i.transaction_moment;

-- 5.7: Продажі неавторизованим клієнтам: LEFT JOIN зберігає всі продажі, а WHERE customer_id IS NULL залишає лише ті, де клієнта немає
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    i.invoice_id 'Invoice',
    i.customer_id 'Invoice Customer ID',
    i.transaction_moment 'Transaction moment',
    c.customer_id 'Customer ID',
    c.last_name 'Customer Last Name',
    c.first_name 'Customer First Name'
FROM
    employee AS e
NATURAL JOIN
    invoice AS i
LEFT JOIN
    customer AS c
USING (customer_id)
WHERE customer_id IS NULL
ORDER BY
    i.transaction_moment;

-- 5.8: Організаційна структура компанії: RIGHT JOIN зберігає всіх працівників, навіть без департаменту, а LEFT JOIN — навіть без керівника
SELECT
-- Employee as e
    e.employee_id 'Employee id',
    e.last_name 'Employee Last Name',
    e.first_name 'Employee First Name',
    e.position 'Employee position',
    e.manager_id 'Employee Manager Id',
    e.department_id 'Employee department_id',
-- Manager as m
    m.employee_id 'Manager ID',
    m.last_name 'Manager Last Name',
    m.first_name 'Manager First Name',
    m.position 'Manager position',
    m.department_id 'Manager Department Id',
-- department
    d.department_id 'Department ID',
    d.department_name 'Department Name',
    d.city 'Department City'
FROM
    department AS d
RIGHT JOIN
    employee AS e
ON
    e.department_id = d.department_id
LEFT JOIN
    employee AS m
ON e.manager_id = m.employee_id;

-- 5.9: Хто з працівників може / не може консультувати: UNION складає результати двох SELECT в одну таблицю, рядок під рядком
SELECT
    employee_id,
    first_name,
    last_name,
    position,
    'Consulting' as Responsibility
FROM
    employee
WHERE
    position LIKE '%Consultant%'
UNION
SELECT
    employee_id,
    first_name,
    last_name,
    position, 'Not Consulting'
FROM
    employee
WHERE
    position NOT LIKE '%Consultant%'
ORDER BY last_name;
