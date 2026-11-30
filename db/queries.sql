use SharkStep;

-- Этап 4: Запрос для входа в приложение
SELECT u.id, u.full_name, r.name AS role
FROM users u
JOIN roles r ON r.id = u.role_id
WHERE u.login = ? AND u.password = ?;

-- Этап 5: Запрос каталога товаров
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id;

-- Этап 6: Поиск, фильтр и сортировка (совместно)
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id
WHERE p.name LIKE CONCAT('%', ?, '%') AND p.supplier_id = ?
ORDER BY p.stock_qty DESC;

-- Этап 6: Только поиск (без фильтра по поставщику)
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id
WHERE p.name LIKE CONCAT('%', ?, '%')
ORDER BY p.stock_qty DESC;

-- Этап 6: Только фильтр по поставщику (без поиска)
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id
WHERE p.supplier_id = ?
ORDER BY p.stock_qty DESC;

-- Этап 6: Только сортировка по остатку
SELECT p.id, p.article, p.name, p.unit, p.price, p.discount, p.stock_qty,
 p.description, p.photo,
 c.name AS category, m.name AS manufacturer, s.name AS supplier
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN manufacturers m ON m.id = p.manufacturer_id
JOIN suppliers s ON s.id = p.supplier_id
ORDER BY p.stock_qty DESC;

-- Этап 7: Справочники для выпадающих списков
SELECT id, name FROM categories;
SELECT id, name FROM manufacturers;
SELECT id, name FROM suppliers;

-- Этап 7: Добавление товара
INSERT INTO products
 (article, name, unit, price, discount, stock_qty, description, photo, category_id,
manufacturer_id, supplier_id)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);

-- Этап 7: Открыть товар для редактирования (заполнить все поля)
SELECT * FROM products WHERE id = ?;

-- Этап 7: Сохранить изменения
UPDATE products
SET article=?, name=?, unit=?, price=?, discount=?, stock_qty=?, description=?, photo=?,
 category_id=?, manufacturer_id=?, supplier_id=?
WHERE id = ?;

-- Этап 8: Проверка защиты от удаления купленного товара
SELECT COUNT(*) AS used_in_orders FROM prodorders WHERE product_id = ?;
-- Попытка удаления (должна выдать ошибку, если товар есть в prodorders)
DELETE FROM products WHERE id = ?;