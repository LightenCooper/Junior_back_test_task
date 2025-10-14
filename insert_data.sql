USE [StoreDB]
GO

-- 1. Заполняем категории. Добавим первый уровень категорий
INSERT INTO [dbo].[categories] ([category_name], [parent_id]) VALUES
('Бытовая_техника', NULL),
('Компьютеры', NULL);
GO


-- 2. Заполняем категории. Добавляем подкатегории второго уровня, используем подзапрос для parent_id
INSERT INTO [dbo].[categories] ([category_name], [parent_id]) VALUES
('Стиральные_машины', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Бытовая_техника')),
('Холодильники', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Бытовая_техника')),
('Телевизоры', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Бытовая_техника')),
('Ноутбуки', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Компьютеры')),
('Моноблоки', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Компьютеры'));
GO

-- 3. Заполняем категории. Добавляем подкатегории третьего уровня, используем подзапрос для parent_id
INSERT INTO [dbo].[categories] ([category_name], [parent_id]) VALUES
('Однокамерные', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Холодильники')),
('Двухкамерные', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Холодильники')),
('17"', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Ноутбуки')),
('19"', (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Ноутбуки'));
GO

-- 4. Заполняем товары. Используем подзапрос для category_id
INSERT INTO [dbo].[products] ([product_name],[quantity], [price], [category_id]) VALUES
('Стиральная_машина_1', 3, 100, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Стиральные_машины')),
('Стиральная_машина_2', 2, 150, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Стиральные_машины')),
('Холодильник_1', 4, 250, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Однокамерные')),
('Холодильник_2', 2, 200, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Двухкамерные')),
('Холодильник_3', 5, 300, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Двухкамерные')),
('Телевизор_1', 2, 185, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Телевизоры')),
('Ноутбук_1', 3, 225, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = '17"')),
('Ноутбук_2', 6, 285, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = '19"')),
('Моноблок_1', 2, 205, (SELECT [id] FROM [dbo].[categories] WHERE [category_name] = 'Моноблоки'));
GO

-- 5. Заполняем таблицу клиентов
INSERT INTO [dbo].[clients] ([name], [address]) VALUES
('ООО РОМАШКА', 'Москва, ул. Пушкина, дом 22'),
('ООО М-ГРУПП', 'Москва, пр-кт Андропова, дом 8'),
('ИП Петров Петр Петрович', 'Воронеж, ул. Баженова, дом 10');
GO

-- 6. Заполняем заказы клиентов
INSERT INTO [dbo].[orders] ([client_id]) VALUES
(1), (3), (2), (1);
GO

-- 7. Заполняем подробные данные о заказах клиентов
INSERT INTO [dbo].[orders_details] ([order_id], [product_id], [quantity]) VALUES
(1, 8, 2),
(1, 9, 1),
(2, 3, 2),
(2, 4, 2),
(2, 5, 3),
(3, 3, 1),
(3, 1, 2),
(4, 5, 2);
GO