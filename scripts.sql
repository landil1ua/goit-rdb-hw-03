-- 1.1) вибрати всі стовпчики (За допомогою wildcard “*”) з таблиці products
select * from products;

-- 1.2) вибрати тільки стовпчики name, phone з таблиці shippers
select name, phone from shippers;

-- 2) команда, за допомогою якої можна знайти середнє, максимальне та мінімальне значення стовпчика price таблички products
select
	avg(price) as avg_price,
    min(price) as min_price,
    max(price) as max_price
from products
;

-- 3) команда, за допомогою якої можна обрати унікальні значення колонок category_id та price таблиці products.
-- Оберіть порядок виведення на екран за спаданням значення price та виберіть тільки 10 рядків.
select distinct category_id, price
from products
order by price desc
limit 10
;

-- 4) команда, за допомогою якої можна знайти кількість продуктів (рядків), які знаходиться в цінових межах від 20 до 100
select count(*) from products
where price between 20 and 100
;


-- 5) команда, за допомогою якої можна знайти кількість продуктів (рядків) та середню ціну (price) у кожного постачальника (supplier_id)
select
	t1.name as supplier_name,
	count(*) as cnt_products,
    avg(price) as avg_price
from products t1
join suppliers t2
on t2.id = t1.supplier_id
group by 1
order by cnt_products desc, avg_price desc
;