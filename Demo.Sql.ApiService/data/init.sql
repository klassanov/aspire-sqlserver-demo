-- Create the Weather database
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = N'Weather')
BEGIN
  CREATE DATABASE weather;
END;
GO

USE weather;
GO

-- Create the Summary table
IF OBJECT_ID(N'Summaries', N'U') IS NULL
BEGIN
    CREATE TABLE Summary
    (
        Id        INT PRIMARY KEY IDENTITY(1,1) ,
        [Description] VARCHAR(255) NOT NULL
    );
END;
GO

-- Insert initial data into the Summary table
IF NOT EXISTS (SELECT 1 FROM Summary)
BEGIN
    INSERT INTO Summary ([Description])
    VALUES
    ('Freezing'),
    ('Bracing'),
    ('Chilly'),
    ('Cool'),
    ('Mild'),
    ('Warm'),
    ('Balmy'),
    ('Hot'),
    ('Sweltering'),
    ('Scorching');
END;
GO
