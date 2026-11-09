-- ==========================================
-- PART 4: CRUD OPERATIONS
-- ==========================================


-- ==========================================
-- SELECT QUERY 1:
-- View a User's Meal History
-- ==========================================

-- Retrieves meals consumed by User 1
-- on November 1, 2026.
-- Displays the date, meal type, food name,
-- and calories for each food.

SELECT
    m.date,
    m.mealType,
    f.foodName,
    f.calories
FROM meal AS m
JOIN meal_food AS mf
    ON m.mealID = mf.mealID
JOIN food AS f
    ON mf.foodID = f.foodID
WHERE m.userID = 1
    AND m.date = '2026-11-01'
ORDER BY m.mealID, f.foodName;



-- ==========================================
-- SELECT QUERY 2:
-- Calculate Total Daily Calories
-- ==========================================

-- Calculates the total calories consumed
-- by User 1 on November 1, 2026.
-- SUM adds the calories from each food.
-- GROUP BY groups records by date.

SELECT
    m.date,
    SUM(f.calories) AS totalCalories
FROM meal AS m
JOIN meal_food AS mf
    ON m.mealID = mf.mealID
JOIN food AS f
    ON mf.foodID = f.foodID
WHERE m.userID = 1
    AND m.date = '2026-11-01'
GROUP BY m.date;



-- ==========================================
-- INSERT QUERY:
-- Add New Meals
-- ==========================================

-- User 1 records two new meals
-- for November 2, 2026.

INSERT INTO meal (date, mealType, userID)
VALUES
('2026-11-02', 'brunch', 1),
('2026-11-02', 'dinner', 1);


-- Verify the inserted meals.

SELECT *
FROM meal
WHERE userID = 1
    AND date = '2026-11-02';



-- ==========================================
-- UPDATE QUERY:
-- Modify a User's Daily Calorie Goal
-- ==========================================

-- Display the goal before updating.

SELECT *
FROM goal
WHERE userID = 1
    AND goalDate = '2026-11-01';


-- Change the daily calorie goal
-- from 1500 to 1800.

UPDATE goal
SET dailyCaloricIntake = 1800
WHERE userID = 1
    AND goalDate = '2026-11-01';


-- Verify the updated goal.

SELECT *
FROM goal
WHERE userID = 1
ORDER BY goalDate;



-- ==========================================
-- DELETE QUERY:
-- Remove an Incorrectly Recorded Meal
-- ==========================================

-- Display meals before deleting.

SELECT *
FROM meal
WHERE userID = 1
    AND date = '2026-11-02';


-- Delete the brunch recorded by User 1
-- on November 2, 2026.

DELETE FROM meal
WHERE userID = 1
    AND date = '2026-11-02'
    AND mealType = 'brunch';


-- Verify the meal was deleted.

SELECT *
FROM meal
WHERE userID = 1
ORDER BY date, mealID;



-- ==========================================
-- END OF PROJECT PHASE 02 SQL SCRIPT
-- ==========================================
