-- ===================================================
-- schema.sql  –  Run this once to set up MySQL tables
-- ===================================================

CREATE DATABASE IF NOT EXISTS guvi_auth
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE guvi_auth;

-- Users table (registration data)
CREATE TABLE IF NOT EXISTS users (
    id            INT UNSIGNED     NOT NULL AUTO_INCREMENT,
    username      VARCHAR(50)      NOT NULL,
    email         VARCHAR(255)     NOT NULL,
    password_hash VARCHAR(255)     NOT NULL,
    created_at    DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_email    (email),
    UNIQUE KEY uq_username (username)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;
