-- Запрос, который получилось написать самостоятельно
SELECT 
    c.category_name as 'Категория номенклатуры',
    (SELECT COUNT(*) FROM categories AS s
     WHERE s.parent_id = c.id) AS 'Количество подкатегорий 1-го уровня'
FROM categories AS c


-- Запрос, который написала с помощью мужа
-- Создаем временную таблицу для иерархии
CREATE TABLE #CategoryHierarchy (
    id INT,
    category_name NVARCHAR(255),
    parent_id INT,
    level INT,
    hierarchy_path NVARCHAR(MAX),
    hierarchy_id_path NVARCHAR(MAX)
);


-- Вставляем корневые категории
INSERT INTO #CategoryHierarchy
SELECT 
    id,
    category_name,
    parent_id,
    0,
    category_name,
    id
FROM [StoreDB].[dbo].[categories]
WHERE parent_id IS NULL;


-- Расширяем иерархию через цикл
DECLARE @level INT = 0;
DECLARE @space nvarchar(255) = '';
WHILE @@ROWCOUNT > 0
BEGIN
    SET @level += 1; 
    SET @space +='         ';
    print @space
    INSERT INTO #CategoryHierarchy
    SELECT 
        c.id,
        c.category_name,
        c.parent_id,
        @level,
        CAST(@space + c.category_name AS NVARCHAR(MAX)),
        CAST(ch.hierarchy_id_path + '.' + CAST(c.id AS NVARCHAR(10)) AS NVARCHAR(MAX))
    FROM [StoreDB].[dbo].[categories] c
    INNER JOIN #CategoryHierarchy ch ON c.parent_id = ch.id
    WHERE ch.level = @level - 1;
END;


-- Подсчитываем количество дочерних элементов
SELECT 
    ch.hierarchy_path as 'Категория номенклатуры',
    ISNULL(cc.child_count, 0) AS 'Количество подкатегорий 1-го уровня'
FROM #CategoryHierarchy ch
LEFT JOIN (
    SELECT 
        parent_id ,
        COUNT(*) AS child_count
    FROM [StoreDB].[dbo].[categories]
    WHERE parent_id IS NOT NULL
    GROUP BY parent_id
) cc ON ch.id = cc.parent_id
ORDER BY ch.hierarchy_id_path;


-- Удаляем временную таблицу
DROP TABLE #CategoryHierarchy;
