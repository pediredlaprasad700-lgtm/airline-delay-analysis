-- Total Flights
SELECT COUNT(*) AS total_flights
FROM airline_delay_data;

-- Average Arrival Delay
SELECT AVG(arrival_delay) AS avg_delay
FROM airline_delay_data;

-- Airline Performance
SELECT airline, AVG(arrival_delay) AS avg_delay
FROM airline_delay_data
GROUP BY airline
ORDER BY avg_delay DESC;

-- Delay Reasons Analysis
SELECT delay_reason, COUNT(*) AS total_delays
FROM airline_delay_data
GROUP BY delay_reason
ORDER BY total_delays DESC;

-- Airport Performance
SELECT origin_airport, AVG(departure_delay) AS avg_dep_delay
FROM airline_delay_data
GROUP BY origin_airport;

-- Top Delayed Routes
SELECT origin_airport, destination_airport, AVG(arrival_delay) AS avg_delay
FROM airline_delay_data
GROUP BY origin_airport, destination_airport
ORDER BY avg_delay DESC
LIMIT 10;

-- Monthly Trend
SELECT MONTH(flight_date) AS month, AVG(arrival_delay) AS avg_delay
FROM airline_delay_data
GROUP BY month
ORDER BY month;