-- Blinkin' Park — Sample Dataset Seeding (DML)

INSERT INTO ZONA VALUES ('Z01', 'Centro', 'Centro Storico', 2.50);
INSERT INTO ZONA VALUES ('Z02', 'Periferia Nord', 'Circoscrizione 4', 1.80);

INSERT INTO DIPENDENTE VALUES (1, 'OP001', 'Giovanni', 'Verdi', 'operatore', 'g.verdi@blinkin.it');
INSERT INTO DIPENDENTE VALUES (2, 'CT002', 'Anna', 'Neri', 'controllore', 'a.neri@blinkin.it');

INSERT INTO PARCHEGGIO VALUES
    (1, 'Garage Reale', 'Via Roma 1', 'garage', 200, TRUE, TRUE, TRUE, 150, 40, 10, '08:00:00', NULL, 1),
    (2, 'Parcheggio Po', 'Lungo Po', 'aperto', 100, TRUE, TRUE, FALSE, 60, 40, 0, NULL, 'Z01', NULL);

INSERT INTO UTENTE VALUES
    ('RSSMRA80A01H501Z', 'Mario', 'Rossi', 'm.rossi@email.it', '3331234567'),
    ('BNCLCU85B15L219X', 'Luca', 'Bianchi', 'l.bianchi@email.it', NULL);

INSERT INTO VEICOLO VALUES
    ('AB123CD', 'auto', 'RSSMRA80A01H501Z'),
    ('EF456GH', 'moto', 'BNCLCU85B15L219X');

INSERT INTO ABBONAMENTO VALUES
    (1001, 'RSSMRA80A01H501Z', '2026-01-01', '2026-12-31', 480.00, 'attivo');

INSERT INTO SOSTA VALUES
    (5001, 'AB123CD', 1, '2026-04-20 09:00:00', NULL, 'abbonamento', 0.00),
    (5002, 'EF456GH', 2, '2026-04-20 10:30:00', '2026-04-20 12:30:00', 'biglietto', 5.00);

INSERT INTO TURNO VALUES
    (1, 2, 2, '2026-04-20 08:00:00', '2026-04-20 16:00:00');

INSERT INTO VALUTAZIONE VALUES
    (1, 'RSSMRA80A01H501Z', 1, '2026-04-19', 5, 4, 'Ottimo servizio, parcheggio pulito.');

INSERT INTO SCONTO (id_sconto, tipo, percentuale, data_inizio, data_fine, cod_zona) VALUES
    (1, 'generico', 10.00, '2026-05-01', '2026-05-31', NULL);

INSERT INTO SCONTO_UTENTE VALUES
    ('RSSMRA80A01H501Z', 1, '2026-05-01');
