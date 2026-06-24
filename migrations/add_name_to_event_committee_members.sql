-- Migration: add_name_to_event_committee_members
-- Description: Adds a `name` VARCHAR(255) column to event_committee_members so
--              that committee members can be stored by name directly (without
--              requiring a reference to the employees table).  The existing
--              employee_id column is kept for backward compatibility but is made
--              nullable and its NOT-NULL foreign-key constraint is relaxed.
--
-- This script is idempotent: each ALTER is guarded by an IF-NOT-EXISTS /
-- IF-EXISTS check via a stored procedure so it is safe to run more than once.
--
-- Run against the `facultyware` database:
--   mysql -u <user> -p facultyware < migrations/add_name_to_event_committee_members.sql

-- -----------------------------------------------------------------------
-- Step 1: Add the `name` column (after event_id) if it does not yet exist
-- -----------------------------------------------------------------------
DROP PROCEDURE IF EXISTS _migration_add_name_col;

DELIMITER $$
CREATE PROCEDURE _migration_add_name_col()
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM   information_schema.COLUMNS
    WHERE  TABLE_SCHEMA = DATABASE()
      AND  TABLE_NAME   = 'event_committee_members'
      AND  COLUMN_NAME  = 'name'
  ) THEN
    ALTER TABLE `event_committee_members`
      ADD COLUMN `name` VARCHAR(255) NULL AFTER `event_id`;
  END IF;
END$$
DELIMITER ;

CALL _migration_add_name_col();
DROP PROCEDURE IF EXISTS _migration_add_name_col;

-- -----------------------------------------------------------------------
-- Step 2: Drop the foreign-key constraint on employee_id (if it exists)
--         so we can relax the column to NULL.
-- -----------------------------------------------------------------------
DROP PROCEDURE IF EXISTS _migration_drop_fk;

DELIMITER $$
CREATE PROCEDURE _migration_drop_fk()
BEGIN
  IF EXISTS (
    SELECT 1
    FROM   information_schema.TABLE_CONSTRAINTS
    WHERE  TABLE_SCHEMA     = DATABASE()
      AND  TABLE_NAME       = 'event_committee_members'
      AND  CONSTRAINT_NAME  = 'event_committee_members_employee_id_foreign'
      AND  CONSTRAINT_TYPE  = 'FOREIGN KEY'
  ) THEN
    ALTER TABLE `event_committee_members`
      DROP FOREIGN KEY `event_committee_members_employee_id_foreign`;
  END IF;
END$$
DELIMITER ;

CALL _migration_drop_fk();
DROP PROCEDURE IF EXISTS _migration_drop_fk;

-- -----------------------------------------------------------------------
-- Step 3: Make employee_id nullable (backward-compatible; new rows that
--         store a name directly will leave employee_id as NULL).
-- -----------------------------------------------------------------------
DROP PROCEDURE IF EXISTS _migration_nullable_employee_id;

DELIMITER $$
CREATE PROCEDURE _migration_nullable_employee_id()
BEGIN
  -- Only modify if the column is still NOT NULL
  IF EXISTS (
    SELECT 1
    FROM   information_schema.COLUMNS
    WHERE  TABLE_SCHEMA = DATABASE()
      AND  TABLE_NAME   = 'event_committee_members'
      AND  COLUMN_NAME  = 'employee_id'
      AND  IS_NULLABLE  = 'NO'
  ) THEN
    ALTER TABLE `event_committee_members`
      MODIFY COLUMN `employee_id` BIGINT UNSIGNED NULL;
  END IF;
END$$
DELIMITER ;

CALL _migration_nullable_employee_id();
DROP PROCEDURE IF EXISTS _migration_nullable_employee_id;
