-- Create a clean database space
CREATE DATABASE IF NOT EXISTS vivid_db;
USE vivid_db;

-- 1. CREATOR PROFILES TABLE
CREATE TABLE IF NOT EXISTS creator_profiles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  clerk_user_id VARCHAR(255) UNIQUE NOT NULL,
  username VARCHAR(100) UNIQUE NOT NULL,
  full_name VARCHAR(100),
  email VARCHAR(255),
  bio TEXT,
  role VARCHAR(100),
  location VARCHAR(255),
  map_url TEXT,
  profile_image TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 2. RECRUITER PROFILES TABLE
CREATE TABLE IF NOT EXISTS recruiter_profiles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  clerk_user_id VARCHAR(255) UNIQUE NOT NULL,
  username VARCHAR(100) UNIQUE NOT NULL,
  full_name VARCHAR(100),
  email VARCHAR(255),
  bio TEXT,
  role VARCHAR(100) DEFAULT 'recruiter',
  location VARCHAR(255),
  map_url TEXT,
  profile_image TEXT,
  
  -- Recruiter-Specific Fields
  company_name VARCHAR(255),
  company_email VARCHAR(255),
  company_website VARCHAR(255),
  hiring_member VARCHAR(255),
  recruiter_verified BOOLEAN DEFAULT FALSE,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 3. VIEWER PROFILES TABLE
CREATE TABLE IF NOT EXISTS viewer_profiles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  clerk_user_id VARCHAR(255) UNIQUE NOT NULL,
  username VARCHAR(100) UNIQUE NOT NULL,
  full_name VARCHAR(100),
  email VARCHAR(255),
  bio TEXT,
  role VARCHAR(100) DEFAULT 'viewer', 
  location VARCHAR(255),
  map_url TEXT,
  profile_image TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

--4. Reel Section
CREATE TABLE IF NOT EXISTS reels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    clerk_user_id VARCHAR(255) NOT NULL,
    video_url VARCHAR(555) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

USE vivid_db;

ALTER TABLE reels 
ADD COLUMN title VARCHAR(255) DEFAULT NULL,
ADD COLUMN likes_count INT DEFAULT 0,
ADD COLUMN views_count INT DEFAULT 0;

USE vivid_db;

--5. Counting Likes and Views

UPDATE reels SET likes_count = 0 WHERE likes_count IS NULL;
UPDATE reels SET views_count = 0 WHERE views_count IS NULL;

USE vivid_db;

--6. Uploading Business Opportunities
CREATE TABLE IF NOT EXISTS business_opportunities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    clerk_user_id VARCHAR(255) NOT NULL,
    title VARCHAR(255) NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    salary VARCHAR(100) NOT NULL,
    status VARCHAR(50) DEFAULT 'open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

USE vivid_db;

-- Drop the old table if you created it, so we can re-create it cleanly
DROP TABLE IF EXISTS job_applications;

CREATE TABLE job_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    opportunity_id INT NOT NULL,
    applicant_clerk_id VARCHAR(255) NOT NULL,
    cover_note TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (opportunity_id) REFERENCES business_opportunities(id) ON DELETE CASCADE
);
