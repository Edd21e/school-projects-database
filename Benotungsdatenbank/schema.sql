-- Reconstructed from Benotungsdatenbank_SOLL.drawio for a new, empty database.
CREATE DATABASE IF NOT EXISTS ita_verwaltung_51
    DEFAULT CHARACTER SET utf8mb4;

USE ita_verwaltung_51;

CREATE TABLE tbl_lehrer (
    pk_id_lehrer CHAR(4) PRIMARY KEY,
    lehrer_nachname VARCHAR(25),
    lehrer_vorname VARCHAR(25),
    lehrer_geb_datum DATE
) ENGINE=InnoDB;

CREATE TABLE tbl_klasse (
    pk_klassenname VARCHAR(25) PRIMARY KEY,
    fk_klassenlehrer CHAR(4),
    FOREIGN KEY (fk_klassenlehrer) REFERENCES tbl_lehrer (pk_id_lehrer)
) ENGINE=InnoDB;

CREATE TABLE tbl_schueler (
    pk_id_schueler VARCHAR(25) PRIMARY KEY,
    schueler_nachname VARCHAR(25),
    schueler_vorname VARCHAR(25),
    geb_datum DATE,
    geschlecht CHAR(1),
    fk_klasse VARCHAR(25) NOT NULL,
    FOREIGN KEY (fk_klasse) REFERENCES tbl_klasse (pk_klassenname)
) ENGINE=InnoDB;

CREATE TABLE tbl_fach (
    pk_id_fach INT AUTO_INCREMENT PRIMARY KEY,
    fach_bezeichnung VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE tbl_halbjahr (
    pk_id_halbjahr INT AUTO_INCREMENT PRIMARY KEY,
    halbjahr_startjahr SMALLINT NOT NULL,
    halbjahr_nummer TINYINT NOT NULL CHECK (halbjahr_nummer IN (1, 2)),
    UNIQUE (halbjahr_startjahr, halbjahr_nummer)
) ENGINE=InnoDB;

CREATE TABLE tbl_leistungsart (
    pk_id_leistungsart INT AUTO_INCREMENT PRIMARY KEY,
    leistungsart_bezeichnung VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE tbl_leistung (
    pk_id_leistung INT AUTO_INCREMENT PRIMARY KEY,
    leistung_bezeichnung VARCHAR(100) NOT NULL,
    leistung_datum DATE,
    fk_id_fach INT NOT NULL,
    fk_klassenname VARCHAR(25) NOT NULL,
    fk_id_lehrer CHAR(4) NOT NULL,
    fk_id_halbjahr INT NOT NULL,
    fk_id_leistungsart INT NOT NULL,
    FOREIGN KEY (fk_id_fach) REFERENCES tbl_fach (pk_id_fach),
    FOREIGN KEY (fk_klassenname) REFERENCES tbl_klasse (pk_klassenname),
    FOREIGN KEY (fk_id_lehrer) REFERENCES tbl_lehrer (pk_id_lehrer),
    FOREIGN KEY (fk_id_halbjahr) REFERENCES tbl_halbjahr (pk_id_halbjahr),
    FOREIGN KEY (fk_id_leistungsart) REFERENCES tbl_leistungsart (pk_id_leistungsart)
) ENGINE=InnoDB;

CREATE TABLE tbl_einzelnote (
    pk_id_einzelnote INT AUTO_INCREMENT PRIMARY KEY,
    fk_id_schueler VARCHAR(25) NOT NULL,
    fk_id_leistung INT NOT NULL,
    einzelnote_wert TINYINT NOT NULL CHECK (einzelnote_wert BETWEEN 1 AND 6),
    UNIQUE (fk_id_schueler, fk_id_leistung),
    FOREIGN KEY (fk_id_schueler) REFERENCES tbl_schueler (pk_id_schueler),
    FOREIGN KEY (fk_id_leistung) REFERENCES tbl_leistung (pk_id_leistung)
) ENGINE=InnoDB;

CREATE TABLE tbl_zeugnisnote (
    pk_id_zeugnisnote INT AUTO_INCREMENT PRIMARY KEY,
    fk_id_schueler VARCHAR(25) NOT NULL,
    fk_id_fach INT NOT NULL,
    fk_id_halbjahr INT NOT NULL,
    zeugnisnote_wert TINYINT NOT NULL CHECK (zeugnisnote_wert BETWEEN 1 AND 6),
    UNIQUE (fk_id_schueler, fk_id_fach, fk_id_halbjahr),
    FOREIGN KEY (fk_id_schueler) REFERENCES tbl_schueler (pk_id_schueler),
    FOREIGN KEY (fk_id_fach) REFERENCES tbl_fach (pk_id_fach),
    FOREIGN KEY (fk_id_halbjahr) REFERENCES tbl_halbjahr (pk_id_halbjahr)
) ENGINE=InnoDB;
