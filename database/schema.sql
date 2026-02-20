-- EcoQuest Database Schema
-- Run this in MySQL Workbench or MySQL CLI

-- Create the database
CREATE DATABASE IF NOT EXISTS ecoquest_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE ecoquest_db;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100)        NOT NULL,
    email      VARCHAR(150)        NOT NULL UNIQUE,
    password   VARCHAR(255)        NOT NULL,   -- BCrypt hash
    points     INT                 NOT NULL DEFAULT 0,
    created_at TIMESTAMP           NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP           NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Optional: seed a test user (password: "test123" BCrypt-hashed)
-- INSERT INTO users (name, email, password, points)
-- VALUES ('Test User', 'test@ecoquest.com',
--   '$2a$10$7qb9HqzqDB4f3vT2oKrUiOQXrTK1P7G3X7qRq8Kz2Y3IgQn9p4v7G', 0);
