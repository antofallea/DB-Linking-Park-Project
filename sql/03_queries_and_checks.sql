-- Blinkin' Park — Integrity Constraint & Business Rule Verification Queries

-- 1. Referential integrity check: deleting a user with registered vehicles must fail (FK violation)
-- Expected: ERROR: update or delete on table "utente" violates foreign key constraint "veicolo_id_proprietario_fkey"
-- DELETE FROM UTENTE WHERE cod_fiscale = 'RSSMRA80A01H501Z';

-- 2. Vehicle checkout & atomic availability update (controlled redundancy O(1) read optimization)
BEGIN;
UPDATE SOSTA SET ora_fine = CURRENT_TIMESTAMP WHERE id_sosta = 5001;
UPDATE PARCHEGGIO SET disp_auto = disp_auto + 1 WHERE id_parco = 1;
COMMIT;

-- 3. Role update obeying CHECK constraint ('operatore', 'controllore', 'admin')
UPDATE DIPENDENTE SET ruolo = 'admin' WHERE id_dip = 2;

-- 4. Analytical query: quarterly revenue & occupancy summary by parking facility
SELECT
    p.nome AS parcheggio,
    p.tipo,
    COUNT(s.id_sosta) AS numero_soste,
    COALESCE(SUM(s.importo), 0) AS ricavi_totali
FROM PARCHEGGIO p
LEFT JOIN SOSTA s ON s.id_parco = p.id_parco
GROUP BY p.id_parco, p.nome, p.tipo
ORDER BY ricavi_totali DESC;
