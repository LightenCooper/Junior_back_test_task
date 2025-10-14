-- Для меня неявным было значение "сумма товаров", поэтому посчитала количество и стоимость
SELECT
        [dbo].[clients].name as 'Наименование клиента'    ,
        SUM ([dbo].[orders_details].quantity) as 'Сумма (quantity)'    ,
        SUM ([dbo].[orders_details].quantity * [dbo].[products].price) as 'Сумма (price)' 
    FROM
        [StoreDB].[dbo].[orders_details] 
    JOIN
        [dbo].[products] 
            ON [dbo].[orders_details].product_id = [dbo].[products].id 
    JOIN
        [dbo].[orders] 
            ON [dbo].[orders_details].order_id = [dbo].[orders].id 
    JOIN
        [dbo].[clients] 
            ON [dbo].[orders].client_id = [dbo].[clients].id  
    GROUP BY
        [dbo].[clients].name
