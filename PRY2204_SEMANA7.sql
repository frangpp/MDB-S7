DROP TABLE TITULACION CASCADE CONSTRAINTS;   
DROP TABLE DOMINIO CASCADE CONSTRAINTS;
DROP TABLE PERSONAL CASCADE CONSTRAINTS;
DROP TABLE COMPANIA CASCADE CONSTRAINTS;
DROP TABLE COMUNA CASCADE CONSTRAINTS;
DROP TABLE REGION CASCADE CONSTRAINTS;
DROP TABLE ESTADO_CIVIL CASCADE CONSTRAINTS;
DROP TABLE GENERO CASCADE CONSTRAINTS;
DROP TABLE TITULO CASCADE CONSTRAINTS;
DROP TABLE IDIOMA CASCADE CONSTRAINTS;

DROP SEQUENCE SEQ_COMUNA;
DROP SEQUENCE SEQ_COMPANIA;



-- TABLAS FUERTES (SIN FKs)

CREATE TABLE REGION (
    id_region NUMBER(2,0) GENERATED ALWAYS AS IDENTITY (START WITH 7 INCREMENT BY 2) PRIMARY KEY,
    nombre_region VARCHAR2(25) NOT NULL
);

CREATE TABLE GENERO (
    id_genero VARCHAR2(3) NOT NULL PRIMARY KEY,
    descripcion_genero VARCHAR2(25) NOT NULL
);

CREATE TABLE ESTADO_CIVIL (
    id_estado_civil NUMBER(1,0) NOT NULL PRIMARY KEY,
    descripcion_estado VARCHAR2(25) NOT NULL
);

CREATE TABLE TITULO (
    id_titulo VARCHAR2(3) NOT NULL PRIMARY KEY,
    descripcion_titulo VARCHAR2(60) NOT NULL
);

CREATE TABLE IDIOMA (
    id_idioma NUMBER(3,0) GENERATED ALWAYS AS IDENTITY (START WITH 25 INCREMENT BY 3) PRIMARY KEY,
    nombre_idioma VARCHAR2(30) NOT NULL
);

-- TABLAS CON FKs A LAS ANTERIORES

CREATE TABLE COMUNA (
    id_comuna NUMBER(5,0) NOT NULL,
    comuna_nombre VARCHAR2(25) NOT NULL,
    cod_region NUMBER(2,0) NOT NULL,
    CONSTRAINT COMUNA_PK PRIMARY KEY (id_comuna, cod_region),
    CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (cod_region) REFERENCES REGION(id_region)
);

CREATE TABLE COMPANIA (
    id_empresa NUMBER(2,0) NOT NULL PRIMARY KEY,
    nombre_empresa VARCHAR2(25) NOT NULL UNIQUE,
    calle VARCHAR2(50) NOT NULL,
    numeracion NUMBER(5,0) NOT NULL,
    renta_promedio NUMBER(10,0) NOT NULL,
    pct_aumento NUMBER(4,3) NOT NULL,
    cod_comuna NUMBER(5,0) NOT NULL,
    cod_region NUMBER(2,0) NOT NULL,
    CONSTRAINT COMPANIA_FK_COMUNA FOREIGN KEY (cod_comuna, cod_region) REFERENCES COMUNA(id_comuna, cod_region)
);

--TABLA PERSONAL (CON MÁS FKs)

CREATE TABLE PERSONAL (
    rut_persona NUMBER(8,0) NOT NULL PRIMARY KEY,
    dv_persona CHAR(1) NOT NULL,
    primer_nombre VARCHAR2(25) NOT NULL,
    segundo_nombre VARCHAR2(25),
    primer_apellido VARCHAR2(25) NOT NULL,
    segundo_apellido VARCHAR2(25) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    email VARCHAR2(100),
    calle VARCHAR2(50) NOT NULL,
    numeracion NUMBER(5,0) NOT NULL,
    sueldo NUMBER(10,2) NOT NULL,
    cod_comuna NUMBER(5,0) NOT NULL,
    cod_region NUMBER(2,0) NOT NULL,
    cod_genero VARCHAR2(3) NOT NULL,
    cod_estado_civil NUMBER(1,0) NOT NULL,
    cod_empresa NUMBER(2,0) NOT NULL,
    encargado_rut NUMBER(8,0),
    CONSTRAINT PERSONAL_FK_COMPANIA FOREIGN KEY (cod_empresa) REFERENCES COMPANIA(id_empresa),
    CONSTRAINT PERSONAL_FK_COMUNA FOREIGN KEY (cod_comuna, cod_region) REFERENCES COMUNA(id_comuna, cod_region),
    CONSTRAINT PERSONAL_FK_ESTADO_CIVIL FOREIGN KEY (cod_estado_civil) REFERENCES ESTADO_CIVIL(id_estado_civil),
    CONSTRAINT PERSONAL_FK_GENERO FOREIGN KEY (cod_genero) REFERENCES GENERO(id_genero),
    CONSTRAINT PERSONAL_PERSONAL_FK FOREIGN KEY (encargado_rut) REFERENCES PERSONAL(rut_persona)
);

--TABLAS DE RELACIÓN

CREATE TABLE DOMINIO (
    id_idioma NUMBER(3,0) NOT NULL,
    persona_rut NUMBER(8,0) NOT NULL,
    nivel VARCHAR2(25) NOT NULL,
    CONSTRAINT DOMINIO_PK PRIMARY KEY (id_idioma, persona_rut),
    CONSTRAINT DOMINIO_FK_IDIOMA FOREIGN KEY (id_idioma) REFERENCES IDIOMA(id_idioma),
    CONSTRAINT DOMINIO_FK_PERSONAL FOREIGN KEY (persona_rut) REFERENCES PERSONAL(rut_persona)
);

CREATE TABLE TITULACION (
    cod_titulo VARCHAR2(3) NOT NULL,
    persona_rut NUMBER(8,0) NOT NULL,
    fecha_titulacion DATE NOT NULL,
    CONSTRAINT TITULACION_PK PRIMARY KEY (cod_titulo, persona_rut),
    CONSTRAINT TITULACION_FK_PERSONAL FOREIGN KEY (persona_rut) REFERENCES PERSONAL(rut_persona),
    CONSTRAINT TITULACION_FK_TITULO FOREIGN KEY (cod_titulo) REFERENCES TITULO(id_titulo)
);


--CREAR SECUENCIAS

CREATE SEQUENCE SEQ_COMUNA START WITH 1101 INCREMENT BY 6;
CREATE SEQUENCE SEQ_COMPANIA START WITH 10 INCREMENT BY 5;


--REGLAS 

ALTER TABLE PERSONAL 
ADD CONSTRAINT PERSONAL_UN_EMAIL UNIQUE (email);

ALTER TABLE PERSONAL 
ADD CONSTRAINT PERSONAL_CK_DV_RUN 
CHECK (dv_persona IN ('0','1','2','3','4','5','6','7','8','9','K'));

ALTER TABLE PERSONAL 
ADD CONSTRAINT PERSONAL_CK_SUELDO_MIN 
CHECK (sueldo >= 450000);

--POBLAMIENTO DE TABLAS

-- Poblar IDIOMA 
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Español');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Inglés');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Portugués');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Francés');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Alemán');

-- Poblar REGION 

INSERT INTO REGION (nombre_region) VALUES ('Metropolitana');
INSERT INTO REGION (nombre_region) VALUES ('Valparaiso');
INSERT INTO REGION (nombre_region) VALUES ('Biobio');
INSERT INTO REGION (nombre_region) VALUES ('Maule');
INSERT INTO REGION (nombre_region) VALUES ('Araucania');

--SELECT * FROM REGION;

-- POBNTLA COMUNA 
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Santiago', 7);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Providencia', 7);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Las Condes', 7);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Valparaíso', 9);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Viña del Mar', 9);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Concepción', 11);

--POBLAR GENERO Y ESTADO CIV
INSERT INTO GENERO (id_genero, descripcion_genero) VALUES ('M', 'Masculino');
INSERT INTO GENERO (id_genero, descripcion_genero) VALUES ('F', 'Femenino');

INSERT INTO ESTADO_CIVIL (id_estado_civil, descripcion_estado) VALUES (1, 'Soltero');
INSERT INTO ESTADO_CIVIL (id_estado_civil, descripcion_estado) VALUES (2, 'Casado');


--POBLAR COMPANIA
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region) 
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Retail', 'Av. Principal', 123, 850000, 0.150, 1101, 7);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region) 
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Logistics', 'Calle Secundaria', 456, 720000, 0.120, 1107, 7);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, cod_comuna, cod_region) 
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Tech', 'Av. Tecnológica', 789, 950000, 0.180, 1119, 9);

--INFORME 1
SELECT 
    nombre_empresa AS "Nombre Empresa",
    calle || ' ' || numeracion AS "Dirección Completa",
    renta_promedio AS "Renta Promedio",
    renta_promedio * (1 + pct_aumento) AS "Simulación Renta Promedio"
FROM COMPANIA
ORDER BY "Renta Promedio" DESC, "Nombre Empresa" ASC;

--INFORME 2
SELECT 
    id_empresa AS "ID Empresa",
    nombre_empresa AS "Nombre Empresa",
    renta_promedio AS "Renta Promedio Actual",
    pct_aumento + 0.15 AS "Porcentaje Aumentado",
    renta_promedio * (1 + (pct_aumento + 0.15)) AS "Renta Promedio Incrementada"
FROM COMPANIA
ORDER BY "Renta Promedio Actual" ASC, "Nombre Empresa" DESC;