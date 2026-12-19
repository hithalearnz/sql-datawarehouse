
/*
========================================================
Create Database and Schemas
========================================================
Script Purpose:
    This script creates the DataWarehouse database.
    If the database already exists, it is dropped
    and recreated.

    The following schemas are created:
    - Bronze : Raw source data
    - Silver : Cleaned and transformed data
    - Gold   : Business-ready analytical data

WARNING:
    Executing this script will permanently delete
    all existing data in the DataWarehouse database.

Author: Harshitha Venkatesh
========================================================
*/

USE master;
GO

-- Drop and recreate the database if it already exists
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE DataWarehouse;
END;
GO

-- Create the DataWarehouse database
CREATE DATABASE DataWarehouse;
GO

-- Switch to the DataWarehouse database
USE DataWarehouse;
GO

-- Create Bronze Schema
CREATE SCHEMA bronze;
GO

-- Create Silver Schema
CREATE SCHEMA silver;
GO

-- Create Gold Schema
CREATE SCHEMA gold;
GO
