create database retail_db;
use retail_db;
create table odi_cricket_data (player_name varchar(100), role varchar(50), total_runs int, strike_rate varchar(50),total_balls_faced int,
total_wickets_taken int, total_runs_conceded int, total_overs_bowled int, total_matches_played int, matches_played_as_batter int,
matches_played_as_bowler int, matches_won int, matches_lost int, player_of_match_awards int, team varchar(100), average varchar(100),
 percentage varchar(225));
 
 select * from odi_cricket_data;
 desc table odi_cricket_data;
 show variables like 'local_infile';
 set global local_infile = 1;
 
 load data infile 'F:\ODI_data.csv' into table odi_cricket_data fields terminated by ',' lines terminated by '\n' ignore 1 rows;
 select * from odi_cricket_data;
 
 
 select player_name , role, case 
 when role = 'batter' then 'batsman'
 when role = 'bowler' then 'Bowler' 
 else 'All-Rounder' 
 end as player_category from odi_cricket_data;
 
select player_name, total_runs, case 
when total_runs >= 10000 then 'legend'
when total_runs between 5000 and 9999 then 'Geart Player'
when total_runs between 1000 and 4999 then 'Average Player'
else 'Newcomer'
end as player_class from odi_cricket_data;

select player_name, total_wickets_taken, case
when total_wickets_taken >= 300 then 'Elite Bowler'
when total_wickets_taken between 100 and 299 then 'Experienced Bowler'
when total_wickets_taken  between 50 and 99 then'Developing Bowler'
else 'Part-Time Bowler'
end as bowling_category from odi_cricket_data;

select player_name, matches_won, case
when matches_won >= 300 then 'Match Winner'
when matches_won between 200 and 299 then 'Consistent Performer'
when matches_won between 100 and 199 then 'Contributor'
else 'Less Impactful'
end as match_impact from odi_cricket_data;

select player_name, player_of_match_awards, case
when player_of_match_awards >= 30 then 'Superstar'
when player_of_match_awards between 15 and 29 then 'Key player'
when player_of_match_awards between 5 and 14 then 'Occasional Star'
else 'Rare Winner'
end as award_category from odi_cricket_data;

update odi_cricket_data
set strike_rate = substring_index(strike_rate ,".",2);
update odi_cricket_data
set average = substring_index(average,".",2);

select player_name, team, total_runs, strike_rate from odi_cricket_data where role = 'batter' order by total_runs desc limit 10;
select player_name, team , total_wickets_taken, total_runs_conceded, total_overs_bowled from odi_cricket_data where total_wickets_taken
>0 order by total_wickets_taken desc limit 10;
insert into odi_cricket_data (player_name , role , total_runs , strike_rate ,total_balls_faced,
total_wickets_taken , total_runs_conceded, total_overs_bowled , total_matches_played , matches_played_as_batter ,
matches_played_as_bowler , matches_won , matches_lost , player_of_match_awards , team , average ,
 percentage) values('New Player','batter', 5000,85.50,6000,0,0,0,200,200,0,120,80,15,'India',45.5,50.75);
 update odi_cricket_data set strike_rate=90.25 where player_name='V kholi';
 delete from odi_cricket_data where total_matches_played<50;
 update odi_cricket_data set total_runs=total_runs +75 , total_balls_faced = total_balls_faced+80 where player_name = 'RG Sharms';
 update odi_cricket_data set role = 'All Rounder' where total_runs>1000 and total_wickets_taken > 50;
 update odi_cricket_data set strike_rate=null, average= null where strike_rate < 0 or average<0;
 delete from odi_cricket_data where matches_won = 0;
 update odi_cricket_data set average=0 where total_matches_played=0;
 update odi_cricket_data set total_wickets_taken=total_wickets_taken+5 where role = 'Bowler' and team= 'Australia';