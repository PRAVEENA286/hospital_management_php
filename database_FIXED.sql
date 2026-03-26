-- ============================================================
-- MEDICARE PRO - FIXED DATABASE SQL
-- Compatible with XAMPP / MariaDB / MySQL 5.7+
-- ============================================================

-- Step 1: Create and use the database
CREATE DATABASE IF NOT EXISTS `hospital_db`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `hospital_db`;

-- ============================================================
-- TABLE: appointments
-- ============================================================
CREATE TABLE IF NOT EXISTS `appointments` (
  `id`               INT(11)      NOT NULL AUTO_INCREMENT,
  `patient_name`     VARCHAR(100) NOT NULL,
  `patient_email`    VARCHAR(150) NOT NULL,
  `patient_phone`    VARCHAR(20)  NOT NULL,
  `patient_age`      INT(3)       DEFAULT NULL,
  `gender`           VARCHAR(20)  DEFAULT NULL,
  `doctor_id`        INT(11)      NOT NULL,
  `doctor_name`      VARCHAR(100) NOT NULL,
  `appointment_date` DATE         NOT NULL,
  `appointment_time` VARCHAR(20)  NOT NULL,
  `visit_type`       VARCHAR(50)  DEFAULT 'consultation',
  `message`          TEXT         DEFAULT NULL,
  `ref_number`       VARCHAR(20)  NOT NULL,
  `status`           VARCHAR(20)  DEFAULT 'pending',
  `created_at`       DATETIME     DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- TABLE: doctors
-- ============================================================
CREATE TABLE IF NOT EXISTS `doctors` (
  `id`         INT(11)      NOT NULL AUTO_INCREMENT,
  `name`       VARCHAR(100) NOT NULL,
  `specialty`  VARCHAR(100) NOT NULL,
  `title`      VARCHAR(150) DEFAULT NULL,
  `experience` INT(3)       DEFAULT NULL,
  `rating`     DECIMAL(3,1) DEFAULT 4.5,
  `bio`        TEXT         DEFAULT NULL,
  `available`  TINYINT(1)   DEFAULT 1,
  `created_at` DATETIME     DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- TABLE: contact_messages
-- ============================================================
CREATE TABLE IF NOT EXISTS `contact_messages` (
  `id`         INT(11)      NOT NULL AUTO_INCREMENT,
  `name`       VARCHAR(100) NOT NULL,
  `email`      VARCHAR(150) NOT NULL,
  `phone`      VARCHAR(20)  DEFAULT NULL,
  `subject`    VARCHAR(200) DEFAULT NULL,
  `message`    TEXT         NOT NULL,
  `is_read`    TINYINT(1)   DEFAULT 0,
  `created_at` DATETIME     DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- SEED DATA: Doctors
-- ============================================================
INSERT INTO `doctors` (`name`, `specialty`, `title`, `experience`, `rating`, `bio`) VALUES
('Dr. James Harrison', 'Cardiology',      'MBBS, MD - Cardiology, FRCS',  15, 4.9, 'Expert cardiologist specializing in coronary artery disease.'),
('Dr. Priya Sharma',   'Neurology',       'MBBS, DM - Neurology, FAAN',   12, 4.8, 'Specialist in stroke, epilepsy, and movement disorders.'),
('Dr. Robert Chen',    'Orthopedics',     'MBBS, MS - Orthopedics, FACS', 18, 4.9, 'Joint replacement and sports medicine expert.'),
('Dr. Emily Watson',   'Pediatrics',      'MBBS, DCH - Pediatrics, FAAP', 10, 5.0, 'Dedicated pediatrician for children from newborns to teens.'),
('Dr. Michael Torres', 'Oncology',        'MBBS, DM - Medical Oncology',  14, 4.7, 'Oncologist specializing in breast, lung, and GI cancers.'),
('Dr. Amira Patel',    'General Surgery', 'MBBS, MS - General Surgery',   11, 4.8, 'Laparoscopic surgery expert with minimally invasive techniques.'),
('Dr. David Kim',      'Psychiatry',      'MBBS, MD - Psychiatry, FAPA',   9, 4.9, 'Mental health specialist for anxiety, depression, and PTSD.'),
('Dr. Sofia Russo',    'Dermatology',     'MBBS, MD - Dermatology',         8, 4.8, 'Dermatologist for skin conditions and cosmetic dermatology.');

-- ============================================================
-- SEED DATA: Sample appointments (fixed dates, no functions)
-- ============================================================
INSERT INTO `appointments` (`patient_name`, `patient_email`, `patient_phone`, `patient_age`, `gender`, `doctor_id`, `doctor_name`, `appointment_date`, `appointment_time`, `visit_type`, `message`, `ref_number`, `status`) VALUES
('Alice Johnson',  'alice@example.com',  '+1-555-0101', 34, 'Female', 1, 'Dr. James Harrison', '2026-04-01', '10:00 AM', 'consultation', 'Chest pain and shortness of breath.',  'APPT20260001', 'pending'),
('Bob Martinez',   'bob@example.com',    '+1-555-0102', 45, 'Male',   2, 'Dr. Priya Sharma',   '2026-04-02', '11:00 AM', 'followup',     'Follow-up for migraine treatment.',    'APPT20260002', 'confirmed'),
('Carol White',    'carol@example.com',  '+1-555-0103', 28, 'Female', 3, 'Dr. Robert Chen',    '2026-04-03', '09:00 AM', 'consultation', 'Knee pain after sports injury.',       'APPT20260003', 'pending'),
('David Brown',    'david@example.com',  '+1-555-0104',  8, 'Male',   4, 'Dr. Emily Watson',   '2026-04-04', '02:00 PM', 'checkup',      'Annual child health check-up.',        'APPT20260004', 'confirmed'),
('Emma Davis',     'emma@example.com',   '+1-555-0105', 52, 'Female', 5, 'Dr. Michael Torres', '2026-04-05', '03:00 PM', 'consultation', 'Concerned about a lump in breast.',    'APPT20260005', 'pending'),
('Frank Wilson',   'frank@example.com',  '+1-555-0106', 39, 'Male',   6, 'Dr. Amira Patel',    '2026-04-07', '04:00 PM', 'consultation', 'Abdominal pain, possible hernia.',     'APPT20260006', 'confirmed'),
('Grace Taylor',   'grace@example.com',  '+1-555-0107', 27, 'Female', 7, 'Dr. David Kim',      '2026-04-08', '05:00 PM', 'followup',     'Anxiety and stress management.',       'APPT20260007', 'cancelled'),
('Henry Anderson', 'henry@example.com',  '+1-555-0108', 61, 'Male',   8, 'Dr. Sofia Russo',    '2026-04-09', '10:00 AM', 'consultation', 'Skin rash and itching for 2 weeks.',   'APPT20260008', 'pending');

-- Done!
SELECT 'hospital_db setup complete! All tables and sample data inserted.' AS Result;
