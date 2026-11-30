use SharkStep;

-- Этап 4: Запрос для входа в приложение (пункт 2.5, 2.6, 3.17)
SELECT u.id, u.full_name, r.name AS role
FROM users u
JOIN roles r ON r.id = u.role_id
WHERE u.login = ? AND u.password = ?;

-- Этап 5: Запрос каталога товаров (пункты 2.7–2.11)
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id;

-- Этап 6: Поиск, фильтр и сортировка (пункт 3.6)
-- Вариант 1: Все условия вместе
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id
WHERE p.name LIKE CONCAT('%', ?, '%') AND p.supplier_id = ?
ORDER BY p.stock_qty DESC;

-- Этап 6.1: Только поиск (без фильтра и сортировки)
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id
WHERE p.name LIKE CONCAT('%', ?, '%');

-- Этап 6.2: Только фильтр по поставщику
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id
WHERE p.supplier_id = ?;

-- Этап 6.3: Только сортировка по остатку
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id
ORDER BY p.stock_qty DESC;

-- Этап 7: Справочники для выпадающих списков (пункт 3.7)
SELECT id, name FROM categories;
SELECT id, name FROM manufacturers;
SELECT id, name FROM suppliers;

-- Этап 7.1: Добавление товара (пункт 3.10)
INSERT INTO products
 (article, name, unit, price, discount, stock_qty, description, photo, category_id,
manufacturer_id, supplier_id)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);

-- Этап 7.2: Открыть товар для редактирования (пункт 3.12)
SELECT * FROM products WHERE id = ?;

-- Этап 7.3: Сохранить изменения (пункт 3.19)
UPDATE products
SET article=?, name=?, unit=?, price=?, discount=?, stock_qty=?, description=?, photo=?,
 category_id=?, manufacturer_id=?, supplier_id=?
WHERE id = ?;

-- Этап 8: Проверка защиты от удаления купленного товара (пункт 3.16)
-- 1. Проверяем, есть ли товар в заказах
SELECT COUNT(*) AS used_in_orders FROM prodorders WHERE product_id = ?;

-- 2. Если результат больше 0, следующий запрос должен выдать ошибку:
DELETE FROM products WHERE id = ?;