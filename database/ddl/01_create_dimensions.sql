CREATE TABLE dw.dim_hospital
(
    hospital_key       SERIAL PRIMARY KEY,
    hospital_code      VARCHAR(20) UNIQUE NOT NULL,
    hospital_name      VARCHAR(200) NOT NULL,
    hospital_type      VARCHAR(100),
    city               VARCHAR(100),
    state              VARCHAR(100),
    country            VARCHAR(100),
    created_date       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE dw.dim_provider
(
    provider_key       SERIAL PRIMARY KEY,
    provider_code      VARCHAR(20) UNIQUE NOT NULL,
    provider_name      VARCHAR(200),
    speciality         VARCHAR(100),
    hospital_key       INT NOT NULL,
    city               VARCHAR(100),
    created_date       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_provider_hospital
    FOREIGN KEY (hospital_key)
    REFERENCES dw.dim_hospital(hospital_key)
);


CREATE TABLE dw.dim_patient
(
    patient_key        SERIAL PRIMARY KEY,
    patient_id         VARCHAR(30) UNIQUE NOT NULL,
    first_name         VARCHAR(100),
    last_name          VARCHAR(100),
    gender             CHAR(1),
    date_of_birth      DATE,
    city               VARCHAR(100),
    state              VARCHAR(100),
    country            VARCHAR(100),
    created_date       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE dw.dim_drug
(
    drug_key            SERIAL PRIMARY KEY,
    drug_code           VARCHAR(20) UNIQUE,
    drug_name           VARCHAR(200),
    manufacturer        VARCHAR(200),
    therapeutic_class   VARCHAR(200),
    dosage              VARCHAR(50),
    created_date        TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE dw.dim_diagnosis
(
    diagnosis_key       SERIAL PRIMARY KEY,
    icd10_code          VARCHAR(20),
    diagnosis_name      VARCHAR(200),
    disease_category    VARCHAR(100),
    created_date        TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE dw.dim_date
(
    date_key        INT PRIMARY KEY,
    full_date       DATE,
    day             INT,
    month           INT,
    month_name      VARCHAR(20),
    quarter         INT,
    year            INT,
    weekday         VARCHAR(20),
    is_weekend      BOOLEAN
);
