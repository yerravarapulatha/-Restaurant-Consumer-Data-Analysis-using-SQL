CREATE DATABASE RestaurantConsumerDB;
USE RestaurantConsumerDB;
CREATE TABLE consumers (
    Consumer_ID VARCHAR(10) PRIMARY KEY,
    City VARCHAR(255),
    State VARCHAR(255),
    Country VARCHAR(255),
    Latitude DECIMAL(10,7),
    Longitude DECIMAL(10,7),
    Smoker VARCHAR(10),
    Drink_Level VARCHAR(50),
    Transportation_Method VARCHAR(50),
    Marital_Status VARCHAR(20),
    Children VARCHAR(20),
    Age INT,
    Occupation VARCHAR(50),
    Budget VARCHAR(10)
);

CREATE TABLE restaurants (
    Restaurant_ID INT PRIMARY KEY,
    Name VARCHAR(255),
    City VARCHAR(255),
    State VARCHAR(255),
    Country VARCHAR(255),
    Zip_Code VARCHAR(10),
    Latitude DECIMAL(10,8),
    Longitude DECIMAL(11,8),
    Alcohol_Service VARCHAR(50),
    Smoking_Allowed VARCHAR(50),
    Price VARCHAR(10),
    Franchise VARCHAR(5),
    Area VARCHAR(10),
    Parking VARCHAR(50)
);
CREATE TABLE restaurant_cuisines (
    Restaurant_ID INT,
    Cuisine VARCHAR(255),
    PRIMARY KEY (Restaurant_ID, Cuisine),
    FOREIGN KEY (Restaurant_ID) REFERENCES restaurants(Restaurant_ID)
);
CREATE TABLE consumer_preferences (
    Consumer_ID VARCHAR(10),
    Preferred_Cuisine VARCHAR(255),
    PRIMARY KEY (Consumer_ID, Preferred_Cuisine),
    FOREIGN KEY (Consumer_ID) REFERENCES consumers(Consumer_ID)
);
select * from restaurant_cuisines;
CREATE TABLE ratings (
    Consumer_ID VARCHAR(10),
    Restaurant_ID INT,
    Overall_Rating INT,
    Food_Rating INT,
    Service_Rating INT,
    PRIMARY KEY (Consumer_ID, Restaurant_ID),
    FOREIGN KEY (Consumer_ID) REFERENCES consumers(Consumer_ID),
    FOREIGN KEY (Restaurant_ID) REFERENCES restaurants(Restaurant_ID)
);

#Using the WHERE clause to filter data based on specific criteria.

#1)List all details of consumers who live in the city of 'Cuernavaca'.
SELECT *
FROM consumers
WHERE City = 'Cuernavaca';

#2)Find the Consumer_ID, Age, and Occupation of all consumers who are 'Students' AND are 'Smokers'.
 SELECT Consumer_ID, Age, Occupation
FROM consumers
WHERE Occupation = 'students'
  AND Smoker = 'yes';
  
#3)List the Name, City, Alcohol_Service, and Price of all restaurants that serve 'Wine & Beer' and have a 'Medium' price level.
 select Name, City, Alcohol_Service, Price
 from restaurants where 
 Alcohol_Service='Wine & Beer'
 and price='Medium';
 select * from restaurants
 ;
 -- 4)Find the names and cities of all restaurants that are part of a 'Franchise
 select name, 
 city from restaurants 
 where Franchise='yes';
 
 #5)Show the Consumer_ID, Restaurant_ID, and Overall_Rating for all ratings where the Overall_Rating was 'Highly Satisfactory' (which corresponds to a value of 2, according to the data dictionary).

select Consumer_ID, Restaurant_ID,  
Overall_Rating from 
ratings where
 Overall_Rating=2;

#Questions JOINs with Subqueries
#1)List the names and cities of all restaurants that have an Overall_Rating of 2 (Highly Satisfactory) from at least one consumer.
select  r.name,r.city 
from restaurants r 
join ratings ra on
 r.restaurant_id=ra.restaurant_id 
 where ra.Overall_Rating=2;

#2)Find the Consumer_ID and Age of consumers who have rated restaurants located in 'San Luis Potosi'.

SELECT C.Consumer_ID, C.Age
FROM consumers C
JOIN ratings ra ON C.Consumer_ID = ra.Consumer_ID
JOIN restaurants r ON ra.Restaurant_ID = r.Restaurant_ID
WHERE r.City = 'San Luis Potosi';

#4)List the names of restaurants that serve 'Mexican' cuisine and have been rated by consumer 'U1001'.
SELECT DISTINCT r.Name
FROM restaurants r
inner JOIN restaurant_cuisines rc 
    ON r.Restaurant_ID = rc.Restaurant_ID
JOIN ratings ra
    ON r.Restaurant_ID = ra.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
  AND ra.Consumer_ID = 'U1001';

#5)Find all details of consumers who prefer 'American' cuisine AND have a 'Medium' budget.

SELECT *
FROM consumers C
JOIN consumer_preferences CP
    ON C.Consumer_ID = CP.Consumer_ID
WHERE CP.Preferred_Cuisine = 'American'
  AND C.Budget = 'Medium';
  
  
  #6)Find consumers (Consumer_ID, Age, Occupation) who have rated at least one restaurant but have NOT rated any restaurant that serves 'Italian' cuisine.
SELECT DISTINCT c.Consumer_ID, c.Age, c.Occupation
FROM Consumers c
WHERE c.Consumer_ID IN (
    SELECT r.Consumer_ID
    FROM Ratings r
)
AND c.Consumer_ID NOT IN (
    SELECT r.Consumer_ID
    FROM Ratings r
    JOIN Restaurant_Cuisines res ON r.Restaurant_ID = res.Restaurant_ID
    WHERE res.Cuisine = 'Italian'
);
#7)List restaurants (Name) that have received ratings from consumers older than 30.
SELECT DISTINCT r.Name
FROM Restaurants r
WHERE r.Restaurant_ID IN (
    SELECT ra.Restaurant_ID
    FROM Ratings ra
)
AND r.Restaurant_ID IN (
    SELECT ra.Restaurant_ID
    FROM Ratings ra
    JOIN Consumers c ON ra.Consumer_ID = c.Consumer_ID
    WHERE c.Age > 30
);
#8)Find the Consumer_ID and Occupation of consumers whose preferred cuisine is 'Mexican' and who have given an Overall_Rating of 0 to at least one restaurant (any restaurant).
SELECT DISTINCT c.Consumer_ID, c.Occupation
FROM Consumers c
JOIN Ratings r 
  ON c.Consumer_ID = r.Consumer_ID
JOIN Consumer_Preferences cp 
  ON c.Consumer_ID = cp.Consumer_ID
WHERE cp.Preferred_Cuisine = 'Mexican'
  AND r.Overall_Rating = 0;

#9)List the names and cities of restaurants that serve 'Pizzeria' cuisine and are located in a city where at least one 'Student' consumer lives.
SELECT DISTINCT r.Name, r.City
FROM Restaurants r
JOIN Restaurant_Cuisines rc 
  ON r.Restaurant_ID = rc.Restaurant_ID
JOIN Ratings ra 
  ON r.Restaurant_ID = ra.Restaurant_ID
JOIN Consumers c 
  ON ra.Consumer_ID = c.Consumer_ID
WHERE rc.Cuisine = 'Pizzeria'
  AND c.Occupation = 'student';
select * from restaurants;
select * from consumers;
#10)Find consumers (Consumer_ID, Age) who are 'Social Drinkers' and have rated a restaurant that has 'No' parking
SELECT c.Consumer_ID, c.Age
FROM Consumers c
JOIN Ratings ra 
  ON c.Consumer_ID = ra.Consumer_ID
JOIN Restaurants r 
  ON ra.Restaurant_ID = r.Restaurant_ID
WHERE c.Drink_Level = 'Social drinker'
  AND r.Parking = 'none';
  select * from restaurants;
select * from consumers;
  
-- Questions Emphasizing WHERE Clause and Order of Execution
-- 1)List Consumer_IDs and the count of restaurants they've rated, but only for consumers who are 'Students'. Show only students who have rated more than 2 restaurants.
SELECT c.Consumer_ID, 
COUNT(DISTINCT r.Restaurant_ID) AS Rated_Restaurant_Count
FROM Consumers c
JOIN Ratings ra 
  ON c.Consumer_ID = ra.Consumer_ID
JOIN Restaurants r 
  ON ra.Restaurant_ID = r.Restaurant_ID
WHERE c.Occupation = 'Student'
GROUP BY c.Consumer_ID
HAVING COUNT(DISTINCT r.Restaurant_ID) > 2;

-- 2)We want to categorize consumers by an 'Engagement_Score' which is their Age divided by 10 (integer division). List the Consumer_ID, Age, and this calculated Engagement_Score,but only for consumers whose Engagement_Score would be exactly 2 and who use 'Public' 
 SELECT c.Consumer_ID,
       c.Age,
       (c.Age / 10) AS Engagement_Score
FROM Consumers c
WHERE (c.Age / 10) = 2
  AND c.Transportation_method= 'Public';
  -- 
select * from restaurants;
-- 3) For each restaurant, calculate its average Overall_Rating. Then, list the restaurant Name, City, and its calculated average Overall_Rating,  but only for restaurants located in 'Cuernavaca' AND whose calculated average Overall_Rating is greater than 1.0.
select r.name,r.city ,
avg(overall_rating) as restaurrating 
from restaurants r 
join ratings ra on 
r.restaurant_id=ra.restaurant_id 
where r.city='Cuernavaca'
group by r.name, r.city 
having avg(ra.overall_rating)>1.0;


#4)Find consumers (Consumer_ID, Age) who are 'Married' and whose Food_Rating for any restaurant is equal to their Service_Rating for that same restaurant, but only consider ratings where the Overall_Rating was 2.

select c.Consumer_ID, c.Age from  consumers c join ratings ra on c.consumer_id= ra.consumer_id
where c.marital_status='married'
and
 ra.food_rating=ra.service_rating and ra.overall_rating=2;
select * from consumers;

#5)List Consumer_ID, Age, and the Name of any restaurant they rated, but only for consumers who are 'Employed' and have given a Food_Rating of 0 to at least one restaurant located in 'Ciudad Victoria'.
SELECT DISTINCT c.Consumer_ID, c.Age, r.Name
FROM Consumers c
JOIN Ratings ra 
  ON c.Consumer_ID = ra.Consumer_ID
JOIN Restaurants r 
  ON ra.Restaurant_ID = r.Restaurant_ID
WHERE ra.Food_Rating = 0
  AND c.Occupation = 'employed'
  AND r.City = 'Ciudad Victoria';
  
#Advanced SQL Concepts: Derived Tables, CTEs, Window Functions, Views, Stored Procedures
WITH ConsumersInSLP AS (
    SELECT c.Consumer_ID, c.Age
    FROM Consumers c
    WHERE c.City = 'San Luis Potosi'
)
SELECT DISTINCT cslp.Consumer_ID, 
       cslp.Age, 
       r.Name AS Restaurant_Name
FROM ConsumersInSLP cslp
JOIN Ratings ra 
  ON cslp.Consumer_ID = ra.Consumer_ID
JOIN Restaurants r 
  ON ra.Restaurant_ID = r.Restaurant_ID
JOIN Restaurant_Cuisines rc 
  ON r.Restaurant_ID = rc.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
  AND ra.Overall_Rating = 2;

-- 2)For each Occupation, find the average age of consumers. Only consider consumers who have made at least one rating.(Use a derived table to get consumers who have rated).
SELECT d.Occupation, AVG(d.Age) AS Avg_Age
FROM (
  SELECT DISTINCT c.Consumer_ID, c.Occupation, c.Age
  FROM Consumers c
  JOIN Ratings rt ON c.Consumer_ID = rt.Consumer_ID
) d
GROUP BY d.Occupation;

-- 3) Using a CTE to get all ratings for restaurants in 'Cuernavaca', rank these ratings within each restaurant based on Overall_Rating (highest first). Display Restaurant_ID, Consumer_ID, Overall_Rating, and the RatingRank.
WITH CuernavacaRatings AS (
  SELECT rt.Restaurant_ID, rt.Consumer_ID, rt.Overall_Rating
  FROM Ratings rt
  JOIN Restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
  WHERE r.City = 'Cuernavaca'
)
SELECT Restaurant_ID,
 Consumer_ID, Overall_Rating,
       RANK() OVER (PARTITION BY Restaurant_ID ORDER BY Overall_Rating DESC) AS RatingRank
FROM CuernavacaRatings ORDER BY Restaurant_ID, RatingRank;

-- 4)For each rating, show the Consumer_ID, Restaurant_ID, Overall_Rating, and also display the average Overall_Rating given by that specific consumer across all their ratings.
SELECT rt.Consumer_ID,
       rt.Restaurant_ID,
       rt.Overall_Rating,
       AVG(rt2.Overall_Rating) OVER (PARTITION BY rt.Consumer_ID) AS Consumer_Avg_Overall
FROM Ratings rt;

-- 5)Using a CTE, identify students who have a 'Low' budget. Then, for each of these students, list their top 3 most preferred cuisines based on the order they appear in the Consumer_Preferences table (use Consumer_ID + Preferred_Cuisine order).

WITH LowBudgetStudents AS (
  SELECT Consumer_ID
  FROM Consumers
  WHERE Occupation = 'Student' AND Budget = 'Low'
),
PrefsOrdered AS (
  SELECT cp.Consumer_ID, cp.Preferred_Cuisine,
         ROW_NUMBER() OVER (PARTITION BY cp.Consumer_ID ORDER BY cp.Consumer_ID, cp.Preferred_Cuisine) AS rn
  FROM Consumer_Preferences cp
  WHERE cp.Consumer_ID IN (SELECT Consumer_ID FROM LowBudgetStudents)
)
SELECT Consumer_ID, Preferred_Cuisine
FROM PrefsOrdered
WHERE rn <= 3
ORDER BY Consumer_ID, rn;


-- 6) Consider all ratings made by Consumer_ID = 'U1008'. For each rating, show Restaurant_ID, Overall_Rating, and the Overall_Rating of the next restaurant they rated (if any), ordered by Restaurant_ID. Use a derived table to filter this consumer's ratings first.
WITH U1008Ratings AS (
  SELECT Restaurant_ID, Overall_Rating
  FROM Ratings
  WHERE Consumer_ID = 'U1008'
)
SELECT Restaurant_ID, Overall_Rating,
       LEAD(Overall_Rating) OVER (ORDER BY Restaurant_ID) AS Next_Overall_Rating
FROM U1008Ratings
ORDER BY Restaurant_ID;

-- 7) Create a VIEW named HighlyRatedMexicanRestaurants that shows the Restaurant_ID, Name, and City of all Mexican restaurants that have an average Overall_Rating greater than 1.5.
CREATE VIEW HighlyRatedMexicanRestaurants AS
SELECT r.Restaurant_ID, r.Name, r.City
FROM Restaurants r
JOIN Ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
WHERE r.Country = 'Mexico'
GROUP BY r.Restaurant_ID, r.Name, r.City
HAVING AVG(rt.Overall_Rating) > 1.5;
select * from restaurants;
-- First ensure the HighlyRatedMexicanRestaurants view exists. Then, using a CTE to find consumers who prefer 'Mexican' cuisine, list those consumers (Consumer_ID) who have not rated any restaurant listed in that view.
WITH MexicanLovers AS (
  SELECT DISTINCT Consumer_ID
  FROM Consumer_Preferences
  WHERE Preferred_Cuisine = 'Mexican'
)
SELECT ml.Consumer_ID
FROM MexicanLovers ml
WHERE ml.Consumer_ID NOT IN (
  SELECT DISTINCT rt.Consumer_ID
  FROM Ratings rt
  JOIN HighlyRatedMexicanRestaurants hrm ON rt.Restaurant_ID = hrm.Restaurant_ID
);
-- 8)Create a stored procedure GetRestaurantRatingsAboveThreshold that accepts a p_restaurant_id and p_min_overall_rating, returning Consumer_ID, Overall_Rating, Food_Rating, Service_Rating where Overall_Rating >= threshold. (MySQL syntax example)
DELIMITER $$
CREATE PROCEDURE GetRestaurantRatingsAboveThreshold(
    IN p_restaurant_id INT,
    IN p_min_overall_rating INT
)
BEGIN
    SELECT Consumer_ID, Overall_Rating, Food_Rating, Service_Rating
    FROM Ratings
    WHERE Restaurant_ID = p_restaurant_id
      AND Overall_Rating >= p_min_overall_rating;
END $$
DELIMITER ;

-- 9)dentify the top 2 highest-rated (by Overall_Rating) restaurants for each cuisine type. If ties in rating, include all tied restaurants. Display Cuisine, Restaurant_Name, City, and Overall_Rating.Compute average Overall_Rating per restaurant, then rank per cuisine and pick top 2 (include ties)
WITH AvgRatings AS (
  SELECT r.Cuisine, r.Restaurant_ID, r.Name, r.City,
         AVG(rt.Overall_Rating) AS AvgOverall
  FROM Restaurants r
  JOIN Ratings rt ON r.Restaurant_ID = rt.Restaurant_ID
  GROUP BY r.Cuisine, r.Restaurant_ID, r.Name, r.City
),
Ranked AS (
  SELECT Cuisine, Name, City, AvgOverall,
         DENSE_RANK() OVER (PARTITION BY Cuisine ORDER BY AvgOverall DESC) AS CuisineRank
  FROM AvgRatings
)
SELECT Cuisine, Name AS Restaurant_Name, City, AvgOverall AS Overall_Rating
FROM Ranked
WHERE CuisineRank <= 2
ORDER BY Cuisine, Overall_Rating DESC;

-- Create a VIEW ConsumerAverageRatings that lists Consumer_ID and their average Overall_Rating. Then, using this view and a CTE, find the top 5 consumers by average overall rating. For these top 5, list Consumer_ID, their average rating, and the number of 'Mexican' restaurants they have rated.
CREATE VIEW ConsumerAverageRatings AS
SELECT Consumer_ID, AVG(Overall_Rating) AS AvgOverall
FROM Ratings
GROUP BY Consumer_ID;

WITH RankedConsumers AS (
  SELECT Consumer_ID, AvgOverall,
         ROW_NUMBER() OVER (ORDER BY AvgOverall DESC) AS rn
  FROM ConsumerAverageRatings
)
SELECT rc.Consumer_ID, rc.AvgOverall, 
       COALESCE(SUM(CASE WHEN r.Cuisine = 'Mexican' THEN 1 ELSE 0 END),0) AS Mexican_Rated_Count
FROM RankedConsumers rc
LEFT JOIN Ratings rt ON rc.Consumer_ID = rt.Consumer_ID
LEFT JOIN Restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
WHERE rc.rn <= 5
GROUP BY rc.Consumer_ID, rc.AvgOverall
ORDER BY rc.AvgOverall DESC;

-- Create a stored procedure GetConsumerSegmentAndRestaurantPerformance that accepts a p_consumer_id. The procedure:

-- determines Spending Segment from Budget lists Restaurant_Name, Overall_Rating given by the consumer, the restaurant's average Overall_Rating, a Performance_Flag (Above/At/Below Average), and ranks restaurants for that consumer. (MySQL example)

DELIMITER $$
CREATE PROCEDURE GetConsumerSegmentAndRestaurantPerformance(
    IN p_consumer_id VARCHAR(50)
)
BEGIN
  -- Determine spending segment
  SELECT
    c.Consumer_ID,
    CASE c.Budget
      WHEN 'Low' THEN 'Budget Conscious'
      WHEN 'Medium' THEN 'Moderate Spender'
      WHEN 'High' THEN 'Premium Spender'
      ELSE 'Unknown Budget'
    END AS Spending_Segment
  FROM Consumers c
  WHERE c.Consumer_ID = p_consumer_id;

  -- Main results: each restaurant rated by the consumer with comparisons to restaurant averages
  SELECT
    r.Name AS Restaurant_Name,
    rt.Overall_Rating AS Consumer_Overall_Rating,
    r_avg.Restaurant_Avg_Overall,
    CASE
      WHEN rt.Overall_Rating > r_avg.Restaurant_Avg_Overall THEN 'Above Average'
      WHEN rt.Overall_Rating = r_avg.Restaurant_Avg_Overall THEN 'At Average'
      ELSE 'Below Average'
    END AS Performance_Flag,
    RANK() OVER (ORDER BY rt.Overall_Rating DESC) AS Consumer_Rank
  FROM Ratings rt
  JOIN Restaurants r ON rt.Restaurant_ID = r.Restaurant_ID
  JOIN (
    SELECT Restaurant_ID, AVG(Overall_Rating) AS Restaurant_Avg_Overall
    FROM Ratings
    GROUP BY Restaurant_ID
  ) r_avg ON rt.Restaurant_ID = r_avg.Restaurant_ID
  WHERE rt.Consumer_ID = p_consumer_id
  ORDER BY rt.Overall_Rating DESC;
END $$
DELIMITER ;




