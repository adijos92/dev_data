create table teams (
Team_name varchar(100)
)

insert into teams values('india'),('Pakistan'),('Australia'),('England')

select * from teams;

with cte as(
select team_name,row_number() over(order by team_name) as rn from teams
)
select t1.team_name as team ,t2.team_name as opponent_team from cte T1 inner join cte t2
on t1.rn<t2.rn