-- Blinkin' Park — PostgreSQL Relational Schema (DDL)
-- Extracted from the Database Engineering Specification (University of Turin, 2025-2026)

CREATE TABLE ZONA (
    cod_zona CHAR(3) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    area_citta VARCHAR(50) NOT NULL,
    costo_orario DECIMAL(4,2) CHECK (costo_orario > 0)
);

CREATE TABLE DIPENDENTE (
    id_dip SERIAL PRIMARY KEY,
    matricola VARCHAR(20) UNIQUE NOT NULL,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    ruolo VARCHAR(15) CHECK (ruolo IN ('operatore', 'controllore', 'admin')),
    email VARCHAR(100)
);

CREATE TABLE PARCHEGGIO (
    id_parco SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    indirizzo VARCHAR(200),
    tipo VARCHAR(10) CHECK (tipo IN ('garage', 'aperto')),
    capienza_totale INT NOT NULL,
    ammesso_moto BOOLEAN DEFAULT TRUE,
    ammesso_auto BOOLEAN DEFAULT TRUE,
    ammesso_camion BOOLEAN DEFAULT FALSE,
    disp_moto INT NOT NULL DEFAULT 0,
    disp_auto INT NOT NULL DEFAULT 0,
    disp_camion INT NOT NULL DEFAULT 0,
    orario_apertura TIME,
    cod_zona CHAR(3),
    id_responsabile INT,
    FOREIGN KEY (cod_zona) REFERENCES ZONA(cod_zona),
    FOREIGN KEY (id_responsabile) REFERENCES DIPENDENTE(id_dip),
    CHECK (disp_moto >= 0 AND disp_auto >= 0 AND disp_camion >= 0),
    CHECK (
        (tipo = 'garage' AND id_responsabile IS NOT NULL)
        OR (tipo = 'aperto' AND id_responsabile IS NULL)
    )
);

CREATE TABLE UTENTE (
    cod_fiscale CHAR(16) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20)
);

CREATE TABLE VEICOLO (
    targa VARCHAR(10) PRIMARY KEY,
    tipo VARCHAR(10) CHECK (tipo IN ('moto', 'auto', 'camion')),
    id_proprietario CHAR(16) NOT NULL,
    FOREIGN KEY (id_proprietario) REFERENCES UTENTE(cod_fiscale)
);

CREATE TABLE ABBONAMENTO (
    id_abb SERIAL PRIMARY KEY,
    id_utente CHAR(16) NOT NULL,
    data_inizio DATE NOT NULL,
    data_scadenza DATE NOT NULL,
    tariffa_fissa DECIMAL(6,2),
    stato VARCHAR(10) DEFAULT 'attivo',
    FOREIGN KEY (id_utente) REFERENCES UTENTE(cod_fiscale)
);

CREATE TABLE SOSTA (
    id_sosta SERIAL PRIMARY KEY,
    targa_veicolo VARCHAR(10) NOT NULL,
    id_parco INT NOT NULL,
    ora_inizio TIMESTAMP NOT NULL,
    ora_fine TIMESTAMP,
    tipo_pagamento VARCHAR(15) CHECK (tipo_pagamento IN ('biglietto', 'abbonamento')),
    importo DECIMAL(5,2),
    FOREIGN KEY (targa_veicolo) REFERENCES VEICOLO(targa),
    FOREIGN KEY (id_parco) REFERENCES PARCHEGGIO(id_parco)
);

CREATE TABLE TURNO (
    id_turno INT PRIMARY KEY,
    id_controllore INT NOT NULL,
    id_parco INT NOT NULL,
    data_ora_inizio TIMESTAMP NOT NULL,
    data_ora_fine TIMESTAMP NOT NULL,
    FOREIGN KEY (id_controllore) REFERENCES DIPENDENTE(id_dip),
    FOREIGN KEY (id_parco) REFERENCES PARCHEGGIO(id_parco),
    CHECK (data_ora_fine > data_ora_inizio)
);

CREATE TABLE SANZIONE (
    id_sanzione SERIAL PRIMARY KEY,
    id_controllore INT NOT NULL,
    id_sosta_riferita INT NOT NULL,
    data_emissione TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    motivo VARCHAR(200),
    importo DECIMAL(5,2),
    FOREIGN KEY (id_controllore) REFERENCES DIPENDENTE(id_dip),
    FOREIGN KEY (id_sosta_riferita) REFERENCES SOSTA(id_sosta)
);

CREATE TABLE VALUTAZIONE (
    id_val SERIAL PRIMARY KEY,
    id_utente CHAR(16) NOT NULL,
    id_parco INT NOT NULL,
    data DATE DEFAULT CURRENT_DATE,
    voto_pulizia INT CHECK (voto_pulizia BETWEEN 1 AND 5),
    voto_sicurezza INT CHECK (voto_sicurezza BETWEEN 1 AND 5),
    commento TEXT,
    FOREIGN KEY (id_utente) REFERENCES UTENTE(cod_fiscale),
    FOREIGN KEY (id_parco) REFERENCES PARCHEGGIO(id_parco)
);

CREATE TABLE SCONTO (
    id_sconto SERIAL PRIMARY KEY,
    tipo VARCHAR(20) CHECK (tipo IN ('generico', 'zona')),
    percentuale DECIMAL(5,2) CHECK (percentuale BETWEEN 0 AND 100),
    data_inizio DATE,
    data_fine DATE,
    cod_zona CHAR(3),
    FOREIGN KEY (cod_zona) REFERENCES ZONA(cod_zona),
    CHECK (
        (tipo = 'zona' AND cod_zona IS NOT NULL)
        OR (tipo = 'generico' AND cod_zona IS NULL)
    )
);

CREATE TABLE SCONTO_UTENTE (
    id_utente CHAR(16),
    id_sconto INT,
    data_assegnazione DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (id_utente, id_sconto),
    FOREIGN KEY (id_utente) REFERENCES UTENTE(cod_fiscale),
    FOREIGN KEY (id_sconto) REFERENCES SCONTO(id_sconto)
);
