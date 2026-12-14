-- Übung 03 – Luigis Einkauf
-- Aufgabe 4 – Tabellen in Kurzschreibweise
-- PK = Primärschlüssel, FK = Fremdschlüssel
-- lieferant (lieferant_id [PK], name, telefon)
-- einkauf (einkaufNr [PK], datum, lieferant_id [FK])
-- warengruppe (warengruppe_id [PK], name)
-- ware (ware_id [PK], bezeichnung, einheit, preis, warengruppe_id [FK])
-- einkaufsposition (einkaufsposition_id [PK], ware_id [FK], einkaufNr [FK], menge)

-- einkauf.lieferant_id → lieferant.lieferant_id
-- ware.warengruppe_id → warengruppe.warengruppe_id
-- einkaufsposition.ware_id → ware.ware_id
-- einkaufsposition.einkaufNr → einkauf.einkaufNr (ON DELETE CASCADE)
-- Eine Position gehört fest zu ihrem Einkauf. ON DELETE CASCADE am Fremdschlüssel einkaufsposition.einkaufNr löscht mit dem Einkauf alle seine Positionen. Die Waren bleiben erhalten.

-- Aufgabe 5 – Vererbung: Frischware und Trockenware erben von Ware.
-- Weg 1 – Eine Tabelle für alle
-- ware (ware_id [PK], bezeichnung, einheit, preis, warengruppe_id [FK], typ, haltbarBis, lagerort)
-- typ unterscheidet Frischware und Trockenware. Das jeweils ungenutzte Feld bleibt NULL.

-- Weg 3 – Oberklasse und Unterklassen
-- ware (ware_id [PK], bezeichnung, einheit, preis, warengruppe_id [FK])
-- frischware (ware_id [PK, FK], haltbarBis)
-- trockenware (ware_id [PK, FK], lagerort)
-- Beide Unterklassen verwenden ware_id als Primärschlüssel und als Fremdschlüssel auf ware.ware_id.
