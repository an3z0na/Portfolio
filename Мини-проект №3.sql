# Мини проект 2,   Задание №3
#1
select count(ac.user_id) as users_added,
sum(if(ac.progress / a.duration > 0.1, 1, 0)) as listened_over_10
from audio_cards ac
join audiobooks a on ac.audiobook_uuid = a.uuid
where a.title = 'Coraline';


#2
select l.os_name, a.title,
count(distinct l.user_id) as users_count,
round(sum(l.position_to - l.position_from) / 3600, 2) as total_hours
from listenings l
join audiobooks a on l.audiobook_uuid = a.uuid
where l.is_test = 0
group by l.os_name, a.title;


#3
select a.title, count(distinct l.user_id) as listeners
from listenings l
join audiobooks a on l.audiobook_uuid = a.uuid
group by a.uuid, a.title
order by listeners desc
limit 1;


#4
select a.title, count(distinct ac.user_id) as users_finished_book
from audio_cards ac
join audiobooks a on ac.audiobook_uuid = a.uuid
where ac.state = 'finished'
group by a.uuid, a.title
order by users_finished_book
limit 1;