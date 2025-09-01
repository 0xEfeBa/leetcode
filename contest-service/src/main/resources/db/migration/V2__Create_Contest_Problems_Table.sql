CREATE TABLE contest_problems (
    contest_id BIGINT NOT NULL,
    problem_id BIGINT NOT NULL,
    points INT NOT NULL,
    PRIMARY KEY (contest_id, problem_id),
    FOREIGN KEY (contest_id) REFERENCES contests(id)
    -- FOREIGN KEY (problem_id) REFERENCES problems(id) -- This would be a cross-database FK, handled by application logic
);