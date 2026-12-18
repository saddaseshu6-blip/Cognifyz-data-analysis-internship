create database Cognifyiz_data;
use cognifyiz_data;

create table country_name(
country_code int primary key,
country_name varchar(50)
);

INSERT INTO country_name VALUES
(1,'India'),
(14,'Australia'),
(30,'Brazil'),
(37,'Canada'),
(94,'Indonesia'),
(148,'New Zealand'),
(162,'Philippines'),
(166,'Qatar'),
(184,'Singapore'),
(189,'South Africa'),
(191,'Sri Lanka'),
(208,'Turkey'),
(214,'UAE'),
(215,'United Kingdom'),
(216,'United States');

select* from country_name;

alter table restaurant_data
add constraint fk_restaurant_data_country_name
foreign key (`Country Code`)
references country_name (country_code);

alter table restaurant_data add column currency_symbol varchar(10) after currency;

select*from restaurant_data;

update restaurant_data
set currency_symbol = 
case 
when currency like'%Botswana pula(p)% 'then 'P'
when currency like '%Brazilian Real%'then 'R$'
when currency like '%Dollar%' then '$'
when currency like '%Emirati Diram%' then 'AED'
when currency like '%Indian Rupees%' then '₹'
when currency like  '%Indonesian Rupiah' then 'IDR'
when currency like '%NewZealand%' then '$'
when currency like '%Pounds%'then '£'
when currency like '%Qatari Rial%' then 'QR'
when currency like '%Rand% ' then 'R' 
when currency like '%Sri Lankan Rupee%' then 'LKR'
when currency like '%Turkish liara%' then 'TL'
else ' '
end;

select* from restaurant_data;

SELECT
    r.`Restaurant Name`,
    r.City,
    r.`Country Code`,
    c.country_name
FROM restaurant_data r
JOIN country_name c
ON r.`Country Code` = c.country_code;

alter table  restaurant_data add column Average_Price_Bucket varchar(10) after `Average Cost for two`;

    update restaurant_data
    set Average_Price_Bucket = 
    case
    when `Average cost for two` is null then "Blank"
    when `Average cost for two` <=250 then "0-250"
    when `Average cost for two` <=500 then "251-500"
    when `Average cost for two` <=750 then "501-750"
    when `Average cost for two` <=1000 then "751-1000"
    when `Average cost for two` <=1500 then "1001-1500"
    else "1501+"
    end;
    
    alter table restaurant_data add column Rating_Stars varchar(10) after `Aggregate Rating`;
    
    alter table restaurant_data modify  Rating_Stars varchar(20) character set utf8mb4;
    
       UPDATE restaurant_data
SET `Rating_Stars` =
    CASE
        WHEN `Aggregate Rating` IS NULL
             OR `Aggregate Rating` < 0
             OR `Aggregate Rating` > 5
        THEN ''
        ELSE CONCAT(
            REPEAT('★', ROUND(`Aggregate Rating`, 0)),
            REPEAT('☆', 5 - ROUND(`Aggregate Rating`, 0))
        )
    END;
    
   -- total restaurants in each country 
   SELECT
    c.country_code,
    c.country_name,
    COUNT(r.`Country Code`) AS Total_restaurants
FROM country_name c
LEFT JOIN restaurant_data r
ON r.`Country Code` = c.country_code
GROUP BY
    c.country_code,
    c.country_name
ORDER BY
    c.country_code;
    
-- total restaurants
select count(*) from restaurant_data;

 --  Total_Countries
select count(distinct `country code`)  as Total_Countries from restaurant_data;
  
--  Total_Cities
select count(distinct City) as Total_Cities from restaurant_data;

--  Total_Cuisines
select count(distinct cuisines) as Total_Cuisines from restaurant_data;

-- Total_Votes
select count(distinct votes) as Total_Votes from restaurant_data;

--  Average_rating
select round(avg(`Aggregate Rating`),2)Avg_Rating from restaurant_data;

--  Average_Price_Bucket by Restaurants

select Average_Price_Bucket,count(*) as Total_restaurants
from restaurant_data
group by Average_Price_Bucket
order by Total_Restaurants;


--  Restaurants by Cities
select city,count(*) as Total_Restaurants
from restaurant_data
group by city
order by Total_Restaurants desc
limit 10;

-- Table_booking by Restaurants
select `Has Table booking`,count(*) as Total_Restaurants,
round(count(*)* 100.0/sum(count(*)) over(),2) as Percentage
from restaurant_data
group by `Has Table booking`
order by Total_Restaurants desc;

-- Has_Online_Delivery by Restaurants
select `Has Online delivery`,count(*) as Total_Restaurants,
round(count(*) * 100.0/sum(count(*)) over(),2) as  Percentage
from restaurant_data
group by `Has Online delivery`
order by Total_Restaurants desc;

-- cuisines by restaurants
select cuisines,count(*) as Total_Restaurants
from restaurant_data
group by cuisines
order by Total_Restaurants desc
limit 10;

-- Rating by restaurants along with rating stars

SELECT
    CONCAT(
        REPEAT('★', FLOOR(`Aggregate Rating`)),
        REPEAT('☆', 5 - FLOOR(`Aggregate Rating`))
    ) AS Rating_Stars,
    `Aggregate Rating`,
    COUNT(*) AS Total_Restaurants,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS Percentage
FROM restaurant_data
WHERE `Aggregate Rating` IS NOT NULL
GROUP BY `Aggregate Rating`
ORDER BY `Aggregate Rating` DESC;

--  Average by Currency along with symbol
SELECT
     Currency,
    ROUND(AVG(`Average Cost for two`), 2) AS Average_Cost,
    COUNT(*) AS Total_Restaurants
FROM Restaurant_data
WHERE Currency IS NOT NULL
  AND `Average Cost for two` IS NOT NULL
GROUP BY Currency
ORDER BY Average_Cost DESC;

select votes ,max(`Aggregate rating`) as highest
from restaurant_data
group by votes;

-- restarants by votes 

select votes,count(*) as total_votes
from restaurant_data
group by votes
order by total_votes desc;

-- Top average ratings by cities
select city,avg(`aggregate rating`) as rating
from restaurant_data
group by city
order by rating desc
limit 5;
 
 
 -- Price range distribution 
 
SELECT
    `Price range`,
    COUNT(*) AS Total,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS Percentage
FROM restaurant_data
GROUP BY `Price range`
ORDER BY Total DESC;

-- Restaurants by rating range

select `Rating text`,count(*) as total_restaurants,ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS Percentage
from restaurant_data
group by `Rating text`
order by total_restaurants desc;
