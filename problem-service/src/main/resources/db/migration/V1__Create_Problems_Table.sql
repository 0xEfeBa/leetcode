-- problems tablosunu oluşturur
CREATE TABLE problems (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    difficulty VARCHAR(50) NOT NULL,
    default_code TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

-- problems tablosu için bir dizin (index) oluşturarak başlığa göre aramaları hızlandırabiliriz
CREATE INDEX idx_problems_title ON problems(title);