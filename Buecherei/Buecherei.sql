CREATE TABLE tbl_autor(
    pk_id_autor INT AUTO_INCREMENT PRIMARY KEY,
    autor_name varchar(25) NOT NULL,
    autor_vorname varchar(25) NOT NULL,
    autor_email varchar(250)
);
CREATE TABLE tbl_Veranstaltung(
pk_id_veranstaltung INT AUTO_INCREMENT PRIMARY KEY,
veranstaltung_name varchar(150) NOT NULL,
veranstaltung_datum DATE NOT NULL,
veranstaltung_thema varchar(100) NOT NULL
);
CREATE TABLE tbl_stichworte(
    pk_stichwort varchar(50) PRIMARY KEY
);
CREATE TABLE tbl_bereiche(
    pk_bereich varchar(50) PRIMARY KEY,
    raum varchar(50) NOT NULL
);
CREATE TABLE tbl_verlag(
    pk_verlag varchar(150) PRIMARY KEY
);
CREATE TABLE tbl_kunde(
    pk_id_kunde INT AUTO_INCREMENT PRIMARY KEY,
    kunde_name varchar(25) NOT NULL,
    kunde_vorname varchar(25) NOT NULL,
    iban varchar(40),
    str_hnr varchar(150) NOT NULL,
    plz_ort varchar(100) NOT NULL
);
CREATE TABLE tbl_mahnung(
pk_mahnstufe INT PRIMARY KEY,
gebuehr DECIMAL (4, 2) NOT NULL,
info_mahnstufe varchar(100) NOT NULL
);
CREATE TABLE tbl_buecher(
    pk_buch_nr INT AUTO_INCREMENT PRIMARY KEY,
    buch_titel varchar(100) NOT NULL,
    fk_bereich varchar (100) NOT NULL,
    buch_isbn varchar(20) NOT NULL,
    fk_verlag varchar(150) NOT NULL,
    FOREIGN KEY (fk_bereich) REFERENCES tbl_bereiche(pk_bereich),
    FOREIGN KEY (fk_verlag) REFERENCES tbl_verlag(pk_verlag)
);
CREATE TABLE tbl_ausleihe(
    pk_id_ausleihe INT AUTO_INCREMENT PRIMARY KEY,
    datum_ausleihe DATE NOT NULL,
    rueckgabe_termin DATE NOT NULL,
    rueckgabe DATE NOT NULL,
    fk_mahnstufe INT NOT NULL,
    fk_kunde INT NOT NULL,
    fk_buch_nr INT NOT NULL,
    FOREIGN KEY (fk_mahnstufe) REFERENCES tbl_mahnung(pk_mahnstufe),
    FOREIGN KEY (fk_kunde) REFERENCES tbl_kunde(pk_id_kunde),
    FOREIGN KEY (fk_buch_nr) REFERENCES tbl_buecher(pk_buch_nr)
);
CREATE TABLE tbl_buch_detail(
    fk_Autor INT NOT NULL,
    fk_nummer INT NOT NULL,
    PRIMARY KEY (fk_Autor, fk_nummer),
    FOREIGN KEY (fk_Autor) REFERENCES tbl_autor(pk_id_autor),
    FOREIGN KEY (fk_nummer) REFERENCES tbl_buecher (pk_buch_nr)
);
CREATE TABLE tbl_stichwort_detail(
    fk_stichwort varchar(100) NOT NULL,
    fk_buch_nr INT NOT NULL,
    PRIMARY KEY (fk_stichwort, fk_buch_nr),
    FOREIGN KEY (fk_stichwort) REFERENCES tbl_stichworte(pk_stichwort),
    FOREIGN KEY (fk_buch_nr) REFERENCES tbl_buecher(pk_buch_nr)
);
CREATE TABLE tbl_veranstaltung_detail (
    fk_autor INT NOT NULL,
    fk_veranstaltung INT NOT NULL,
    PRIMARY KEY (fk_autor, fk_veranstaltung),
    FOREIGN KEY (fk_autor) REFERENCES tbl_autor (pk_id_autor),
    FOREIGN KEY (fk_veranstaltung) REFERENCES tbl_Veranstaltung (pk_id_veranstaltung)
);