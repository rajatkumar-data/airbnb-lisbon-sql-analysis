# Lisbon Airbnb - SQL Data Analysis Project

## Project Overview
Is project me maine Lisbon Airbnb listings ka analysis kiya hai.
Total 25,020 listings aur 9,484 hosts ka data use karke maine
pricing, neighbourhood, host performance aur occupancy ka analysis kiya.

## Tools Used
- MySQL
- SQL - GROUP BY, JOIN, Window Functions, VIEW, INDEX, CASE WHEN

## Key Findings

1. Total Listings: 25,020 | Total Hosts: 9,484 | Avg Listings per Host: 2.63
2. Most Common Room Type: Entire home/apt - 18,658 listings
3. Price: Avg - 194.64, Min - 14.00, Max - 13,611.00
4. Top Neighbourhood by Listings: Santa Maria Maior - 3,649
5. Room Type Wise Avg Price: Hotel Room - 375.33, Entire Home - 221.50
6. Top Host: Feels Like Home - 359 listings
7. Highest Potential Revenue: Misericordia - 76,177,710
   Formula: Price * (365 - availability_365)
8. Best Value Category: Mid-Range (50-150) - 11,109 listings, Avg Reviews 87.79
9. Dead Listings: 2,822 listings (11.28%) par kabhi review nahi aaya
10. Peak Booking Month: October - 437,349 booked days
11. Best Investment Area: Areeiro - 54.97% Occupancy with 472 listings

## Questions Solved (Q1 - Q19)
- Q1-Q4: Basic Aggregation - COUNT, AVG, MIN, MAX
- Q5-Q7: GROUP BY - Neighbourhood & Host Analysis
- Q8-Q10: Revenue, Price Category, Dead Listings
- Q11-Q12: Host Performance + Window Function ROW_NUMBER()
- Q13-Q14: LAG() for Growth + Month-wise Booking
- Q15-Q16: Never Booked Listings + VIEW Creation
- Q17: INDEXING for Query Optimization
- Q18: UNION for Cheap vs Expensive Listings
- Q19: Occupancy Rate + Investment Decision with HAVING >= 10

## Files in this Repo
- queries.sql - Q1 to Q19 ke saare SQL queries
- README.md - Project summary

## How to Run
1. MySQL me database banao
2. listings, calendar, reviews tables import karo
3. queries.sql ko ek-ek karke run karo

## Data Source
Inside Airbnb - Lisbon Dataset
