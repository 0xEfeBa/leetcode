-- V2__Add_Evaluation_Details_To_Submissions.sql
-- Submissions tablosuna değerlendirme detaylarını ekler.

ALTER TABLE submissions
ADD COLUMN execution_time_ms BIGINT,
ADD COLUMN memory_used_mb BIGINT,
ADD COLUMN error_message TEXT;
