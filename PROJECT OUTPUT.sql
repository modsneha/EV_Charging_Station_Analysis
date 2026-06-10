
#Q1)
create database EV_Charging_Analytics;
use EV_Charging_Analytics;
#Q2)
create table ev_charging_sessions (id int primary key,
								user_id varchar(20) unique not null,
                                vehicle_model varchar(50),
                                battery_capacity_kwh double,
                                charging_station_id varchar(40),
                                charging_station_location varchar(40),
                                charging_start datetime,
                                charging_end datetime,
                                energy_consumed double,
                                charging_duration_hours double,
                                charging_rate_kw double,
                                charging_cost_usd decimal(10,2),
                                time_of_day enum ("Morning","Evening","Afternoon","Night"),
                                day_of_week enum("Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"),
                                soc_start_pct double,
                                soc_end_pct double,
                                distance_km double,
                                temperature_c double,
                                vehicle_age_years decimal(10,2),
                                charger_type enum("Level 1","Level 2","DC Fast Charger"),
                                user_type varchar(50));
drop table ev_charging_sessions;
#structure info
desc ev_charging_sessions;
select * from ev_charging_sessions;

#Q3)Add a new column charging_efficiency_pct.
alter table ev_charging_sessions add column charging_efficiency_pct double;
select * from ev_charging_sessions;

#Q4)Modify charging_cost_usd to increase precision.
alter table ev_charging_sessions modify column charging_cost_usd double;
select * from ev_charging_sessions;
desc ev_charging_sessions;

#Q5)
select *,substring_index(vehicle_model," ",1) AS vehical_name,substring_index(vehicle_model," ",-1) as model from ev_charging_sessions;
#THIS IS WRONG IF WE SEE TESLA MODEL 3 SO IT WILL RETURN ONLY TESLA AND 3 

#Q5)
select substring_index(vehicle_model," ",1) AS vehical_name,
substring(vehicle_model,LENGTH(substring_index(vehicle_model," ",1))+2) as model from ev_charging_sessions;


#Q6)Import all records from CSV file
select * from ev_charging_sessions;

#Q7)Update charging_efficiency_pct = (energy_consumed / battery_capacity_kwh) * 100
set sql_safe_updates=0;
update ev_charging_sessions set charging_efficiency_pct = (energy_consumed / battery_capacity_kwh) * 100;


#Q8)Increase charging_cost_usd by 5% for New York.
select * from ev_charging_sessions where charging_station_location="New York";
set sql_safe_updates=0;
update ev_charging_sessions set charging_cost_usd=(charging_cost_usd+(charging_cost_usd*0.05)) where charging_station_location="New York";

#Q9)Delete records where energy_consumed < 5.
select * from ev_charging_sessions where energy_consumed <5;
delete from ev_charging_sessions where energy_consumed <5;

#Q10)Insert a test record manually.
insert into ev_charging_sessions value (1321,"User_1321","BMW i3",83,"Station_456","New York",'25-02-24 23:00:00','25-02-24 23:55:45',51.2561,1.5648,56.2646,5.06452,
										"Evening","Tuesday",46.25422,45.25413,5.5482,5.25622,2.5,"Level 2","Casual Driver",null);
select * from ev_charging_sessions where id=1321;

#Q11)Retrieve sessions where charging_rate_kw > 40.
 select * from ev_charging_sessions where charging_rate_kw > 40;
 
 #Q12)Display top 5 most expensive sessions
 select * from ev_charging_sessions order by charging_cost_usd desc limit 5;
 
 #13)Show distinct vehicle_model names and counts.
select distinct vehicle_model,count(vehicle_model) as total_count from  ev_charging_sessions group by vehicle_model order by total_count desc;
select * from ev_charging_sessions where vehicle_model="Tesla Model 3";

#Q14)Find average charging cost per location.
select charging_station_location,avg(charging_cost_usd) as Avarage 
from ev_charging_sessions group by charging_station_location;


#Q15)List sessions on weekends
select * from  ev_charging_sessions where day_of_week in( "Saturday","Sunday");
select * from  ev_charging_sessions where day_of_week not in( "Saturday","Sunday");
select 
case 
when day_of_week in ("Saturday","Sunday") then "weekends"
else "weekdays" 
end
as week_type,count(*) as total_days 
from ev_charging_sessions group by week_type;

#Q16)Retrieve sessions where soc_end_pct  soc_start_pct > 40.
select * from  ev_charging_sessions where soc_start_pct-soc_end_pct>40;

#Q17)Show average energy and duration per charger_type.
select charger_type,avg(charging_duration_hours) as Avarage,Avg(energy_consumed) as Avg_energy
from ev_charging_sessions group by charger_type;

#Q18)Find highest temperature recorded
select max(temperature_c) from ev_charging_sessions;

#19)Display sessions with vehicle_age_years > 5 and user_type = 'Commuter'.
select *from  ev_charging_sessions where vehicle_age_years > 5 and user_type = 'Commuter';

#Q20)Categorize sessions as 'Low', 'Medium', 'High Energy' using CASE WHEN.
select *,
case
when energy_consumed >60 then "High"
when energy_consumed >30 then "medium"
else "Low"
End
as Energy_level
from ev_charging_sessions;




 

