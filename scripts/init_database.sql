/* 
=============================================================
Create Database and Schemas
=============================================================
Purpose:
    Creates the 'DataWarehouse' database, dropping it first if it
    already exists, then creates three schemas: bronze, silver, gold.

WARNING:
    This script deletes the entire 'DataWarehouse' database if it
    exists. All data in it is permanently lost. Run with caution.
=============================================================
 */

USE master;
GO

-- Drop and recreate the database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create the schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
