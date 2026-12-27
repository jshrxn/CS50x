-- Keep a log of any SQL queries you execute as you solve the mystery.

-- Establish the incident by looking into the reports
SELECT *
FROM crime_scene_reports -- Extract leads from interviews

SELECT *
FROM interviews
-- extracted 3 leads: left by car, withdrew money at an atm,
-- and took the earliest flight next day after a short phone call

-- Inspect info from bakery security logs to find the 1st lead
SELECT *
FROM bakery_security_logs
-- extracted the lead license plate that had left and/or
-- have the activity "exit" on the same timeframe the theft happened

-- 1st lead query: Left the bakery parking lot(10:15-10:25)
SELECT name
FROM people
WHERE license_plate IN
        (SELECT license_plate
         FROM bakery_security_logs
         WHERE YEAR = 2025
             AND MONTH = 7
             AND DAY = 28
             AND HOUR = 10
             AND MINUTE BETWEEN 15 AND 25
             AND activity = 'exit');

-- Inspect bank accounts and atm transactions table for the second lead
SELECT *
FROM bank_accounts
SELECT *
FROM atm_transactions
-- extracted the account number of the lead on the ATM on Leggett Street in the exact timeframe of the theft

-- 2nd lead Query: Withdrew from the ATM on Leggett Street
SELECT name
FROM people
WHERE id IN
        (SELECT person_id
         FROM bank_accounts
         WHERE account_number IN
                 (SELECT account_number
                  FROM atm_transactions
                  WHERE YEAR = 2025
                      AND MONTH = 7
                      AND DAY = 28
                      AND transaction_type = 'withdraw'
                      AND atm_location = 'Leggett Street'));

-- Inspect phone calls for the exact timeframe for the 3rd lead
SELECT *
FROM phone_calls -- extracted the phone call in the exact timeframe the theft happened

 -- 3rd Query: Made a short phone call( <60s )
SELECT name
FROM people
WHERE phone_number IN
        (SELECT caller
         FROM phone_calls
         WHERE YEAR = 2025
             AND MONTH = 7
             AND DAY = 28
             AND duration < 60);

-- Inspected the passengers, flights, and airports table for the 3rd lead who took the earliest flight out of fiftyville the next day
SELECT *
FROM passengers
SELECT *
FROM airports
SELECT *
FROM flights
-- extracted matching airport id's and exact flight timeframe the thief took the next day

-- 4th Query: Took the earliest flight out of fiftyville the next day
SELECT name
FROM people
WHERE passport_number IN
        (SELECT passport_number
         FROM passengers
         WHERE flight_id IN
                 (SELECT id
                  FROM flights
                  WHERE origin_airport_id =
                          (SELECT id
                           FROM aiports
                           WHERE city = 'Fiftyville'
                               AND YEAR = 2025
                               AND MONTH = 7
                               AND DAY = 29
                           ORDER BY HOUR,
                                    MINUTE))
         LIMIT 1; )

-- The one name appearing in all four list is the thief, therefore after running all queries,
-- found out the thief is Bruce


-- The accomplice is whoever the thief called
    SELECT name
    FROM people WHERE phone_number IN
        (SELECT receiver
         FROM phone_calls
         WHERE YEAR = 2025
             AND MONTH = 7
             AND DAY = 28
             AND duration < 60
             AND caller =
                 (SELECT phone_number
                  FROM people
                  WHERE name = 'Bruce'));
-- Therefore the accomplice name is Robin


-- The destination city comes from the flight's destination airport_id
SELECT city
FROM airports
WHERE id =
        (SELECT destination_airport_id
         FROM flights
         WHERE id = 36);
-- Therefore the destination city is New York City
