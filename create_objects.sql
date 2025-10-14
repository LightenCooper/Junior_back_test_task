/* 
Комментарий к проекту системы
На этапе проектирования обдумывала реализацию следующих решений:
1. Поле даты заказа
2. Фиксация цены товара на момент заказа
3. Настройка параметров удаления/обновления
4. Констрейнты
Однако эти решения ориентированы на бизнес-логику и поэтому не включены в проект.
*/

CREATE DATABASE [StoreDB]
GO

USE [StoreDB]
GO

-- Создание дерева категорий с возможностью бесконечной вложенности
CREATE TABLE [dbo].[categories](
	[id] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[category_name] [nvarchar](100) NOT NULL,
	[parent_id] [int] NULL,
 CONSTRAINT [FK_categories_parent] FOREIGN KEY ([parent_id]) REFERENCES [dbo].[categories]([id])
)
GO

-- Создание номенклатуры - после дерева категорий, чтобы связать товар с категорией по внешнему ключу
CREATE TABLE [dbo].[products](
	[id] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[product_name] [nvarchar](255) NOT NULL, -- 255 должно хватить для большинства наименований номенклатуры 
	[quantity] [int] NOT NULL,
	[price] [decimal](10, 2) NOT NULL,
	[category_id] [int] NOT NULL,
 CONSTRAINT [FK_products_category] FOREIGN KEY ([category_id]) REFERENCES [dbo].[categories]([id])
)
GO

-- Создание таблицы клиентов
CREATE TABLE [dbo].[clients](
	[id] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[name] [nvarchar](255) NOT NULL, -- для ФИО хватило бы и 100 символов, но Наименование подразумевает организацию, а их названия могут быть длинными
	[address] [nvarchar] (255) NOT NULL
)
GO

-- Создание таблицы заказов покупателей
CREATE TABLE [dbo].[orders](
	[id] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[client_id] [int] NOT NULL,
	CONSTRAINT [FK_clients_order] FOREIGN KEY ([client_id]) REFERENCES [dbo].[clients]([id])
)
GO

-- Создание детализированной таблицы заказов, что позволяет в один заказ вложить множество товаров
CREATE TABLE [dbo].[orders_details](
	[id] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
	[order_id] [int] NOT NULL,
	[product_id] [int] NOT NULL,
	[quantity] [int] NOT NULL,
	CONSTRAINT [FK_details_order] FOREIGN KEY ([order_id]) REFERENCES [dbo].[orders]([id]),
	CONSTRAINT [FK_details_product] FOREIGN KEY ([product_id]) REFERENCES [dbo].[products]([id])
)
GO