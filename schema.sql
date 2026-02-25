CREATE TABLE user_accounts (
    account_id NUMBER PRIMARY KEY,
    full_name VARCHAR2(120) NOT NULL,
    email VARCHAR2(150) UNIQUE NOT NULL,
    phone VARCHAR2(20),
    password_hash VARCHAR2(250) NOT NULL,
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE users (
    user_id NUMBER PRIMARY KEY,
    session_id VARCHAR2(120) UNIQUE NOT NULL,
    account_id NUMBER,
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT fk_users_account FOREIGN KEY (account_id) REFERENCES user_accounts(account_id)
);

CREATE TABLE language_preferences (
    pref_id NUMBER PRIMARY KEY,
    user_id NUMBER NOT NULL,
    language_code VARCHAR2(5) DEFAULT 'en' NOT NULL,
    updated_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT fk_lang_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE diseases (
    disease_id NUMBER PRIMARY KEY,
    name VARCHAR2(150) UNIQUE NOT NULL,
    category VARCHAR2(80),
    symptoms VARCHAR2(1000),
    confidence NUMBER(3),
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP
);

CREATE TABLE disease_details (
    detail_id NUMBER PRIMARY KEY,
    disease_id NUMBER NOT NULL,
    description VARCHAR2(2000),
    specialist VARCHAR2(120),
    warning_signs VARCHAR2(1000),
    recovery_time VARCHAR2(200),
    food_suggestions VARCHAR2(1000),
    exercises VARCHAR2(1000),
    lifestyle_tips VARCHAR2(1000),
    CONSTRAINT fk_detail_disease FOREIGN KEY (disease_id) REFERENCES diseases(disease_id) ON DELETE CASCADE
);

CREATE TABLE hospitals (
    hospital_id NUMBER PRIMARY KEY,
    name VARCHAR2(180) NOT NULL,
    city VARCHAR2(80),
    address VARCHAR2(300),
    phone VARCHAR2(20),
    is_24x7 NUMBER(1) DEFAULT 0,
    has_ambulance NUMBER(1) DEFAULT 0,
    op_timings VARCHAR2(120)
);

CREATE TABLE departments (
    department_id NUMBER PRIMARY KEY,
    hospital_id NUMBER NOT NULL,
    name VARCHAR2(120) NOT NULL,
    CONSTRAINT fk_dept_hospital FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id) ON DELETE CASCADE
);

CREATE TABLE doctors (
    doctor_id NUMBER PRIMARY KEY,
    hospital_id NUMBER NOT NULL,
    department_id NUMBER NOT NULL,
    name VARCHAR2(140) NOT NULL,
    specialist VARCHAR2(120) NOT NULL,
    experience_years NUMBER(3) DEFAULT 1,
    available_from VARCHAR2(20),
    available_to VARCHAR2(20),
    CONSTRAINT fk_doc_hospital FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id) ON DELETE CASCADE,
    CONSTRAINT fk_doc_dept FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE
);

CREATE TABLE tokens (
    token_id NUMBER PRIMARY KEY,
    hospital_id NUMBER NOT NULL,
    department_id NUMBER NOT NULL,
    running_token NUMBER DEFAULT 1,
    is_active NUMBER(1) DEFAULT 1,
    updated_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT fk_tokens_hospital FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id) ON DELETE CASCADE,
    CONSTRAINT fk_tokens_dept FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE,
    CONSTRAINT uk_tokens_unique UNIQUE (hospital_id, department_id, is_active)
);

CREATE TABLE bookings (
    booking_id NUMBER PRIMARY KEY,
    user_id NUMBER NOT NULL,
    hospital_id NUMBER NOT NULL,
    department_id NUMBER NOT NULL,
    doctor_id NUMBER NOT NULL,
    token_id NUMBER NOT NULL,
    token_number NUMBER NOT NULL,
    status VARCHAR2(30) DEFAULT 'Booked',
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    updated_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT fk_booking_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_booking_hospital FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id),
    CONSTRAINT fk_booking_dept FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_booking_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    CONSTRAINT fk_booking_token FOREIGN KEY (token_id) REFERENCES tokens(token_id)
);

CREATE TABLE symptoms_history (
    hist_id NUMBER PRIMARY KEY,
    user_id NUMBER NOT NULL,
    symptoms_text VARCHAR2(2000),
    predicted_disease VARCHAR2(150),
    is_emergency NUMBER(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT fk_symp_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE government_schemes (
    scheme_id NUMBER PRIMARY KEY,
    name VARCHAR2(180) NOT NULL,
    category VARCHAR2(80),
    description VARCHAR2(2000),
    eligibility VARCHAR2(1000),
    income_limit VARCHAR2(200),
    apply_process VARCHAR2(1000)
);

CREATE TABLE scheme_documents (
    doc_id NUMBER PRIMARY KEY,
    scheme_id NUMBER NOT NULL,
    document_name VARCHAR2(180) NOT NULL,
    CONSTRAINT fk_scheme_doc FOREIGN KEY (scheme_id) REFERENCES government_schemes(scheme_id) ON DELETE CASCADE
);

CREATE TABLE hospital_scheme_support (
    support_id NUMBER PRIMARY KEY,
    hospital_id NUMBER NOT NULL,
    scheme_category VARCHAR2(80) NOT NULL,
    CONSTRAINT fk_hss_hospital FOREIGN KEY (hospital_id) REFERENCES hospitals(hospital_id) ON DELETE CASCADE
);

CREATE TABLE emergency_centers (
    center_id NUMBER PRIMARY KEY,
    name VARCHAR2(180) NOT NULL,
    city VARCHAR2(80),
    address VARCHAR2(300),
    phone VARCHAR2(20),
    has_ambulance NUMBER(1) DEFAULT 1
);

CREATE TABLE chat_history (
    chat_id NUMBER PRIMARY KEY,
    user_id NUMBER NOT NULL,
    user_message VARCHAR2(2000) NOT NULL,
    bot_reply VARCHAR2(3000) NOT NULL,
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT fk_chat_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE notifications (
    notif_id NUMBER PRIMARY KEY,
    user_id NUMBER NOT NULL,
    notif_type VARCHAR2(50),
    title VARCHAR2(200),
    message VARCHAR2(1000),
    is_read NUMBER(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT SYSTIMESTAMP,
    CONSTRAINT fk_notif_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE SEQUENCE user_accounts_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE users_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE lang_pref_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE diseases_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE disease_detail_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE hospitals_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE departments_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE doctors_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE tokens_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE bookings_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE symptoms_hist_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE schemes_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE scheme_docs_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE hospital_scheme_support_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE emergency_centers_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE chat_hist_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE notifications_seq START WITH 1 INCREMENT BY 1;

CREATE INDEX idx_users_session_id ON users(session_id);
CREATE INDEX idx_users_account_id ON users(account_id);
CREATE INDEX idx_symptoms_user ON symptoms_history(user_id);
CREATE INDEX idx_bookings_user ON bookings(user_id);
CREATE INDEX idx_bookings_queue ON bookings(hospital_id, department_id, token_number);
CREATE INDEX idx_tokens_queue ON tokens(hospital_id, department_id, is_active);
CREATE INDEX idx_notifications_user ON notifications(user_id, is_read);
CREATE INDEX idx_doctors_dept ON doctors(department_id);
CREATE INDEX idx_hospital_scheme ON hospital_scheme_support(hospital_id, scheme_category);
