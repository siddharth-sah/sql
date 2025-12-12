--SQL CRUD Basics 
--Create
-- Create Database

CREATE DATABASE chai_db;
-- Connect/Select Database
USE chai_db;
-- Creating Table
CREATE TABLE
    chai_store (
        id SERIAL PRIMARY KEY,
        chai_name VARCHAR(50),
        price DECIMAL(5, 2),
        chai_type VARCHAR(50),
        is_available BOOLEAN
    );

--Insert

-- Inserting values into the table
INSERT INTO
    chai_store (chai_name, price, chai_type, is_available)
VALUES
    ('Masala Chai', 30.00, 'spiced', TRUE),
    ('Green chai', 25.00, 'herbal', TRUE),
    ('Black Chai', 20.00, 'classic', TRUE),
    ('Iced Chai', 35.00, 'cold', False),
    ('Olang Chai', 40.00, 'specality', TRUE);

--Read

-- Display entire records from table
    SELECT * FROM chai_store;

-- Display all chai names , prices and chai TYPE using column Alliases like chai name, cost in inr,chai type
    SELECT chai_name AS "CHAI NAME",
    price AS "COST IN INR",
    chai_type AS "CHAI TYPE" From chai_store;

-- Find all chai varities that have the word "chai" in their name
SELECT *
From chai_store
WHERE chai_name LIKE '%Chai%';

SELECT *
From chai_store
WHERE chai_name = 'Black Chai';

--List all  chai varities that costs less than 30
SELECT *
FROM chai_store
WHERE price <30

--Show some chai varieties sorted from price highest to lowest
SELECT *
FROM chai_store
ORDER BY price DESC;

-- Update

--Update Iced chai price and marK as available

UPDATE chai_store
SET price = 38.00 , is_available = TRUE
WHERE chai_name = 'Iced Chai'; 
 

 -- Delete
 
 --Delete black chai

 DELETE FROM chai_store
 WHERE chai_name = 'Black Chai'
 