USE ita_verwaltung_51;

CREATE TABLE tbl_lehrer (
  pk_id_lehrer char(4) NOT NULL,
  lehrer_nachname varchar(25) DEFAULT NULL,
  PRIMARY KEY (pk_id_lehrer)
);

CREATE TABLE tbl_klasse (
  pk_klassenname varchar(25) NOT NULL,
  fk_klassenlehrer char(4) DEFAULT NULL,
  PRIMARY KEY (pk_klassenname),
  KEY fk_klassenlehrer (fk_klassenlehrer),
  CONSTRAINT tbl_klasse_ibfk_1 FOREIGN KEY (fk_klassenlehrer) REFERENCES tbl_lehrer (pk_id_lehrer)
);

CREATE TABLE tbl_schueler (
  pk_id_schueler varchar(25) NOT NULL,
  schueler_nachname varchar(25) NOT NULL,
  schueler_vorname varchar(25) NOT NULL,
  geb_datum date NOT NULL,
  geschlecht char(1) NOT NULL,
  fk_klasse varchar(25) NOT NULL,
  PRIMARY KEY (pk_id_schueler),
  KEY fk_klasse (fk_klasse),
  CONSTRAINT tbl_schueler_ibfk_1 FOREIGN KEY (fk_klasse) REFERENCES tbl_klasse (pk_klassenname)
);

CREATE TABLE tbl_fach (
  pk_id_fach int(11) NOT NULL AUTO_INCREMENT,
  fach_bezeichnung varchar(100) NOT NULL,
  PRIMARY KEY (pk_id_fach),
  UNIQUE KEY fach_bezeichnung (fach_bezeichnung)
);

CREATE TABLE tbl_halbjahr (
  pk_id_halbjahr int(11) NOT NULL AUTO_INCREMENT,
  halbjahr_startjahr smallint(6) NOT NULL,
  halbjahr_nummer tinyint(4) NOT NULL CHECK (halbjahr_nummer in (1,2)),
  PRIMARY KEY (pk_id_halbjahr),
  UNIQUE KEY halbjahr_startjahr (halbjahr_startjahr,halbjahr_nummer)
);

CREATE TABLE tbl_leistungsart (
  pk_id_leistungsart int(11) NOT NULL AUTO_INCREMENT,
  leistungsart_bezeichnung varchar(50) NOT NULL,
  PRIMARY KEY (pk_id_leistungsart),
  UNIQUE KEY leistungsart_bezeichnung (leistungsart_bezeichnung)
);

CREATE TABLE tbl_leistung (
  pk_id_leistung int(11) NOT NULL AUTO_INCREMENT,
  leistung_bezeichnung varchar(100) NOT NULL,
  leistung_datum date NOT NULL,
  fk_id_fach int(11) NOT NULL,
  fk_klassenname varchar(25) NOT NULL,
  fk_id_lehrer char(4) NOT NULL,
  fk_id_halbjahr int(11) NOT NULL,
  fk_id_leistungsart int(11) NOT NULL,
  PRIMARY KEY (pk_id_leistung),
  KEY fk_id_fach (fk_id_fach),
  KEY fk_klassenname (fk_klassenname),
  KEY fk_id_lehrer (fk_id_lehrer),
  KEY fk_id_halbjahr (fk_id_halbjahr),
  KEY fk_id_leistungsart (fk_id_leistungsart),
  CONSTRAINT tbl_leistung_ibfk_1 FOREIGN KEY (fk_id_fach) REFERENCES tbl_fach (pk_id_fach),
  CONSTRAINT tbl_leistung_ibfk_2 FOREIGN KEY (fk_klassenname) REFERENCES tbl_klasse (pk_klassenname),
  CONSTRAINT tbl_leistung_ibfk_3 FOREIGN KEY (fk_id_lehrer) REFERENCES tbl_lehrer (pk_id_lehrer),
  CONSTRAINT tbl_leistung_ibfk_4 FOREIGN KEY (fk_id_halbjahr) REFERENCES tbl_halbjahr (pk_id_halbjahr),
  CONSTRAINT tbl_leistung_ibfk_5 FOREIGN KEY (fk_id_leistungsart) REFERENCES tbl_leistungsart (pk_id_leistungsart)
);

CREATE TABLE tbl_einzelnote (
  pk_id_einzelnote int(11) NOT NULL AUTO_INCREMENT,
  fk_id_schueler varchar(25) NOT NULL,
  fk_id_leistung int(11) NOT NULL,
  einzelnote_wert tinyint(4) NOT NULL CHECK (einzelnote_wert between 1 and 6),
  PRIMARY KEY (pk_id_einzelnote),
  UNIQUE KEY fk_id_schueler (fk_id_schueler,fk_id_leistung),
  KEY fk_id_leistung (fk_id_leistung),
  CONSTRAINT tbl_einzelnote_ibfk_1 FOREIGN KEY (fk_id_schueler) REFERENCES tbl_schueler (pk_id_schueler),
  CONSTRAINT tbl_einzelnote_ibfk_2 FOREIGN KEY (fk_id_leistung) REFERENCES tbl_leistung (pk_id_leistung)
);

CREATE TABLE tbl_zeugnisnote (
  pk_id_zeugnisnote int(11) NOT NULL AUTO_INCREMENT,
  fk_id_schueler varchar(25) NOT NULL,
  fk_id_fach int(11) NOT NULL,
  fk_id_halbjahr int(11) NOT NULL,
  zeugnisnote_wert tinyint(4) NOT NULL CHECK (zeugnisnote_wert between 1 and 6),
  PRIMARY KEY (pk_id_zeugnisnote),
  UNIQUE KEY fk_id_schueler (fk_id_schueler,fk_id_fach,fk_id_halbjahr),
  KEY fk_id_fach (fk_id_fach),
  KEY fk_id_halbjahr (fk_id_halbjahr),
  CONSTRAINT tbl_zeugnisnote_ibfk_1 FOREIGN KEY (fk_id_schueler) REFERENCES tbl_schueler (pk_id_schueler),
  CONSTRAINT tbl_zeugnisnote_ibfk_2 FOREIGN KEY (fk_id_fach) REFERENCES tbl_fach (pk_id_fach),
  CONSTRAINT tbl_zeugnisnote_ibfk_3 FOREIGN KEY (fk_id_halbjahr) REFERENCES tbl_halbjahr (pk_id_halbjahr)
);
