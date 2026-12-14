-- Übung 03 – Luigis Einkauf
-- Aufgabe 4 und Aufgabe 5 (Weg 3)
CREATE DATABASE IF NOT EXISTS luigi_einkauf CHARACTER SET utf8mb4;
USE luigi_einkauf;

CREATE TABLE IF NOT EXISTS lieferant (
    lieferant_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(120) NOT NULL,
    telefon VARCHAR(40) NOT NULL
);

CREATE TABLE IF NOT EXISTS warengruppe (
    warengruppe_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(120) NOT NULL
);

CREATE TABLE IF NOT EXISTS ware (
    ware_id INT PRIMARY KEY AUTO_INCREMENT,
    bezeichnung VARCHAR(150) NOT NULL,
    einheit VARCHAR(20) NOT NULL,
    preis DECIMAL(10, 2) NOT NULL,
    warengruppe_id INT NOT NULL,
    FOREIGN KEY (warengruppe_id) REFERENCES warengruppe (warengruppe_id)
);

CREATE TABLE IF NOT EXISTS einkauf (
    einkaufNr VARCHAR(30) PRIMARY KEY,
    datum DATE NOT NULL,
    lieferant_id INT NOT NULL,
    FOREIGN KEY (lieferant_id) REFERENCES lieferant (lieferant_id)
);

CREATE TABLE IF NOT EXISTS einkaufsposition (
    einkaufsposition_id INT PRIMARY KEY AUTO_INCREMENT,
    ware_id INT NOT NULL,
    einkaufNr VARCHAR(30) NOT NULL,
    menge DECIMAL(12, 3) NOT NULL,
    FOREIGN KEY (ware_id) REFERENCES ware (ware_id),
    FOREIGN KEY (einkaufNr) REFERENCES einkauf (einkaufNr) ON DELETE CASCADE
);

-- Weg 3 – Oberklasse und Unterklassen
CREATE TABLE IF NOT EXISTS frischware (
    ware_id INT PRIMARY KEY,
    haltbarBis DATE NOT NULL,
    FOREIGN KEY (ware_id) REFERENCES ware (ware_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS trockenware (
    ware_id INT PRIMARY KEY,
    lagerort VARCHAR(120) NOT NULL,
    FOREIGN KEY (ware_id) REFERENCES ware (ware_id) ON DELETE CASCADE
);

-- Weg 1 aus dem Arbeitsblatt ist ein separates Modell.
-- Dort enthält ware zusätzlich typ, haltbarBis und lagerort.
-- Für die jeweils andere Warenart bleibt das Zusatzfeld NULL.
