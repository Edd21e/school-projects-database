USE ita_verwaltung_51;

SELECT * FROM tbl_klasse;

SELECT lehrer_nachname AS Nachname,
       lehrer_vorname AS Vorname
FROM tbl_lehrer;

SELECT *
FROM tbl_klasse
WHERE fk_klassenlehrer = '4';

SELECT *
FROM tbl_lehrer
WHERE lehrer_nachname LIKE 'S%';

SELECT *
FROM tbl_lehrer
WHERE lehrer_geb_datum < '1965-01-01';

SELECT *
FROM tbl_klasse
WHERE pk_klassenname LIKE 'BF-ITAS-9%';

SELECT *
FROM tbl_klasse
WHERE fk_klassenlehrer IN ('3', '5', '7');

SELECT *
FROM tbl_klasse
ORDER BY pk_klassenname DESC;

SELECT *
FROM tbl_klasse
ORDER BY pk_klassenname ASC
LIMIT 5;

SELECT DISTINCT fk_klassenlehrer
FROM tbl_klasse;

SELECT COUNT(*) AS Ohne_Geburtsdatum
FROM tbl_lehrer
WHERE lehrer_geb_datum IS NULL;

SELECT COUNT(*) AS Anzahl_Schueler
FROM tbl_schueler;

SELECT *
FROM tbl_schueler
WHERE fk_klasse = 'BF-ITAS-31'
ORDER BY schueler_nachname, schueler_vorname;

SELECT fk_klasse AS Klasse,
       COUNT(*) AS Anzahl
FROM tbl_schueler
GROUP BY fk_klasse
ORDER BY Anzahl DESC, Klasse ASC;

SELECT fk_klasse AS Klasse,
       COUNT(*) AS Anzahl
FROM tbl_schueler
GROUP BY fk_klasse
HAVING COUNT(*) > 15;

SELECT geschlecht AS Geschlecht,
       COUNT(*) AS Anzahl
FROM tbl_schueler
GROUP BY geschlecht;

SELECT fk_klassenlehrer AS Lehrer_ID,
       COUNT(*) AS Anzahl_Klassen
FROM tbl_klasse
GROUP BY fk_klassenlehrer
HAVING COUNT(*) > 1;

SELECT k.pk_klassenname AS Klasse,
       l.lehrer_vorname AS Vorname,
       l.lehrer_nachname AS Nachname
FROM tbl_klasse AS k
JOIN tbl_lehrer AS l
  ON k.fk_klassenlehrer = l.pk_id_lehrer;

SELECT l.*
FROM tbl_lehrer AS l
LEFT JOIN tbl_klasse AS k
  ON l.pk_id_lehrer = k.fk_klassenlehrer
WHERE k.pk_klassenname IS NULL;
