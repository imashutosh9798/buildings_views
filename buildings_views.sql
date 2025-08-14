-- Create the Buildings table
CREATE TABLE Buildings (
    BuildingID INTEGER PRIMARY KEY,
    BuildingName TEXT NOT NULL,
    Location TEXT NOT NULL,
    Floors INTEGER NOT NULL,
    Owner TEXT,
    YearBuilt INTEGER
);

-- Insert sample building data
INSERT INTO Buildings (BuildingID, BuildingName, Location, Floors, Owner, YearBuilt) VALUES
(1, 'Sunrise Tower', 'New York', 25, 'John Realty', 2005),
(2, 'Green Plaza', 'Los Angeles', 18, 'Eco Builders', 2010),
(3, 'Skyline Heights', 'Chicago', 40, 'Urban Estates', 2018),
(4, 'Blue Horizon', 'Miami', 12, 'Coastal Group', 2002),
(5, 'Grand Central', 'New York', 30, 'Metro Holdings', 2015);

-- 1. Create a simple view - Buildings in New York
CREATE VIEW NY_Buildings AS
SELECT BuildingName, Location, Floors
FROM Buildings
WHERE Location = 'New York';

-- 2. Create a view - Tall buildings (Floors > 20)
CREATE VIEW Tall_Buildings AS
SELECT BuildingName, Location, Floors
FROM Buildings
WHERE Floors > 20
ORDER BY Floors DESC;

-- 3. Create a view with computed column - Building Age
CREATE VIEW Building_Age AS
SELECT BuildingName, Location, (strftime('%Y','now') - YearBuilt) AS Age_Years
FROM Buildings;

-- 4. Update a building through a view (if updateable)
UPDATE NY_Buildings
SET Floors = 28
WHERE BuildingName = 'Sunrise Tower';

-- 5. Drop a view
DROP VIEW IF EXISTS NY_Buildings;
