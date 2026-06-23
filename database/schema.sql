-- ============================================================
--  Esame - Gestionale Prenotazioni Sale Riunioni
--  Script di creazione del database (modalità "DB first")
-- ============================================================

-- Creo il database se non esiste già e mi ci sposto dentro


-- Se rilancio lo script, parto pulito.
-- Cancello prima "prenotazioni" perché dipende da "sale" (foreign key).
DROP TABLE IF EXISTS prenotazioni;
DROP TABLE IF EXISTS sale;

-- ------------------------------------------------------------
--  Tabella: sale. id autoincrement e primary, nome, capienza e piano not null
-- ------------------------------------------------------------


-- ------------------------------------------------------------
--  Tabella: prenotazioni
--  sala_id è la FOREIGN KEY che collega la prenotazione alla sala
-- ------------------------------------------------------------
CREATE TABLE prenotazioni (
    
    CONSTRAINT fk_prenotazioni_sala
        FOREIGN KEY () REFERENCES sale()
);

-- ------------------------------------------------------------
--  Dati di esempio
-- ------------------------------------------------------------
INSERT INTO sale (nome, capienza, piano) VALUES
    ('nome',    0,  0),

INSERT INTO prenotazioni (sala_id, nome_prenotante, data_prenotazione, ora_inizio, ora_fine) VALUES
    (1, 'nome',    '2025-04-10', '09:00', '10:30'),
