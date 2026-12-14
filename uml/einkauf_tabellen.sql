-- Übung 03 – Luigis Einkauf
-- Aufgabe 4 und Aufgabe 5 (Weg 3)
CREATE DATABASE IF NOT EXISTS luigi_einkauf CHARACTER SET utf8mb4;
USE luigi_einkauf;

CREATE TABLE IF NOT EXISTS lieferant (
    lieferant_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    telefon VARCHAR(40) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS warengruppe (
    warengruppe_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ware (
    ware_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    bezeichnung VARCHAR(150) NOT NULL,
    einheit VARCHAR(20) NOT NULL,
    preis DECIMAL(10, 2) NOT NULL,
    warengruppe_id INT UNSIGNED NOT NULL,
    CONSTRAINT fk_ware_warengruppe FOREIGN KEY (warengruppe_id)
        REFERENCES warengruppe (warengruppe_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS einkauf (
    einkaufNr VARCHAR(30) PRIMARY KEY,
    datum DATE NOT NULL,
    lieferant_id INT UNSIGNED NOT NULL,
    CONSTRAINT fk_einkauf_lieferant FOREIGN KEY (lieferant_id)
        REFERENCES lieferant (lieferant_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS einkaufsposition (
    einkaufsposition_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ware_id INT UNSIGNED NOT NULL,
    einkaufNr VARCHAR(30) NOT NULL,
    menge DECIMAL(12, 3) NOT NULL,
    CONSTRAINT fk_position_ware FOREIGN KEY (ware_id)
        REFERENCES ware (ware_id),
    CONSTRAINT fk_position_einkauf FOREIGN KEY (einkaufNr)
        REFERENCES einkauf (einkaufNr) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Weg 3 – Oberklasse und Unterklassen
CREATE TABLE IF NOT EXISTS frischware (
    ware_id INT UNSIGNED PRIMARY KEY,
    haltbarBis DATE NOT NULL,
    CONSTRAINT fk_frischware_ware FOREIGN KEY (ware_id)
        REFERENCES ware (ware_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS trockenware (
    ware_id INT UNSIGNED PRIMARY KEY,
    lagerort VARCHAR(120) NOT NULL,
    CONSTRAINT fk_trockenware_ware FOREIGN KEY (ware_id)
        REFERENCES ware (ware_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Weg 1 aus dem Arbeitsblatt ist ein separates Modell.
-- Dort enthält ware zusätzlich typ, haltbarBis und lagerort.
-- Für die jeweils andere Warenart bleibt das Zusatzfeld NULL.
