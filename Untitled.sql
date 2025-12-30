CREATE table users(id int, Name text);
insert into users values (1, 'Alex') , (2, 'Ben'), (3, 'Celia'), (4, 'Dan'), (5,'Eileen');
CREATE table UserLabels(UserID int, LabelID int, LabelName text, created_at date)  
insert into UserLabels values (1,11,'bot_vk','2024-09-01'),
(1,12,'bot_tg','2024-08-01'),
(2,16,'website','2024-09-29'),
(2,11,'bot_vk','2024-09-03'),
(3,16,'website','2024-09-30'),
(3,12,'bot_tg','2024-08-05'),
(4,16,'website','2024-09-15'),
(4,15,'Bot_tg','2024-08-01'),
(5,13,'Bot_vk','2024-08-01'),
(5,14,'botvk','2024-10-01');


select u.name, count(*) as cnt
--labelid, labelname 
from userlabels ul
join users u on ul.userid = u.id
where lower(ul.labelname) like '%bot%'
and ul.created_at >= '2024-09-01'
group by u.name
order by cnt desc

