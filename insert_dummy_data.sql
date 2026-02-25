BEGIN
    FOR t IN (
        SELECT table_name FROM user_tables WHERE table_name IN (
            'NOTIFICATIONS','CHAT_HISTORY','SCHEME_DOCUMENTS','GOVERNMENT_SCHEMES','EMERGENCY_CENTERS',
            'SYMPTOMS_HISTORY','BOOKINGS','TOKENS','DOCTORS','DEPARTMENTS','HOSPITAL_SCHEME_SUPPORT',
            'HOSPITALS','DISEASE_DETAILS','DISEASES','LANGUAGE_PREFERENCES','USERS','USER_ACCOUNTS'
        )
    ) LOOP
        EXECUTE IMMEDIATE 'TRUNCATE TABLE ' || t.table_name;
    END LOOP;
END;
/

INSERT INTO user_accounts (account_id, full_name, email, phone, password_hash, created_at)
VALUES (user_accounts_seq.NEXTVAL, 'Demo User', 'demo@healthcare.com', '9999999999', 'pbkdf2:sha256:260000$demo$demo', SYSTIMESTAMP);

INSERT INTO users (user_id, session_id, account_id, created_at)
VALUES (users_seq.NEXTVAL, 'SID-DEMO-1', 1, SYSTIMESTAMP);

DECLARE
    v_id NUMBER;
BEGIN
    INSERT INTO diseases (disease_id, name, category, symptoms, confidence, created_at)
    VALUES (diseases_seq.NEXTVAL, 'Flu', 'Infectious', 'fever, cough, body pain, sore throat', 88, SYSTIMESTAMP)
    RETURNING disease_id INTO v_id;
    INSERT INTO disease_details (detail_id, disease_id, description, specialist, warning_signs, recovery_time, food_suggestions, exercises, lifestyle_tips)
    VALUES (disease_detail_seq.NEXTVAL, v_id, 'Common viral respiratory infection.', 'General Physician',
            'high fever >3 days, breathing issue', '5-10 days', 'fluids, soups, fruits', 'light breathing exercises', 'rest and hydration');

    INSERT INTO diseases (disease_id, name, category, symptoms, confidence, created_at)
    VALUES (diseases_seq.NEXTVAL, 'Angina', 'Cardiology', 'chest pain, sweating, shortness of breath', 98, SYSTIMESTAMP)
    RETURNING disease_id INTO v_id;
    INSERT INTO disease_details (detail_id, disease_id, description, specialist, warning_signs, recovery_time, food_suggestions, exercises, lifestyle_tips)
    VALUES (disease_detail_seq.NEXTVAL, v_id, 'Chest pain caused by reduced blood flow to heart.', 'Cardiologist',
            'severe chest pain, fainting', 'Requires doctor review', 'low-fat diet', 'doctor-guided cardiac rehab', 'avoid smoking, stress control');

    INSERT INTO diseases (disease_id, name, category, symptoms, confidence, created_at)
    VALUES (diseases_seq.NEXTVAL, 'Diabetes', 'Endocrinology', 'frequent urination, thirst, fatigue', 93, SYSTIMESTAMP)
    RETURNING disease_id INTO v_id;
    INSERT INTO disease_details (detail_id, disease_id, description, specialist, warning_signs, recovery_time, food_suggestions, exercises, lifestyle_tips)
    VALUES (disease_detail_seq.NEXTVAL, v_id, 'Metabolic disease with high blood sugar.', 'Endocrinologist',
            'blurred vision, sudden weight loss', 'Long-term management', 'low sugar, high fiber', 'daily walk 30 mins', 'monitor glucose regularly');

    INSERT INTO diseases (disease_id, name, category, symptoms, confidence, created_at)
    VALUES (diseases_seq.NEXTVAL, 'Migraine', 'Neurology', 'headache, nausea, light sensitivity', 86, SYSTIMESTAMP)
    RETURNING disease_id INTO v_id;
    INSERT INTO disease_details (detail_id, disease_id, description, specialist, warning_signs, recovery_time, food_suggestions, exercises, lifestyle_tips)
    VALUES (disease_detail_seq.NEXTVAL, v_id, 'Recurrent headaches often with nausea.', 'Neurologist',
            'severe prolonged headache, vision loss', '1-2 days per episode', 'hydration, magnesium-rich foods', 'neck stretches', 'sleep hygiene');

    INSERT INTO diseases (disease_id, name, category, symptoms, confidence, created_at)
    VALUES (diseases_seq.NEXTVAL, 'Gastritis', 'Gastroenterology', 'stomach pain, vomiting, bloating', 80, SYSTIMESTAMP)
    RETURNING disease_id INTO v_id;
    INSERT INTO disease_details (detail_id, disease_id, description, specialist, warning_signs, recovery_time, food_suggestions, exercises, lifestyle_tips)
    VALUES (disease_detail_seq.NEXTVAL, v_id, 'Inflammation of stomach lining.', 'Gastroenterologist',
            'blood in vomit, black stools', 'Few days to weeks', 'bland foods, avoid spicy meals', 'light walks', 'avoid alcohol and late meals');

    FOR i IN 1..105 LOOP
        INSERT INTO diseases (disease_id, name, category, symptoms, confidence, created_at)
        VALUES (
            diseases_seq.NEXTVAL,
            'Condition ' || i,
            CASE MOD(i, 6)
                WHEN 0 THEN 'General'
                WHEN 1 THEN 'Respiratory'
                WHEN 2 THEN 'Cardiology'
                WHEN 3 THEN 'Dermatology'
                WHEN 4 THEN 'Orthopedics'
                ELSE 'Neurology'
            END,
            'symptom ' || i || ', fatigue, pain, cough',
            60 + MOD(i, 35),
            SYSTIMESTAMP
        ) RETURNING disease_id INTO v_id;

        INSERT INTO disease_details (
            detail_id, disease_id, description, specialist, warning_signs,
            recovery_time, food_suggestions, exercises, lifestyle_tips
        ) VALUES (
            disease_detail_seq.NEXTVAL,
            v_id,
            'Clinical summary for Condition ' || i,
            CASE MOD(i, 5)
                WHEN 0 THEN 'General Physician'
                WHEN 1 THEN 'Cardiologist'
                WHEN 2 THEN 'Dermatologist'
                WHEN 3 THEN 'Orthopedic'
                ELSE 'Neurologist'
            END,
            'persistent pain, high fever, dizziness',
            'Varies by severity',
            'balanced diet, hydration',
            'walking and breathing exercises',
            'regular checkups and sleep'
        );
    END LOOP;
END;
/

BEGIN
    FOR i IN 1..50 LOOP
        INSERT INTO hospitals (hospital_id, name, city, address, phone, is_24x7, has_ambulance, op_timings)
        VALUES (
            hospitals_seq.NEXTVAL,
            'CityCare Hospital ' || i,
            CASE MOD(i, 5)
                WHEN 0 THEN 'Hyderabad'
                WHEN 1 THEN 'Vijayawada'
                WHEN 2 THEN 'Visakhapatnam'
                WHEN 3 THEN 'Warangal'
                ELSE 'Guntur'
            END,
            'Road ' || i || ', Medical Zone',
            '90000' || LPAD(i, 5, '0'),
            CASE WHEN MOD(i, 3)=0 THEN 1 ELSE 0 END,
            1,
            CASE WHEN MOD(i, 3)=0 THEN '24x7' ELSE '8:00 AM - 8:00 PM' END
        );

        INSERT INTO departments (department_id, hospital_id, name) VALUES (departments_seq.NEXTVAL, i, 'General Medicine');
        INSERT INTO departments (department_id, hospital_id, name) VALUES (departments_seq.NEXTVAL, i, 'Cardiology');
        INSERT INTO departments (department_id, hospital_id, name) VALUES (departments_seq.NEXTVAL, i, 'Orthopedics');
        INSERT INTO departments (department_id, hospital_id, name) VALUES (departments_seq.NEXTVAL, i, 'Pediatrics');

        INSERT INTO hospital_scheme_support (support_id, hospital_id, scheme_category)
        VALUES (hospital_scheme_support_seq.NEXTVAL, i, 'insurance');
        INSERT INTO hospital_scheme_support (support_id, hospital_id, scheme_category)
        VALUES (hospital_scheme_support_seq.NEXTVAL, i, 'maternal');
        INSERT INTO hospital_scheme_support (support_id, hospital_id, scheme_category)
        VALUES (hospital_scheme_support_seq.NEXTVAL, i, 'senior citizen');
    END LOOP;
END;
/

DECLARE
    v_h NUMBER;
    v_d NUMBER;
BEGIN
    FOR i IN 1..200 LOOP
        v_h := MOD(i-1, 50) + 1;

        SELECT department_id INTO v_d
        FROM (
            SELECT department_id
            FROM departments
            WHERE hospital_id = v_h
            ORDER BY department_id
        )
        WHERE ROWNUM = MOD(i-1, 4) + 1;

        INSERT INTO doctors (
            doctor_id, hospital_id, department_id, name, specialist,
            experience_years, available_from, available_to
        ) VALUES (
            doctors_seq.NEXTVAL,
            v_h,
            v_d,
            'Dr. Naveen ' || i,
            CASE MOD(i, 5)
                WHEN 0 THEN 'Cardiology'
                WHEN 1 THEN 'General Medicine'
                WHEN 2 THEN 'Orthopedics'
                WHEN 3 THEN 'Pediatrics'
                ELSE 'Neurology'
            END,
            MOD(i, 25) + 1,
            '09:00 AM',
            '05:00 PM'
        );
    END LOOP;
END;
/

BEGIN
    FOR i IN 1..20 LOOP
        INSERT INTO government_schemes (scheme_id, name, category, description, eligibility, income_limit, apply_process)
        VALUES (
            schemes_seq.NEXTVAL,
            CASE i
                WHEN 1 THEN 'Ayushman Bharat - PMJAY'
                WHEN 2 THEN 'State Health Card Scheme'
                WHEN 3 THEN 'Maternal Welfare Scheme (Janani Suraksha)'
                ELSE 'Govt Health Scheme ' || i
            END,
            CASE MOD(i, 6)
                WHEN 0 THEN 'insurance'
                WHEN 1 THEN 'maternal'
                WHEN 2 THEN 'child care'
                WHEN 3 THEN 'senior citizen'
                WHEN 4 THEN 'surgery support'
                ELSE 'emergency support'
            END,
            'Healthcare support program benefits for eligible families #' || i,
            'Income and category based eligibility. Below poverty or vulnerable groups prioritized.',
            'Up to INR ' || (100000 + i*25000),
            'Apply through nearest health facilitation center or online portal.'
        );

        INSERT INTO scheme_documents (doc_id, scheme_id, document_name)
        VALUES (scheme_docs_seq.NEXTVAL, i, 'Aadhaar Card');
        INSERT INTO scheme_documents (doc_id, scheme_id, document_name)
        VALUES (scheme_docs_seq.NEXTVAL, i, 'Income Certificate');
        INSERT INTO scheme_documents (doc_id, scheme_id, document_name)
        VALUES (scheme_docs_seq.NEXTVAL, i, 'Residence Proof');
    END LOOP;
END;
/

BEGIN
    FOR i IN 1..10 LOOP
        INSERT INTO emergency_centers (center_id, name, city, address, phone, has_ambulance)
        VALUES (
            emergency_centers_seq.NEXTVAL,
            'Emergency Response Center ' || i,
            CASE MOD(i, 5)
                WHEN 0 THEN 'Hyderabad'
                WHEN 1 THEN 'Vijayawada'
                WHEN 2 THEN 'Visakhapatnam'
                WHEN 3 THEN 'Warangal'
                ELSE 'Guntur'
            END,
            'Emergency Block ' || i || ', Health City',
            '10' || LPAD(i, 2, '0'),
            1
        );
    END LOOP;
END;
/

BEGIN
    FOR r IN (
        SELECT department_id, hospital_id FROM departments WHERE MOD(department_id, 3) = 1
    ) LOOP
        INSERT INTO tokens (token_id, hospital_id, department_id, running_token, is_active, updated_at)
        VALUES (tokens_seq.NEXTVAL, r.hospital_id, r.department_id, 1 + MOD(r.department_id, 10), 1, SYSTIMESTAMP);
    END LOOP;
END;
/

INSERT INTO chat_history (chat_id, user_id, user_message, bot_reply, created_at)
VALUES (chat_hist_seq.NEXTVAL, 1, 'I have fever and cough', 'Stay hydrated and consult a physician if fever persists.', SYSTIMESTAMP - INTERVAL '1' DAY);

INSERT INTO chat_history (chat_id, user_id, user_message, bot_reply, created_at)
VALUES (chat_hist_seq.NEXTVAL, 1, 'What food for diabetes?', 'Use low glycemic foods, avoid sweet beverages, and walk daily.', SYSTIMESTAMP - INTERVAL '12' HOUR);

INSERT INTO notifications (notif_id, user_id, notif_type, title, message, is_read, created_at)
VALUES (notifications_seq.NEXTVAL, 1, 'booking', 'Welcome', 'Demo data loaded successfully.', 0, SYSTIMESTAMP);

COMMIT;
