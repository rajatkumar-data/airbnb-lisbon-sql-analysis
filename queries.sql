-- Airbnb Lisbon - SQL Project
-- Database: airbnb_lisbon

-- Creating new database 
CREATE DATABASE airbnb_lisbon;

USE airbnb_lisbon;

-- Creating loose table for data import
CREATE TABLE listings (
  id INT,
  name TEXT,
  host_id INT,
  host_name TEXT,
  neighbourhood_group TEXT,
  neighbourhood TEXT,
  latitude DOUBLE,
  longitude DOUBLE,
  room_type TEXT,
  price TEXT,
  minimum_nights INT,
  number_of_reviews INT,
  last_review TEXT,
  reviews_per_month DOUBLE,
  calculated_host_listings_count INT,
  availability_365 INT,
  number_of_reviews_ltm INT,
  license TEXT
);

-- Using file path to load data directly from file
LOAD DATA LOCAL INFILE 'C:/Users/rajat kumar pandey/Desktop/sql project airbon/listings.csv'
INTO TABLE listings
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Checking if the data is imported completely
SELECT COUNT(*) FROM listings;

-- Creating loose calender table for data input
CREATE TABLE calendar (
    listing_id BIGINT,
    date DATE,
    available VARCHAR(10),
    price VARCHAR(20),
    adjusted_price VARCHAR(20),
    minimum_nights INT,
    maximum_nights INT
);

-- using load data infile to load data directly from path and using @ to import data in temperory file and SET to clean data and put Null in empty space
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/calendar.csv'
INTO TABLE calendar
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(@listing_id, @date, @available, @price, @adjusted_price, @minimum_nights, @maximum_nights)
SET
listing_id = NULLIF(@listing_id, ''),
date = NULLIF(@date, ''),
available = @available,
price = @price,
adjusted_price = @adjusted_price,
minimum_nights = NULLIF(@minimum_nights, ''),
maximum_nights = NULLIF(@maximum_nights, '');

-- Checking if the data is imported completely
SELECT COUNT(*) FROM calendar;

-- Creating table for reviews to import data
CREATE TABLE reviews (
    listing_id BIGINT,
    date DATE
);

-- Using Load DATA Infile to load data directly form file using its path and SET for replacing empty space with NULL
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/reviews.csv'
INTO TABLE reviews
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(@listing_id, @date)
SET
listing_id = NULLIF(@listing_id, ''),
date = NULLIF(@date, '');

-- Viewing imported data and count
SELECT COUNT(*) FROM reviews;
SELECT * FROM reviews LIMIT 5;

-- Checking data type
DESCRIBE listings;
DESCRIBE calendar;
DESCRIBE reviews;

SELECT id, name, price, last_review, latitude FROM listings LIMIT 5;

-- Pehle khaali jagah ko NULL karo, nahi toh Type badalte waqt error aayega
UPDATE listings SET id = NULL WHERE id = '';
UPDATE listings SET host_id = NULL WHERE host_id = '';
UPDATE listings SET latitude = NULL WHERE latitude = '';
UPDATE listings SET longitude = NULL WHERE longitude = '';
UPDATE listings SET price = NULL WHERE price = '';
UPDATE listings SET minimum_nights = NULL WHERE minimum_nights = '';
UPDATE listings SET number_of_reviews = NULL WHERE number_of_reviews = '';
UPDATE listings SET reviews_per_month = NULL WHERE reviews_per_month = '';
UPDATE listings SET calculated_host_listings_count = NULL WHERE calculated_host_listings_count = '';
UPDATE listings SET availability_365 = NULL WHERE availability_365 = '';
UPDATE listings SET number_of_reviews_ltm = NULL WHERE number_of_reviews_ltm = '';

-- 1. Kaun si latitude number nahi hai?
SELECT latitude FROM listings WHERE latitude NOT REGEXP '^-?[0-9.]+$' LIMIT 5;

-- 2. Kaun sa price number nahi hai?
SELECT price FROM listings WHERE price NOT REGEXP '^-?[0-9.]+$' LIMIT 5;

-- 3. Kaun si reviews_per_month number nahi hai?
SELECT reviews_per_month FROM listings WHERE reviews_per_month NOT REGEXP '^-?[0-9.]+$' LIMIT 5;

-- Changing the datatype of columns in listings table
ALTER TABLE listings MODIFY id BIGINT;
ALTER TABLE listings MODIFY host_id BIGINT;
ALTER TABLE listings MODIFY latitude DECIMAL(10,8);
ALTER TABLE listings MODIFY longitude DECIMAL(11,8);
ALTER TABLE listings MODIFY price DECIMAL(10,2);
ALTER TABLE listings MODIFY minimum_nights INT;
ALTER TABLE listings MODIFY number_of_reviews INT;
ALTER TABLE listings MODIFY last_review DATE;
ALTER TABLE listings MODIFY reviews_per_month DECIMAL(5,2);
ALTER TABLE listings MODIFY calculated_host_listings_count INT;
ALTER TABLE listings MODIFY availability_365 INT;
ALTER TABLE listings MODIFY number_of_reviews_ltm INT;

DESCRIBE calendar;
SELECT * FROM calendar LIMIT 5;
DESCRIBE listings;
SELECT * FROM listings LIMIT 5;
DESCRIBE reviews;
SELECT * FROM reviews LIMIT 5;

SET SQL_SAFE_UPDATES = 0;

-- Cleaning Calendar table , replacing empty space with NULL and "t" and "f" with 0 and 1 for better analysis
UPDATE calendar SET available = '1' WHERE available = 't';
UPDATE calendar SET available = '0' WHERE available = 'f';
UPDATE calendar SET price = NULL WHERE price = '';
UPDATE calendar SET adjusted_price = NULL WHERE adjusted_price = '';

-- altering calendar table columns data type
ALTER TABLE calendar MODIFY date DATE;
ALTER TABLE calendar MODIFY available TINYINT;
ALTER TABLE calendar MODIFY price DECIMAL(10,2);
ALTER TABLE calendar MODIFY adjusted_price DECIMAL(10,2);

-- Altering reviews table
ALTER TABLE reviews MODIFY date DATE;

SET SQL_SAFE_UPDATES = 1;

-- 1. listings me id duplicate toh nahi hai?
SELECT id, COUNT(*) c FROM listings GROUP BY id HAVING c > 1 LIMIT 5;

-- 2. calendar me aisa listing_id toh nahi jo listings me hai hi nahi?
SELECT COUNT(*) FROM calendar WHERE listing_id NOT IN (SELECT id FROM listings);

-- 3. reviews me aisa listing_id toh nahi jo listings me hai hi nahi?
SELECT COUNT(*) FROM reviews WHERE listing_id NOT IN (SELECT id FROM listings);

-- calendar me same listing + same date 2 baar toh nahi?
SELECT listing_id, date, COUNT(*) c FROM calendar GROUP BY listing_id, date HAVING c > 1 LIMIT 5;

-- reviews me same listing + same date 2 baar toh nahi?
SELECT listing_id, date, COUNT(*) c FROM reviews GROUP BY listing_id, date HAVING c > 1 LIMIT 5;

-- Giving Primary Key to Main Table (listings)
ALTER TABLE listings ADD PRIMARY KEY (id);

-- Giving Foreign key to Calendar table
ALTER TABLE calendar ADD CONSTRAINT fk_calendar_listing
FOREIGN KEY (listing_id) REFERENCES listings(id);

-- Giving Foreign key to Reviews table
ALTER TABLE reviews ADD CONSTRAINT fk_reviews_listing
FOREIGN KEY (listing_id) REFERENCES listings(id);

Describe listings;
Describe calendar;
Describe reviews;

-- Checking if all the tables has been connected properly
SELECT 
  l.name AS ghar_ka_naam,
  l.price AS price,
  r.date AS review_date,
  c.available AS available_hai
FROM listings l
JOIN reviews r ON r.listing_id = l.id
JOIN calendar c ON c.listing_id = l.id
LIMIT 5;

-- Findings from Data

-- 1. What are the total number of listings ?
Select Count(*) AS Total_listings From listings;

-- 2. How many unique hosts are there? What is the average number of lstings per host?
Select count(distinct host_id) as Total_hosts,
	count(*)/count(Distinct host_id) as avg_listings_per_host
from listings;

-- 3. Which room type are most common?
Select room_type, count(*) as Total
From listings
Group By room_type
Order by Total DESC;

-- 4. What is the average , minimum , and maximum price?
Select avg(price) as average_price,
		min(price) as minimum_price,
        max(price) as maximum_price
From listings;

-- 5. Which neighbourhood has the most listings?
Select neighbourhood ,count(*) as Total
From listings
Group By neighbourhood
Order by Total desc
Limit 10;

-- 6. Which room type has the highest average price
Select room_type, count(*) as Total_listings, avg(price) as Avg_price
From listings
Group by room_type
Order by avg_price desc;

-- 7. Top 10 Hosts with the most listings ?
Select host_id,host_name,count(*) as Total_listings
from listings
group by host_id,host_name
order by Total_listings desc
limit 10;

-- 8. Top 10 Neighbourhood by Revenue Potential
SELECT neighbourhood,SUM(price * (365 - availability_365)) AS real_revenue_potential
FROM listings
GROUP by neighbourhood
ORDER by real_revenue_potential desc
LIMIT 10;

-- 9. How many listings are considered as "Budget" , "Mid_Range" and "Premium" 
SELECT
  CASE
    WHEN price < 50 THEN 'Budget (<50)'
    WHEN price BETWEEN 50 AND 150 THEN 'Mid-Range (50-150)'
    ELSE 'Premium (>150)'
  END AS price_segment,
  COUNT(*) AS total_listings,
  AVG(number_of_reviews) AS avg_reviews
FROM listings
GROUP BY price_segment;

-- 10 . Find count and percentage of listings that have never recieved a review.
SELECT
  COUNT(*) AS never_booked,
  ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM listings), 2) AS percent_dead
FROM listings
WHERE number_of_reviews = 0;

-- 11 . Top 10 hosts with maximum listings
WITH host_stats AS (
  SELECT
    host_id,
    host_name,
    COUNT(*) AS total_listings,
    AVG(price) AS avg_price
  FROM listings
  GROUP BY host_id, host_name
)
SELECT *
FROM host_stats
ORDER BY total_listings DESC
LIMIT 10;

-- 12. Top 3 Premium Listings of each neighbourhood?
WITH ranked AS (
  SELECT
    neighbourhood, name, price,
    ROW_NUMBER() OVER (
      PARTITION BY neighbourhood
      ORDER BY price DESC
    ) AS rn
  FROM listings
)
SELECT neighbourhood, name, price
FROM ranked
WHERE rn <= 3;

-- 13. Growth rate of reviews by each year?
-- Note: 2026 shows -23.47% because year is incomplete, data is partial.
-- Trend till 2025 is clear - 2025 is the highest with 324,849 reviews.
WITH yearly AS (
  SELECT
    YEAR(date) AS year,
    COUNT(*) AS total_reviews
  FROM reviews
  GROUP BY YEAR(date)
)
SELECT
  year,
  total_reviews,
  LAG(total_reviews) OVER (ORDER BY year) AS prev_year,
  ROUND(
    (total_reviews - LAG(total_reviews) OVER (ORDER BY year)) * 100.0 /
    LAG(total_reviews) OVER (ORDER BY year), 2
  ) AS growth_percent
FROM yearly;

-- 14. Which month has the highest booking orders?
SELECT MONTH(c.date) AS month,
  SUM(CASE WHEN c.available = 0 THEN 1 ELSE 0 END) AS booked_days
FROM calendar c
GROUP BY MONTH(c.date)
ORDER BY booked_days desc;

-- 15. Listings which are available but were never booked?
SELECT
  id, name, neighbourhood, price
FROM listings l
WHERE NOT EXISTS (
  SELECT 1
  FROM calendar c
  WHERE c.listing_id = l.id
    AND c.available = 0
)
LIMIT 10;

-- 16 . Host Performance view
CREATE VIEW vw_host_performance AS
SELECT
  host_id,
  host_name,
  COUNT(*) AS total_listings,
  AVG(price) AS avg_price,
  SUM(number_of_reviews) AS total_reviews
FROM listings
GROUP BY host_id, host_name;

SELECT * FROM vw_host_performance
ORDER BY total_listings DESC
LIMIT 10;

-- 17. Create index on columns which is majorly used.
CREATE INDEX idx_listings_neighbourhood
ON listings (neighbourhood(100));

CREATE INDEX idx_listings_price
ON listings (price);

SELECT * FROM listings
WHERE neighbourhood = 'Avenidas Novas';

-- 18. Cheap vs Expensive 
(SELECT 'Cheap' AS category, name, price FROM listings 
 WHERE price IS NOT NULL 
 ORDER BY price ASC LIMIT 5)
UNION
(SELECT 'Expensive' AS category, name, price FROM listings 
 WHERE price IS NOT NULL 
 ORDER BY price DESC LIMIT 5);

-- 19. Neighbourhood with highest occupancy rate for future investement
SELECT
    l.neighbourhood,
    COUNT(DISTINCT l.id) AS total_listings,
    COUNT(c.date) AS total_days,
    SUM(CASE WHEN c.available = 0 THEN 1 ELSE 0 END) AS booked_days,
    ROUND(
        SUM(CASE WHEN c.available = 0 THEN 1 ELSE 0 END) * 100.0
        / COUNT(c.date), 2
    ) AS occupancy_rate
FROM listings l
JOIN calendar c
    ON l.id = c.listing_id
GROUP BY l.neighbourhood
HAVING COUNT(DISTINCT l.id)>=10
ORDER BY occupancy_rate DESC
LIMIT 10;
