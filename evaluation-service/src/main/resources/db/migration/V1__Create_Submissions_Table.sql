-- Kod gönderimlerini saklayacak olan submissions tablosunu oluşturur
CREATE TABLE submissions (
    id BIGSERIAL PRIMARY KEY,
    problem_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    code TEXT NOT NULL,
    language VARCHAR(100) NOT NULL,
    status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW()
);

-- Belirli bir probleme ait gönderimleri hızlıca bulmak için index
CREATE INDEX idx_submissions_problem_id ON submissions(problem_id);

-- Belirli bir kullanıcıya ait gönderimleri hızlıca bulmak için index
CREATE INDEX idx_submissions_user_id ON submissions(user_id);

-- Gönderim durumuna göre arama yapmayı hızlandırmak için index
CREATE INDEX idx_submissions_status ON submissions(status);
