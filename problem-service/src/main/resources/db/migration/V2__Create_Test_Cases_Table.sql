-- test_cases tablosunu oluşturur
CREATE TABLE test_cases (
    id BIGSERIAL PRIMARY KEY,
    input TEXT,
    expected_output TEXT,
    problem_id BIGINT NOT NULL
);

-- problem_id sütununu problems tablosunun id sütununa bağlayan foreign key kısıtlaması
ALTER TABLE test_cases
ADD CONSTRAINT fk_test_cases_problem_id
FOREIGN KEY (problem_id)
REFERENCES problems(id)
ON DELETE CASCADE;

-- problem_id'ye göre test senaryolarını hızlıca bulmak için bir dizin (index) oluşturalım
CREATE INDEX idx_test_cases_problem_id ON test_cases(problem_id);