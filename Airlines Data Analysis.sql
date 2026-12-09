-- Longest flights
SELECT carrier, flight, distance
FROM flights
ORDER BY distance DESC
LIMIT 10;

-- Average air time by airline
SELECT carrier, AVG(air_time) AS avg_air_time
FROM flights
GROUP BY carrier
ORDER BY avg_air_time DESC;

-- Average departure delay
SELECT AVG(dep_delay) AS avg_departure_delay
FROM flights;

-- On-time departure percentage by airline.
-- Flights with a missing departure delay are excluded from the denominator.
SELECT
    carrier,
    100.0 * SUM(CASE WHEN dep_delay <= 0 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(dep_delay), 0) AS on_time_percentage
FROM flights
GROUP BY carrier
ORDER BY on_time_percentage DESC;

-- Average departure delay by day of the week
SELECT day, AVG(dep_delay) AS avg_departure_delay
FROM flights
GROUP BY day
ORDER BY day;

-- Average departure delay and scheduled departure time
SELECT
    AVG(dep_delay) AS avg_departure_delay,
    AVG(sched_dep_time) AS avg_scheduled_departure_time
FROM flights;

-- Busiest hours of the day
SELECT hour, COUNT(*) AS flight_count
FROM flights
GROUP BY hour
ORDER BY flight_count DESC;

-- Average departure delay by origin airport
SELECT origin, AVG(dep_delay) AS avg_departure_delay
FROM flights
GROUP BY origin
ORDER BY avg_departure_delay DESC;
