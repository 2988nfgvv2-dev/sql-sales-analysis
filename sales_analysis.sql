-- Создание таблицы
CREATE TABLE orders (
    id INTEGER,
    city TEXT,
    category TEXT,
    product_name TEXT,
    revenue INTEGER
);

-- Добавление данных
INSERT INTO orders VALUES
(1, 'Москва', 'Электроника', 'Наушники', 8000),
(2, 'СПб', 'Одежда', 'Худи', 3500),
(3, 'Казань', 'Дом', 'Лампа', 5000),
(4, 'Москва', 'Красота', 'Крем', 4200),
(5, 'Екатеринбург', 'Электроника', 'Мышка', 6000),
(6, 'Новосибирск', 'Одежда', 'Джинсы', 7000),
(7, 'СПб', 'Дом', 'Стул', 4500),
(8, 'Москва', 'Электроника', 'Клавиатура', 9000);

-- Все данные
SELECT * FROM orders;

-- Общая выручка
SELECT SUM(revenue) AS total_revenue
FROM orders;

-- Средняя выручка
SELECT AVG(revenue) AS average_revenue
FROM orders;

-- Топ категорий по выручке
SELECT category,
SUM(revenue) AS revenue
FROM orders
GROUP BY category
ORDER BY revenue DESC;

-- Количество заказов по городам
SELECT city,
COUNT(*) AS orders_count
FROM orders
GROUP BY city;

-- Самый дорогой товар
SELECT product_name,
MAX(revenue)
FROM orders;

-- Заказы с выручкой больше 5000
SELECT *
FROM orders
WHERE revenue > 5000;

-- Средняя выручка по категориям
SELECT category,
AVG(revenue) AS avg_revenue
FROM orders
GROUP BY category;

-- Сортировка по выручке
SELECT *
FROM orders
ORDER BY revenue DESC;
