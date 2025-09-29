CREATE TABLE COMPANIA (
    id_empresa     NUMBER (2)  NOT NULL,
    nombre_empresa VARCHAR2 (25)  NOT NULL,
    calle          VARCHAR2 (50)  NOT NULL,
    numeracion     NUMBER (5)  NOT NULL,
    renta_promedio NUMBER (10) NOT NULL,
    pct_aumento    NUMBER (4,3),
    id_comuna      NUMBER (5)  NOT NULL,
    id_region      NUMBER (2)  NOT NULL
);

ALTER TABLE COMPANIA ADD CONSTRAINT COMPANIA_PK PRIMARY KEY (id_empresa);
ALTER TABLE COMPANIA ADD CONSTRAINT COMPANIA_UN_NOMBRE UNIQUE (nombre_empresa);

CREATE TABLE COMUNA (
    id_comuna     NUMBER (5)  NOT NULL,
    comuna_nombre VARCHAR2 (25) NOT NULL,
    id_region     NUMBER (2)  NOT NULL
);

ALTER TABLE COMUNA ADD CONSTRAINT COMUNA_PK PRIMARY KEY (id_comuna, id_region);

CREATE TABLE DOMINIO (
    id_idioma   NUMBER (3)  NOT NULL,
    rut_persona NUMBER (8)  NOT NULL,
    nivel       VARCHAR2 (25) NOT NULL
);

ALTER TABLE DOMINIO ADD CONSTRAINT DOMINIO_PK PRIMARY KEY (id_idioma, rut_persona);

CREATE TABLE ESTADO_CIVIL (
    id_estado_civil       VARCHAR2 (2)  NOT NULL,
    descripcion_est_civil VARCHAR2 (25) NOT NULL
);

ALTER TABLE ESTADO_CIVIL ADD CONSTRAINT ESTADO_CIVIL_PK PRIMARY KEY (id_estado_civil);

CREATE TABLE GENERO (
    id_genero          VARCHAR2 (3)  NOT NULL,
    descripcion_genero VARCHAR2 (25) NOT NULL
);

ALTER TABLE GENERO ADD CONSTRAINT GENERO_PK PRIMARY KEY (id_genero);

CREATE TABLE IDIOMA (
    id_idioma     NUMBER (3)  NOT NULL,
    nombre_idioma VARCHAR2 (30)  NOT NULL
);

ALTER TABLE IDIOMA ADD CONSTRAINT IDIOMA_PK PRIMARY KEY (id_idioma);

CREATE TABLE PERSONAL (
    rut_persona        NUMBER (8)  NOT NULL,
    dv_persona         CHAR (1)  NOT NULL,
    primer_nombre      VARCHAR2 (25)  NOT NULL,
    segundo_nombre     VARCHAR2 (25),
    primer_apellido    VARCHAR2 (25)  NOT NULL,
    segundo_apellido   VARCHAR2 (25)  NOT NULL,
    fecha_contratacion DATE  NOT NULL,
    fecha_nacimiento   DATE  NOT NULL,
    email              VARCHAR2 (100),
    calle              VARCHAR2 (50)  NOT NULL,
    numeracion         NUMBER (5)  NOT NULL,
    sueldo             NUMBER (5)  NOT NULL,
    id_estado_civil    VARCHAR2 (2)  NOT NULL,
    id_comuna          NUMBER (5)  NOT NULL,
    id_region          NUMBER (2)  NOT NULL,
    id_empresa         NUMBER (2)  NOT NULL,
    id_genero          VARCHAR2 (3)  NOT NULL
);

ALTER TABLE PERSONAL ADD CONSTRAINT PERSONAL_PK PRIMARY KEY (rut_persona);

CREATE TABLE REGION (
    id_region     NUMBER (2)  NOT NULL,
    nombre_region VARCHAR2 (25) NOT NULL
);

ALTER TABLE REGION ADD CONSTRAINT REGION_PK PRIMARY KEY (id_region);

CREATE TABLE TITULACION (
    id_titulo        VARCHAR2 (3)  NOT NULL,
    rut_persona      NUMBER (8)  NOT NULL,
    fecha_titulacion DATE  NOT NULL
);

ALTER TABLE TITULACION ADD CONSTRAINT TITULACION_PK PRIMARY KEY (id_titulo, rut_persona);

CREATE TABLE TITULO (
    id_titulo          VARCHAR2 (3)  NOT NULL,
    descripcion_titulo VARCHAR2 (60) NOT NULL
);

ALTER TABLE TITULO ADD CONSTRAINT TITULO_PK PRIMARY KEY (id_titulo);

-- RELACIONES
ALTER TABLE COMPANIA ADD CONSTRAINT COMPANIA_COMUNA_FK FOREIGN KEY (id_comuna,id_region)
    REFERENCES COMUNA (id_comuna,id_region);

ALTER TABLE COMUNA ADD CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (id_region)
    REFERENCES REGION (id_region);

ALTER TABLE DOMINIO ADD CONSTRAINT DOMINIO_IDIOMA_FK FOREIGN KEY (id_idioma)
    REFERENCES IDIOMA (id_idioma);

ALTER TABLE DOMINIO ADD CONSTRAINT DOMINIO_PERSONAL_FK FOREIGN KEY (rut_persona)
    REFERENCES PERSONAL (rut_persona);

ALTER TABLE PERSONAL ADD CONSTRAINT PERSONAL_COMPANIA_FK FOREIGN KEY (id_empresa)
    REFERENCES COMPANIA (id_empresa);

ALTER TABLE PERSONAL ADD CONSTRAINT PERSONAL_COMUNA_FK FOREIGN KEY (id_comuna,id_region)
    REFERENCES COMUNA (id_comuna,id_region);

ALTER TABLE PERSONAL ADD CONSTRAINT PERSONAL_ESTADO_CIVIL_FK FOREIGN KEY (id_estado_civil)
    REFERENCES ESTADO_CIVIL (id_estado_civil);

ALTER TABLE PERSONAL ADD CONSTRAINT PERSONAL_GENERO_FK FOREIGN KEY (id_genero)
    REFERENCES GENERO (id_genero);

ALTER TABLE TITULACION ADD CONSTRAINT TITULACION_PERSONAL_FK FOREIGN KEY (rut_persona)
    REFERENCES PERSONAL (rut_persona);

ALTER TABLE TITULACION ADD CONSTRAINT TITULACION_TITULO_FK FOREIGN KEY (id_titulo)
    REFERENCES TITULO (id_titulo);
