-- Flyway Migration Script
-- Version: V1
-- Description: Creates the initial database schema including problems, test_cases, and code_templates tables.
--              This foundational schema supports a multi-language, structured problem format.

-- =================================================================================================
-- 1. PROBLEMS TABLE
-- Stores the core information about each coding problem.
-- The problem's content (description, examples, hints) is stored in a structured JSONB format
-- for flexibility and easier rendering on the frontend.
-- =================================================================================================
CREATE TABLE problems (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content JSONB, -- Problem description, examples, constraints, and hints are stored here
    difficulty VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

-- Creates an index on the title for faster searching by problem title.
CREATE INDEX idx_problems_title ON problems(title);


-- =================================================================================================
-- 2. TEST CASES TABLE
-- Stores the input and expected output for each test case associated with a problem.
-- This table is crucial for the Judge Worker to evaluate user submissions.
-- =================================================================================================
CREATE TABLE test_cases (
    id BIGSERIAL PRIMARY KEY,
    problem_id BIGINT NOT NULL,
    input TEXT,
    expected_output TEXT
);

-- Establishes a foreign key relationship to the problems table.
-- ON DELETE CASCADE ensures that if a problem is deleted, all its associated test cases are also deleted,
-- maintaining data integrity.
ALTER TABLE test_cases
ADD CONSTRAINT fk_test_cases_problem_id
FOREIGN KEY (problem_id)
REFERENCES problems(id)
ON DELETE CASCADE;

-- Creates an index on problem_id for quickly retrieving all test cases for a specific problem.
CREATE INDEX idx_test_cases_problem_id ON test_cases(problem_id);


-- =================================================================================================
-- 3. CODE TEMPLATES TABLE
-- Stores language-specific code templates for each problem.
-- This normalized structure allows for easily adding new languages without altering the problems table schema.
-- =================================================================================================
CREATE TABLE code_templates (
    id BIGSERIAL PRIMARY KEY,
    problem_id BIGINT NOT NULL,
    language VARCHAR(50) NOT NULL, -- e.g., 'java', 'python', 'csharp', 'javascript'
    user_code_template TEXT,      -- The boilerplate code provided to the user.
    driver_code_template TEXT,    -- The code used to run tests against the user's solution.
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

-- Establishes a foreign key relationship to the problems table.
-- ON DELETE CASCADE ensures that deleting a problem also removes all its code templates.
ALTER TABLE code_templates
ADD CONSTRAINT fk_code_templates_problem_id
FOREIGN KEY (problem_id)
REFERENCES problems(id)
ON DELETE CASCADE;

-- Creates a UNIQUE composite index on (problem_id, language).
-- This enforces a critical business rule: a single problem can only have ONE template per language.
-- It also speeds up queries that search for a specific problem-language combination.
CREATE UNIQUE INDEX idx_unique_problem_language ON code_templates(problem_id, language);

-- Creates a standard index on problem_id.
-- While the composite index above can also serve queries on problem_id alone,
-- a dedicated, smaller index can be marginally more performant for such queries.
CREATE INDEX idx_code_templates_problem_id ON code_templates(problem_id);