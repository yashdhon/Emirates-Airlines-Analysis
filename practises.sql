create database data

use data

show tables


select * from flights

select AIRLINE,count(AIRLINE)
from flights
group by AIRLINE
order by count(AIRLINE) desc



SHOW VARIABLES LIKE 'local_infile';
-- If OFF, enable it in MySQL config or session

SET GLOBAL local_infile = 1;

"C:\Users\HP LAPTOP\Documents\flights.csv"


LOAD DATA INFILE 'C:\Users\HP LAPTOP\Documents\flights.csv'
INTO TABLE flight_data
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

create table flight


CREATE TABLE flight_data (
    YEAR INT,
    MONTH INT,
    DAY INT,
    DAY_OF_WEEK INT,
    AIRLINE VARCHAR(10),
    FLIGHT_NUMBER VARCHAR(10),
    TAIL_NUMBER VARCHAR(10),
    ORIGIN_AIRPORT VARCHAR(10),
    DESTINATION_AIRPORT VARCHAR(10),
    SCHEDULED_DEPARTURE INT,
    DEPARTURE_TIME INT,
    DEPARTURE_DELAY INT,
    TAXI_OUT INT,
    WHEELS_OFF INT,
    SCHEDULED_TIME INT,
    ELAPSED_TIME INT,
    AIR_TIME INT,
    DISTANCE_MILES INT,
    WHEELS_ON INT,
    TAXI_IN INT,
    SCHEDULED_ARRIVAL INT,
    ARRIVAL_TIME INT,
    ARRIVAL_DELAY_MINUTES INT,
    DIVERTED BOOLEAN,
    CANCELLED BOOLEAN,
    CANCELLATION_REASON VARCHAR(50),
    AIR_SYSTEM_DELAY INT,
    SECURITY_DELAY INT,
    AIRLINE_DELAY INT,
    LATE_AIRCRAFT_DELAY INT,
    WEATHER_DELAY INT
);



select count(*) from airports

select * from airports


#state and airport


select STATE,count(AIRPORT)
from airports
group by STATE

#city having more airports

select CITY,count(AIRPORT)
from airports
group by CITY
order by count(AIRPORT) desc 


# no of airlines
select count(*) from airlines 

#airports and country
select country,count(AIRPORT)
from airports
group by country

#state and airports
select state,count(AIRPORT)
from airports 
group by state
order by count(AIRPORT) desc


select count(*) from flights


select count(*) from flights




#months and flights
select MONTH,count(FLIGHT_NUMBER)
from flights
group by MONTH

select * from flights

#Airlines And Flights Passed

select AIRLINE,count(AIRLINE)
from flights
group by AIRLINE
order by count(AIRLINE) desc

#Months and Flights Passed
select MONTH,count(*)
from flights
group by MONTH
order by count(*) desc

#airline and cancellations

select AIRLINE,CANCELLED,count(CANCELLED)
from flights
group by AIRLINE,CANCELLED

select distinct(CANCELLED) 
from flights


select count(*) from flights

#Airlines 
select distinct(AIRLINE) from flights

#Origin Airport
select distinct(ORIGIN_AIRPORT) from flights

select AIRLINE,ORIGIN_AIRPORT,count(ORIGIN_AIRPORT)
from flights
group by AIRLINE,ORIGIN_AIRPORT

# airline and avg compltion time
select AIRLINE,avg(ELAPSED_TIME)
from flights
group by AIRLINE 
order by avg(ELAPSED_TIME) desc












