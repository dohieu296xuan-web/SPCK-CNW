CREATE TABLE IF NOT EXISTS exam_session_registrations (
    session_id INT NOT NULL,
    student_id INT NOT NULL,
    registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (session_id, student_id),
    KEY idx_session_registrations_student (student_id),
    CONSTRAINT fk_session_registrations_session
        FOREIGN KEY (session_id) REFERENCES exam_sessions (id) ON DELETE RESTRICT,
    CONSTRAINT fk_session_registrations_student
        FOREIGN KEY (student_id) REFERENCES users (id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
