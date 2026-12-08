# Мини проект 2,   Задание №2
create table T_TAB1 (
ID INT UNIQUE primary key auto_increment,
GOODS_TYPE VARCHAR(100),
QUANTITY INT,
AMOUNT INT,
SELLER_NAME VARCHAR(100));

insert into T_TAB1 (ID, GOODS_TYPE, QUANTITY, AMOUNT, SELLER_NAME)
values
(1, 'MOBILE PHONE', 2, 400000, 'MIKE'),
(2, 'KEYBOARD', 1, 10000, 'MIKE'),
(3, 'MOBILE PHONE', 1, 50000, 'JANE'),
(4, 'MONITOR', 1, 110000, 'JOE'),
(5, 'MONITOR', 2, 80000, 'JANE'),
(6, 'MOBILE PHONE', 1, 130000, 'JOE'),
(7, 'MOBILE PHONE', 1, 60000, 'ANNA'),
(8, 'PRINTER', 1, 90000, 'ANNA'),
(9, 'KEYBOARD', 2, 10000, 'ANNA'),
(10, 'PRINTER', 1, 80000, 'MIKE');

create table T_TAB2 (
ID INT UNIQUE primary key auto_increment,
NAME VARCHAR(100),
SALARY INT,
AGE INT);

insert into T_TAB2 (ID, NAME, SALARY, AGE)
values
(1, 'ANNA', 110000, 27),
(2, 'JANE', 80000, 25),
(3, 'MIKE', 120000, 25),
(4, 'JOE', 70000, 24),
(5, 'RITA', 120000, 29);

select * from T_TAB1;
select * from T_TAB2;

#1
select distinct GOODS_TYPE
from T_TAB1;


#2
select sum(QUANTITY) as goods_count, sum(AMOUNT) as total_amount
from T_TAB1
where GOODS_TYPE = 'MOBILE PHONE';


#3
select *
from T_TAB2
where salary > '100000';


#4
select min(age) as min_age,
max(age) as max_age,
min(salary) as min_salary,
max(salary) as max_salary
from T_TAB2;


#5
select GOODS_TYPE, round(avg(QUANTITY),2) as avg_quantity
from T_TAB1
where GOODS_TYPE in ('KEYBOARD','PRINTER')
group by GOODS_TYPE;


#6
select SELLER_NAME, sum(AMOUNT) as total_amount
from T_TAB1
group by SELLER_NAME;


#7
select t2.NAME, t.GOODS_TYPE, t.QUANTITY, t.AMOUNT, t2.SALARY, t2.AGE
from T_TAB1 t
join T_TAB2 t2 on t2.NAME = t.SELLER_NAME
where t2.NAME = 'MIKE';


#8
select t2.NAME, t2.AGE
from T_TAB2 t2
left join T_TAB1 t on t2.NAME = t.SELLER_NAME
where t.ID is null; 


#9
select name, salary
from T_TAB2
where age < 26;


#10 Сколько строк вернёт следующий запрос: 0, так как RITA нет в продажах, а join показывает только совпадающие значения по двум таблицам.
SELECT * FROM T_TAB1 t
JOIN T_TAB2 t2 ON t2.name = t.seller_name
WHERE t2.name = 'RITA';