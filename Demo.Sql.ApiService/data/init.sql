-- Create the Weather database
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = N'Weather')
BEGIN
  CREATE DATABASE weather;
END;
GO

USE weather;
GO

-- Create the Summary table
IF OBJECT_ID(N'Summary', N'U') IS NULL
BEGIN
    CREATE TABLE Summary
    (
        Id        INT PRIMARY KEY IDENTITY(1,1) ,
        FirstName VARCHAR(255) NOT NULL,
        LastName  VARCHAR(255) NOT NULL,
        Email     VARCHAR(255) NULL,
        Phone     VARCHAR(255) NULL
    );
END;
GO
