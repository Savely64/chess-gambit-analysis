create database chess_project;
use chess_project;
select database();
create table games(
Site  INT PRIMARY key,
Result ENUM('1', 'Draw', 'Loss'),
WhiteElo int,
BlackElo int,
WhiteRatingDiff TINYINT,
BlackRatingDiff TINYINT,
ECO char(3),               
Opening char,        
TimeControl varchar(12),    
UTCTime Time, 
WhiteScore decimal(4),
Debut varchar(24));
ALTER TABLE games
MODIFY COLUMN Result ENUM('Win', 'Draw', 'Loss');
ALTER TABLE games
MODIFY COLUMN Opening VARCHAR(255),
MODIFY COLUMN WhiteScore DECIMAL(2,1);
alter table games
modify column Result ENUM('0-1', '1-0', '1/2-1/2'),
modify column Opening varchar(112),
modify column Site varchar(100);
describe games;
alter table games
modify column WhiteRatingDiff smallINT,
modify column BlackRatingDiff smallint;
ALTER TABLE games
    ADD COLUMN Whitezscore DOUBLE,
    ADD COLUMN Blackzscore DOUBLE;
DROP TABLE games;

select *
from games g;

select avg(g.WhiteElo), avg(g.BlackElo)
from games g; -- определили средний рейтинг белых и черных

select least(min(g.WhiteElo), min(g.BlackElo)) as MinRating,
GREATEST(max(g.WhiteElo), max(g.BlackElo)) as MaxRating
from games g;


select avg(g.BlackRatingDiff )
from games g; -- средняя разница в рейтинге при использовании 

select avg(g.WhiteRatingDiff)
from games g; 

select result ,count(*)
from games g 
group by Result ;


select opening, count(*)
from games g 
group by g.Opening 
order by 2 desc ;-- количестов использования уникальных дебютов 

SELECT count(*)
FROM games
WHERE Debut = '1.e2e4 2.e7e5 3.f2f4';-- все партии с королевским гамбиотом

SELECT *
FROM games
WHERE Debut = '1.d2d4 2.d7d5 3.c2c4'; -- все партии с ферзевым габитом 

with debut as (select *,
case when Debut = '1.d2d4 2.d7d5 3.c2c4' then 'Queens Gambit'
when Debut = '1.e2e4 2.e7e5 3.f2f4' then 'Kings Gambit'
else 'other' end as Gambit
from games g)
select Gambit, count(*), count(case when Result = '1-0' then 1 end) AS Wins,
count(case when Result = '1/2-1/2' THEN 1 END) AS Draws,
count(CASE WHEN Result = '0-1' THEN 1 END) AS Losses
from debut
group by Gambit

with debut as (select *,
case when Debut = '1.d2d4 2.d7d5 3.c2c4' then 'Queens Gambit'
when Debut = '1.e2e4 2.e7e5 3.f2f4' then 'Kings Gambit'
else 'other' end as Gambit
from games g),
s as (select Gambit,
count(*) AS GamesCount,
count(case when Result = '1-0' then 1 end) AS Wins,
count(case when Result = '1/2-1/2' THEN 1 END) AS Draws,
count(CASE WHEN Result = '0-1' THEN 1 END) AS Losses,
case WHEN WhiteElo IS NULL OR BlackElo IS NULL THEN 'Unknown'
	when ABS(WhiteElo - BlackElo) <=80 then 'Equal'
when WhiteElo - BlackElo >80 then 'WhiteisBetter'
when WhiteElo - BlackElo <-80 then 'BlackisBetter' end as DifferenntsElo
from debut
group by Gambit,DifferenntsElo)
select Gambit,DifferenntsElo, GamesCount,Wins,Draws,Losses,
round(Wins/GamesCount*100,2) as WINS,
round(Draws/GamesCount*100,2) as DRAWS,
round(Losses/GamesCount*100,2) as LOSSES
from s;



with debut as (select *,
case when Debut = '1.d2d4 2.d7d5 3.c2c4' then 'Queens Gambit'
when Debut = '1.e2e4 2.e7e5 3.f2f4' then 'Kings Gambit'
else 'other' end as Gambit,
case when WhiteElo is null then 'No'
	when WhiteElo < 900 then '0-899'
when WhiteElo < 1300 then '900 - 1299'
when WhiteElo < 1500 then '1300 - 1499'
when WhiteElo < 1700 then '1500 - 1699'
when WhiteElo < 2100 then '1700 - 2099'
when WhiteElo < 2500 then '2100 - 2499'
else '2500+' end as RatingElo
from games g)
select d.gambit,RatingElo, avg(d.whiteratingdiff) as AVGRATINGDIFF,
count(*) as kolvo,
count(case when d.Result = '1-0' then 1 end) AS Wins,
count(case when d.Result = '1/2-1/2' THEN 1 END) AS Draws,
count(CASE WHEN d.Result = '0-1' THEN 1 END) AS Losses
from debut d
group by d.Gambit,RatingElo
order by 1,2;





