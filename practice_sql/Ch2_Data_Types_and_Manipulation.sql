-- create a table to store job application details

CREATE TABLE job_applied (
    job_id INT,
    application_sent_date DATE,
    custom_resume BOOLEAN,
    resume_file_name VARCHAR(255),
    cover_letter_sent BOOLEAN,
    cover_letter_file_name VARCHAR(255),
    status VARCHAR(50)
);

-- Insert sample data into the job_applied table

INSERT INTO job_applied (
    job_id,
    application_sent_date,
    custom_resume, resume_file_name,
    cover_letter_sent,
    cover_letter_file_name,
    status)
VALUES (
    1,
    '2024-02-01',
    true,
    'resume_01.pdf',
    true,
    'cover_letter_01.pdf',
    'Submitted'),
    (2,
    '2024-02-02',
    false,
    'resume_02.pdf',
    false,
    NULL,
    'interview scheduled'),
    (3,
    '2024-02-03',
    true,
    'resume_03.pdf',
    true,
    'cover_letter_03.pdf',
    'ghosted'),
    (4,
    '2024-02-04',
    true,
    'resume_04.pdf',
    false,
    NULL,
    'submitted'),
    (5,
    '2024-02-05',
    false,
    'resume_05.pdf',
    true,
    'cover_letter_05.pdf',
    'rejected'
);

-- Add a new column to the job_applied table to store contact information; input contact info

ALTER TABLE job_applied
ADD contact VARCHAR(50);

UPDATE job_applied
SET contact = 'Elrich Bachman'
WHERE job_id = 1;

UPDATE job_applied
SET contact = 'Dinesh Chugtai'
WHERE job_id = 2;

UPDATE job_applied
SET contact = 'Bertie Gilfoyle'
WHERE job_id = 3;

UPDATE job_applied
SET contact = 'Jian Yang'
WHERE job_id = 4;

UPDATE job_applied
SET contact = 'Big Head'
WHERE job_id = 5;

-- rename the contact column to contact_name

ALTER TABLE job_applied
RENAME COLUMN contact TO contact_name;

-- change contact_name column data type to text

ALTER TABLE job_applied
ALTER COLUMN contact_name TYPE TEXT;



SELECT * FROM job_applied;