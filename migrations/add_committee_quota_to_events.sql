-- Migration: add_committee_quota_to_events
-- Description: Adds a `committee_quota` INT column to the events table so that
--              admins can configure the maximum number of committee members
--              allowed per event. Defaults to 10 if not explicitly set.
--
-- This script is idempotent: the ALTER is guarded by an IF-NOT-EXISTS check
-- via a stored procedure so it is safe to run more than once.
--
-- Run against the `facultyware` database:
--   mysql -u <user> -p facultyware < migrations/add_committee_quota_to_events.sql

DROP PROCEDURE IF EXISTS _migration_add_committee_quota;

DELIMITER $$
CREATE PROCEDURE _migration_add_committee_quota()
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM   information_schema.COLUMNS
    WHERE  TABLE_SCHEMA = DATABASE()
      AND  TABLE_NAME   = 'events'
      AND  COLUMN_NAME  = 'committee_quota'
  ) THEN
    ALTER TABLE `events`
      ADD COLUMN `committee_quota` INT NOT NULL DEFAULT 10
        COMMENT 'Maximum number of committee members allowed for this event'
        AFTER `quota`;
  END IF;
END$$
DELIMITER ;

CALL _migration_add_committee_quota();
DROP PROCEDURE IF EXISTS _migration_add_committee_quota;
