USE company;

-- Task 4.1: Виводиться повна інформація про всіх зареєстрованих клієнтів компанії. Отриманий список відсортовано за прізвищем в алфавітному порядку.
SELECT *
FROM customer
ORDER BY last_name ASC;

-- Task 4.2: Вибираються лише унікальні назви виробників техніки без дублікатів із таблиці товарів. Результат впорядковано за алфавітом.
SELECT DISTINCT manufacture
FROM product
ORDER BY manufacture ASC;

-- Task 4.3: Отримується коротка інформація (назва, виробник, категорія, тип та ціна) про всі товари бренду 'DELL'. Список відсортовано за назвою продукту в алфавітному порядку.
SELECT
    product_name,
    manufacture,
    category,
    product_type,
    price
FROM
    product
WHERE
    manufacture = 'DELL'
ORDER BY
    product_name ASC;

-- Task 4.4: Виводяться контактні та особисті дані клієнтів-жінок, які народилися в період з 1990 по 2000 рік включно. Записи відсортовано за прізвищем в алфавітному порядку.
SELECT
    first_name,
    last_name,
    gender,
    birth_date,
    phone_number
FROM
    customer
WHERE
    gender = 'F'
    AND birth_date BETWEEN '1990-01-01' AND '2000-12-31'
ORDER BY
    last_name ASC;

-- Task 4.5: Відбираються всі ноутбуки, які є в наявності на складі та мають накопичувач об'ємом 512 ГБ. Пошук обсягу пам'яті виконується за шаблоном у полі опису товару.
SELECT *
FROM product
WHERE
    category = 'NOTEBOOK'
    AND amount > 0
    AND product_description LIKE '%512GB%';

-- Task 4.6: Знаходяться наявні на складі ноутбуки або настільні комп'ютери, оснащені накопичувачем на 512 ГБ або 1 ТБ. Логічні умови згруповані дужками для коректної фільтрації.
SELECT *
FROM product
WHERE
    amount > 0
    AND (category = 'NOTEBOOK' OR category = 'Desktops')
    AND (product_description LIKE '%512GB%' OR product_description LIKE '%1TB%');

-- Task 4.7: Виводяться всі рахунки-фактури (інвойси), оформлені без прив'язки до зареєстрованого клієнта. Для перевірки відсутності ідентифікатора покупця використовується оператор IS NULL.
SELECT *
FROM invoice
WHERE
    customer_id IS NULL;
