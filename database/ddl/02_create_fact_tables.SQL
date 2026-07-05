
CREATE TABLE dw.fact_claims
(
    claim_key            BIGSERIAL PRIMARY KEY,
    claim_id             VARCHAR(30) UNIQUE NOT NULL,
    patient_key          INT NOT NULL,
    provider_key         INT NOT NULL,
    hospital_key         INT NOT NULL,
    drug_key             INT,
    diagnosis_key        INT,
    date_key             INT NOT NULL,
    claim_amount         NUMERIC(12,2),
    approved_amount      NUMERIC(12,2),
    claim_status         VARCHAR(30),
    processing_time_sec  INT,
    created_date         TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_claim_patient
        FOREIGN KEY(patient_key)
        REFERENCES dw.dim_patient(patient_key),
    CONSTRAINT fk_claim_provider
        FOREIGN KEY(provider_key)
        REFERENCES dw.dim_provider(provider_key),
    CONSTRAINT fk_claim_hospital
        FOREIGN KEY(hospital_key)
        REFERENCES dw.dim_hospital(hospital_key),
    CONSTRAINT fk_claim_drug
        FOREIGN KEY(drug_key)
        REFERENCES dw.dim_drug(drug_key),
    CONSTRAINT fk_claim_diag
        FOREIGN KEY(diagnosis_key)
        REFERENCES dw.dim_diagnosis(diagnosis_key),
    CONSTRAINT fk_claim_date
        FOREIGN KEY(date_key)
        REFERENCES dw.dim_date(date_key)
);