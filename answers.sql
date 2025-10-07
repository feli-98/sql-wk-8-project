-- Create the database
CREATE DATABASE FoodWasteLogger;
USE FoodWasteLogger;

-- Create users table
CREATE TABLE Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    Username VARCHAR(100) NOT NULL UNIQUE,
    Role ENUM('Staff', 'Manager') NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create categories table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) NOT NULL UNIQUE,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create units table (only 'kg')
CREATE TABLE Units (
    UnitID INT PRIMARY KEY AUTO_INCREMENT,
    UnitName VARCHAR(50) NOT NULL UNIQUE
);

-- Create foodItems table
CREATE TABLE FoodItems (
    FoodItemID INT PRIMARY KEY AUTO_INCREMENT,
    FoodName VARCHAR(100) NOT NULL UNIQUE,
    CategoryID INT NOT NULL,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create WasteReasons table
CREATE TABLE WasteReasons (
    ReasonID INT PRIMARY KEY AUTO_INCREMENT,
    ReasonText VARCHAR(255) NOT NULL UNIQUE,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create WasteEntries table
CREATE TABLE WasteEntries (
    EntryID INT PRIMARY KEY AUTO_INCREMENT,
    EntryDate DATE NOT NULL,
    Quantity DECIMAL(5,2) NOT NULL CHECK (Quantity > 0),
    UnitID INT NOT NULL,
    FoodItemID INT NOT NULL,
    ReasonID INT,
    UserID INT NOT NULL,
    FOREIGN KEY (UnitID) REFERENCES Units(UnitID),
    FOREIGN KEY (FoodItemID) REFERENCES FoodItems(FoodItemID),
    FOREIGN KEY (ReasonID) REFERENCES WasteReasons(ReasonID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Top 5 Wasted Items This Month
SELECT 
    fi.FoodName,
    SUM(we.Quantity) AS TotalWasted,
    un.UnitName,
    c.CategoryName,
    u.Username
FROM WasteEntries we
JOIN FoodItems fi ON we.FoodItemID = fi.FoodItemID
JOIN Categories c ON fi.CategoryID = c.CategoryID
JOIN Users u ON we.UserID = u.UserID
JOIN Units un ON we.UnitID = un.UnitID
WHERE MONTH(we.EntryDate) = MONTH(CURRENT_DATE)
  AND YEAR(we.EntryDate) = YEAR(CURRENT_DATE)
GROUP BY fi.FoodName, un.UnitName, c.CategoryName, u.Username
ORDER BY TotalWasted DESC
LIMIT 5;

-- Sample Data Inserts
INSERT INTO Users (Username, Role)
VALUES ('Felistus', 'Manager'), ('Alexa', 'Staff');

INSERT INTO Categories (CategoryName)
VALUES ('Perishables'), ('Cooked'), ('Raw');

INSERT INTO Units (UnitName)
VALUES ('kg');

INSERT INTO FoodItems (FoodName, CategoryID)
VALUES ('Tomatoes', 1), ('Rice', 2), ('Spinach', 1), ('Chicken', 2);

INSERT INTO WasteReasons (ReasonText)
VALUES ('Overripe'), ('Leftovers'), ('Spoiled'), ('Burnt');

-- All entries use 'kg' as the sample unit
INSERT INTO WasteEntries (EntryDate, Quantity, UnitID, FoodItemID, ReasonID, UserID)
VALUES 
('2025-10-01', 3.5, 1, 1, 1, 1),
('2025-10-02', 2.0, 1, 2, 2, 2),
('2025-10-03', 1.5, 1, 3, 3, 1),
('2025-10-04', 2.5, 1, 4, 4, 2),
('2025-10-05', 2.0, 1, 1, 1, 1);