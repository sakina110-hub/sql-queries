create database Ola;
Use Ola;

DESCRIBE Bookings;

#1. Retrieve all successful bookings:
Create View Successful_Bookings AS
SELECT * FROM bookings
WHERE 'Booking Status' ='Success';

SHOW CREATE VIEW Successful_Bookings;

#2.Find the average distance of each vehicle type
SELECT `Vehicle Type`, AVG(`Ride Distance`)
as avg_distance FROM bookings
GROUP BY `Vehicle Type`;

#3.Get the total number of canceled rides by customers
Create View `canceled by customers` As
SELECT COUNT(*) FROM bookings
WHERE `Booking Status` = 'canceled by Customer';

#4.List the top 5 customers whobooked the higest number of rides
SELECT `Customer ID`, COUNT(`Booking ID`) AS total_rides
FROM bookings
GROUP BY `Customer ID`
ORDER BY total_rides DESC
LIMIT 5; 

#5. Get the number of rides get cancelled by drivers due to personal and car related issues
Create View Rides_Canceled_by_Driver_issues As
SELECT COUNT(*) FROM bookings
WHERE `Canceled by Driver` = 'Personal & Car related issues';

#6.Find the maximum and minimum driver ratings for Prime Sedan bookings:
SELECT 
  MAX(`Driver Rating`) AS max_rating,
  MIN(`Driver Rating`) AS min_rating,
  AVG(`Driver Rating`) AS avg_rating
FROM bookings
WHERE `Vehicle Type` = 'Prime Sedan';

#7.Creating View...
Create View Max_Min_Driver_Rating As
SELECT 
  MAX(`Driver Rating`) AS max_rating,
  MIN(`Driver Rating`) AS min_rating,
  AVG(`Driver Rating`) AS avg_rating
FROM bookings
WHERE `Vehicle Type` = 'Prime Sedan';

#8.Retrieve all rides where payments were made using UPI:
#SELECT * FROM bookings
#WHERE Payment_Method = 'UPI';

#9.Find the average customer rating per vehicle
SELECT `Vehicle Type`, AVG(`Driver Rating`) AS avg_driver_rating
FROM bookings
GROUP BY `Vehicle Type`;

#creating view...
Create View Avg_Driver_Rating As
SELECT `Vehicle Type`, AVG(`Driver Rating`) AS avg_driver_rating
FROM bookings
GROUP BY `Vehicle Type`;

#10.Calculate the total booking value of rides completed successfully
SELECT SUM(Fare) AS total_successful_value
FROM bookings
WHERE `Booking Status` = 'Success';

#11.List all incomplete rides along with the reason
SELECT 
  `Booking ID`, 
  `Canceled by Customer`, 
  `Cancel Reason Customer`, 
  `Canceled by Driver`, 
  `Cancel Reason Driver`
FROM Bookings
WHERE 
  `Canceled by Customer` IS NOT NULL 
  OR `Canceled by Driver` IS NOT NULL;