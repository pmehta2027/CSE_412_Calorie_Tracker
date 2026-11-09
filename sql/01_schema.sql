-- ==========================================
-- CSE 412: Calorie Tracker Database
-- Phase 02 - PostgreSQL Implementation
-- ==========================================


-- ==========================================
-- PART 1: CREATE TABLES (DDL)
-- ==========================================

-- 1. USER TABLE

CREATE TABLE app_user (
    userID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(30) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(254) UNIQUE NOT NULL,
    role VARCHAR(50) NOT NULL
);


-- 2. CATEGORY TABLE

CREATE TABLE category (
    categoryID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(30) NOT NULL
);


-- 3. FOOD TABLE

CREATE TABLE food (
    foodID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    foodName VARCHAR(30) NOT NULL,
    servingSize INT NOT NULL,
    calories INT NOT NULL,
    cholesterol INT NOT NULL,
    sodium INT NOT NULL,
    carbohydrates INT NOT NULL,
    protein INT NOT NULL,
    totalFat INT NOT NULL,
    saturatedFat INT NOT NULL,
    transFat INT NOT NULL,
    categoryID INT NOT NULL,

    CONSTRAINT fk_food_category
        FOREIGN KEY (categoryID)
        REFERENCES category(categoryID)
);


-- 4. MEAL TABLE

CREATE TABLE meal (
    mealID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    date DATE NOT NULL,
    mealType VARCHAR(30) NOT NULL,
    userID INT NOT NULL,

    CONSTRAINT fk_meal_user
        FOREIGN KEY (userID)
        REFERENCES app_user(userID)
        ON DELETE CASCADE
);


-- 5. GOAL TABLE

CREATE TABLE goal (
    goalID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dailyCaloricIntake INT NOT NULL,
    dailyProteinTarget INT NOT NULL,
    dailyCarbohydrateTarget INT NOT NULL,
    dailyFatTarget INT NOT NULL,
    goalDate DATE NOT NULL,
    userID INT NOT NULL,

    CONSTRAINT fk_goal_user
        FOREIGN KEY (userID)
        REFERENCES app_user(userID)
        ON DELETE CASCADE
);


-- 6. MEAL-FOOD JUNCTION TABLE

CREATE TABLE meal_food (
    mealID INT NOT NULL,
    foodID INT NOT NULL,

    PRIMARY KEY (mealID, foodID),

    CONSTRAINT fk_meal_food_meal
        FOREIGN KEY (mealID)
        REFERENCES meal(mealID)
        ON DELETE CASCADE,

    CONSTRAINT fk_meal_food_food
        FOREIGN KEY (foodID)
        REFERENCES food(foodID)
);


