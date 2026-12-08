# Мини проект 2,   Задание №1
select * from users;

#1
select count(distinct user_id)
from users
where date between '2023-11-07' and '2023-11-15';


#2
select user_id, sum(view_adverts) as total_views
from users
group by user_id
order by total_views desc
limit 1;


#3
select date, sum(view_adverts) / count(distinct user_id) as avg_views_per_users
from users
group by date
having count(distinct user_id) >500
order by avg_views_per_users desc
limit 1;


#4
select user_id,
datediff(max(date), min(date)) +1 as LT
from users
group by user_id
order by LT desc;


#5
select user_id,
round(sum(view_adverts) / count(distinct date),2) as avg_views_per_days
from users
group by user_id
having count(distinct date) >= 5
order by avg_views_per_days desc
limit 1;