#1
select id_client, avg(sum_payment) as avg_check, sum(sum_payment)/12 as avg_month_sum, count(*) as operations_cnt
from transactions
where date_new >= '2015-06-01' and date_new < '2016-06-01'
group by id_client
having count(distinct date_format(date_new, '%y-%m')) = 12;



#2
#a
select year(date_new) as y, month(date_new) as m, avg(sum_payment) as avg_check
from transactions
where date_new >= '2015-06-01' and date_new < '2016-06-01'
group by year(date_new), month(date_new)
order by y, m;

#b
select avg(operations) as avg_operations_per_month
from (select count(*) as operations
from transactions
where date_new >= '2015-06-01' and date_new < '2016-06-01'
group by year(date_new), month(date_new)) x;

#c
select avg(clients) as avg_clients_per_month
from (select count(distinct id_client) as clients
from transactions
where date_new >= '2015-06-01' and date_new < '2016-06-01'
group by year(date_new), month(date_new)) x;

#d
select year(date_new) as y, month(date_new) as m, count(*) as operations,
round(100 * count(*) / sum(count(*)) over (), 2) as pct_operations,
sum(sum_payment) as month_sum, round(100 * sum(sum_payment) / sum(sum(sum_payment)) over (), 2) as pct_sum
from transactions
where date_new >= '2015-06-01' and date_new < '2016-06-01'
group by y, m
order by y, m;

#e
select y, m, gender, operations, round(100 * operations / sum(operations) over (partition by y, m), 2) as pct_operations, total, 
round(100 * total / sum(total) over (partition by y, m), 2) as pct_sum
from (select year(date_new) as y, month(date_new) as m, ifnull(c.gender, 'null')  as gender,
count(*) as operations,
sum(t.sum_payment) as total
from transactions t
left join customers c on c.id_client = t.id_client
where t.date_new >= '2015-06-01' and t.date_new < '2016-06-01'
group by y, m, gender) x
order by y, m, gender;



#3
#за весь период
select ifnull(concat(c.age div 10 * 10, '-', c.age div 10 * 10 + 9), 'null') as age_group, sum(t.sum_payment) as total_sum, count(*) as total_operations
from transactions t
left join customers c on c.id_client = t.id_client
where t.date_new >= '2015-06-01' and t.date_new < '2016-06-01'
group by age_group
order by age_group;

#поквартально 
select concat(year(t.date_new), '-q', quarter(t.date_new)) as quarter,
ifnull(concat(c.age div 10 * 10, '-', c.age div 10 * 10 + 9), 'null') as age_group,
sum(t.sum_payment) as q_sum, count(*) as q_operations, avg(t.sum_payment)  as avg_check,
round(100 * sum(t.sum_payment) / sum(sum(t.sum_payment)) over (partition by concat(year(t.date_new), '-q', quarter(t.date_new))), 2) as pct_sum,
round(100 * count(*) / sum(count(*)) over (partition by concat(year(t.date_new), '-q', quarter(t.date_new))), 2) as pct_operations
from transactions t
left join customers c on c.id_client = t.id_client
where t.date_new >= '2015-06-01' and t.date_new < '2016-06-01'
group by quarter, age_group
order by quarter, age_group;
