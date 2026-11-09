-- ==========================================
-- PART 2: INSERT SAMPLE DATA (DML)
-- ==========================================

-- 1. INSERT CATEGORIES

INSERT INTO category (name) VALUES
('Fruit'),
('Vegetable'),
('Grains'),
('Protein'),
('Dairy');


-- 2. INSERT USERS
-- Demo passwords only; real passwords must be hashed.

INSERT INTO app_user
(username, password, email, role)
VALUES
('user1', 'pass1', 'user1@email.com', 'customer'),
('coach1', 'pass2', 'coach1@email.com', 'admin');


-- 3. INSERT FOODS

INSERT INTO food (
    foodName,
    servingSize,
    calories,
    cholesterol,
    sodium,
    carbohydrates,
    protein,
    totalFat,
    saturatedFat,
    transFat,
    categoryID
)
VALUES
('Apple', 1, 85, 0, 0, 21, 0, 0, 0, 0, 1),
('Bread', 1, 74, 0, 118, 14, 3, 1, 0, 0, 3),
('Brussel Sprouts', 1, 50, 0, 22, 8, 3, 0, 0, 0, 2),
('Chicken Breast', 1, 145, 86, 55, 0, 24, 5, 0, 0, 4),
('White Rice', 1, 162, 0, 0, 36, 3, 0, 0, 0, 3),
('Whole Milk', 1, 152, 30, 95, 12, 8, 8, 5, 0, 5);


-- 4. INSERT MEALS

INSERT INTO meal (date, mealType, userID) VALUES
('2026-11-01', 'Breakfast', 1),
('2026-11-01', 'Lunch', 1),
('2026-11-01', 'Dinner', 1);


-- 5. INSERT GOALS

INSERT INTO goal (
    dailyCaloricIntake,
    dailyProteinTarget,
    dailyCarbohydrateTarget,
    dailyFatTarget,
    goalDate,
    userID
)
VALUES
(1500, 100, 130, 50, '2026-11-01', 1),
(2000, 120, 110, 40, '2026-11-02', 1);


-- 6. INSERT MEAL-FOOD RELATIONSHIPS

INSERT INTO meal_food (mealID, foodID) VALUES
(1, 1),
(1, 2),
(1, 6),
(2, 4),
(2, 5),
(3, 4),
(3, 3),
(3, 5);


