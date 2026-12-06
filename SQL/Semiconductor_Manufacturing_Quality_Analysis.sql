create database Semiconductor_Analysis;
use semiconductor_analysis;
rename table process_measurements to semiconductor_production;
describe semiconductor_production;
select * from semiconductor_production limit 10;

select Lot,Wafer,Disposition from semiconductor_production;
select * from semiconductor_production 
where disposition='Scrap';
select * from semiconductor_production 
where Fails>5;

select * from semiconductor_production
order by Fails desc;

select distinct Tool from semiconductor_production;

select count(*) from semiconductor_production;

-- total number of failed units across all production records --
select sum(Fails) from semiconductor_production;

-- average number of failures per production record. --
select avg(Fails) from semiconductor_production;

-- highest number of failures recorded in a single production record. --
select max(Fails) from semiconductor_production;

-- total sum of failed units for each manufacturing tool. --
select Tool, sum(Fails) as TotalFails
from semiconductor_production
group by Tool;

-- average number of failed units for each manufacturing tool. --
select Tool, avg(Fails) as avg_fails
from semiconductor_production
group by Tool;

-- how many production records each tool has processed. --
select Tool, count(*) as total_production_records
from semiconductor_production
group by Tool
order by Tool asc;

-- identify which manufacturing tool has the highest total number of failed units. --
with cte as (
select Tool, sum(Fails) as Total_fails,
rank() over(order by sum(Fails) desc) as rnk
from semiconductor_production
group by Tool
)
select Tool,Total_fails
from cte
where rnk=1;

SELECT Tool, SUM(Fails) AS Total_Fails
FROM semiconductor_production
GROUP BY Tool
ORDER BY Total_Fails DESC
LIMIT 1;

-- only those manufacturing tools whose total failures are greater than 500. --
SELECT Tool, SUM(Fails) AS Total_Fails
FROM semiconductor_production
GROUP BY Tool
having Total_fails>500;

-- Consider only records from the Day shift,Calculate total failures for each Tool,Display only tools whose total failures exceed 100 --
select Tool,sum(Fails) as total_failure
from semiconductor_production
where Shift='Day'
group by Tool
having total_failure>100;

-- classify production records based on ParticleCount --
select Lot, ParticleCount,
case when ParticleCount>=10 then 'High'
	when ParticleCount>=5 then 'Medium'
    else 'Low'
    end as Particle_Category
from semiconductor_production;

-- classify production records using Fails --
select Lot, Tool, Fails,
case when Fails>=10 then 'Critical'
	when Fails>=5 then 'Warning'
    else 'Normal'
    end as Quality_status
from semiconductor_production;

-- each manufacturing tool based on its total failures --
select Tool, sum(Fails) as Total_Failure,
case when sum(Fails)>=500 then 'High Risk'
     when sum(Fails)>=300 then 'Medium Risk'
     else 'Low Risk'
     end as 'Risk Category'
from semiconductor_production
group by Tool;

-- defect percentage for every production record --
select sum(UnitsInspected) as UnitsInspected, sum(Fails) as Fails,
(sum(Fails)/sum(UnitsInspected))*100 as defect_percentage
from semiconductor_production;

select Lot, Tool, Fails, UnitsInspected, 
(Fails/UnitsInspected)*100 as Defect_Percentage
from semiconductor_production;

-- overall defect percentage of each manufacturing tool --
select Tool, sum(Fails) as Total_fails, sum(UnitsInspected) as Total_Unitsinspected,
concat(round((sum(Fails)/sum(UnitsInspected))*100,0),'%') as defect_percentage
from semiconductor_production
group by Tool;

select Tool, sum(Fails) as Total_fails, sum(UnitsInspected) as Total_Unitsinspected,
round((sum(Fails)/sum(UnitsInspected))*100,2) as defect_percentage
from semiconductor_production
group by Tool;

-- identify manufacturing tools with a defect percentage greater than 3% --
select Tool, sum(Fails) as Total_fails, sum(UnitsInspected) as Total_Unitsinspected,
concat(round((sum(Fails)/sum(UnitsInspected))*100,0),'%') as defect_percentage
from semiconductor_production
group by Tool
having (sum(Fails)/sum(UnitsInspected))*100>3;

-- Find the top 3 tools with the highest defect percentage. --
select Tool, sum(Fails) as Total_fails, sum(UnitsInspected) as Total_Unitsinspected,
round((sum(Fails)/sum(UnitsInspected))*100,2) as defect_percentage
from semiconductor_production
group by Tool
order by defect_percentage desc
limit 3;


-- Create new table --
create table tool_details(
Tool varchar(20),
Location varchar(50)
);

insert into tool_details
(Tool,Location)
values
('Tool-A','Dubai'),
('Tool-B','Abu Dhabi'),
('Tool-C','Sharjah'),
('Tool-D','Dubai');

select * from tool_details;

select sp.Tool, td.Location, sum(sp.Fails) as Total_Failures
from semiconductor_production as sp
left join tool_details as td
on sp.Tool=td.Tool
group by sp.Tool,td.location;

select sp.Tool, td.Location, sum(sp.Fails) as Total_Failures, sum(sp.UnitsInspected) as Total_UnitsInspected,
 ROUND((SUM(sp.Fails) / SUM(sp.UnitsInspected)) * 100, 2) AS Defect_Percentage
from semiconductor_production as sp
left join tool_details as td
on sp.Tool=td.Tool
group by sp.Tool,td.location
HAVING (SUM(sp.Fails) / SUM(sp.UnitsInspected)) * 100 > 3;

-- top 2 locations with the highest total failures. --
select td.Location, sum(sp.fails) as 'Total failure'
from semiconductor_production as sp
left join tool_details as td
on sp.Tool=td.Tool
group by td.location
order by sum(sp.fails) desc
limit 2;

-- total number of production records and total failures for each location. --
select td.location, count(*) as count,sum(sp.fails) as total_failures
from semiconductor_production as sp
left join tool_details as td
on sp.Tool=td.Tool
group by td.location;

-- only production records that have a matching Tool in tool_details --
select sp.Tool, sp.Lot, td.Location, sp.Fails
from semiconductor_production as sp
inner join tool_details as td
on sp.Tool=td.Tool;

-- all tools from tool_details, even if a tool has no matching production record. --
select sp.Tool, sp.Lot, td.Location, sp.Fails
from semiconductor_production as sp
right join tool_details as td
on sp.Tool=td.Tool;

-- tools whose total failures are greater than the average total failures across all tools. --
select Tool, sum(Fails) as Total_failures
from semiconductor_production
group by Tool
having sum(Fails)>(select avg(Total_failures) from 
(select sum(Fails) as Total_failures
from semiconductor_production
group by Tool) as Tool_Totals
);

-- tool with the highest total failures using a CTE. --
with cte as (
select Tool, sum(fails) as Total_Fails
from semiconductor_production
group by Tool
order by Total_Fails desc)
select Tool,Total_fails
from cte 
limit 1;

-- second-highest total failures tool. --
with cte as(
select Tool, sum(fails) as Total_Fails,
dense_rank() over(order by sum(fails) desc) as rnk
from semiconductor_production
group by Tool
)
select Tool,Total_Fails
from cte 
where rnk=2;

-- Find the total failures for each month. --
select monthname(Timestamp),sum(Fails) as Totakl_failures
from semiconductor_production
group by monthname(Timestamp);

-- Find the total failures month-wise and year-wise. --
select year(Timestamp), monthname(Timestamp),sum(Fails) as Totakl_failures
from semiconductor_production
group by monthname(Timestamp), year(Timestamp);

-- total failures for each Shift and Tool combination, and calculate the defect percentage. --
select Tool, shift, sum(Fails) as Total_fails,sum(UnitsInspected) as Total_Unitsinspected,
round((sum(Fails)/sum(UnitsInspected))*100,2) as defect_percentage
from semiconductor_production
group by Tool, shift;

-- Find the top 3 tools with the highest defect percentage. --
select Tool, sum(Fails) as Total_fails,sum(UnitsInspected) as Total_Unitsinspected,
round((sum(Fails)/sum(UnitsInspected))*100,2) as defect_percentage
from semiconductor_production
group by Tool
order by defect_percentage desc
limit 3;

































