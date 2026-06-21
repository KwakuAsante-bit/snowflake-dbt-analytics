-- Example Snowflake setup script for this analytics project.
-- Replace usernames and passwords with secure values in a real environment.

create warehouse if not exists analytics_wh
  warehouse_size = 'xsmall'
  auto_suspend = 60
  auto_resume = true;

create database if not exists analytics_db;

create schema if not exists analytics_db.raw;
create schema if not exists analytics_db.staging;
create schema if not exists analytics_db.intermediate;
create schema if not exists analytics_db.marts;
create schema if not exists analytics_db.snapshots;

use warehouse analytics_wh;
use database analytics_db;
