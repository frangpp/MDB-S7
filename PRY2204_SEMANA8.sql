-- MINIMARKET DOÑA MARTA
-- Recepción de productos: Doña Marta realiza compras a diferentes proveedores de forma periódica. Cada proveedor puede entregar productos de distintas categorías y marcas.
-- Registro de compras: Las compras se anotan en un cuaderno, sin control automático de los productos recibidos ni del valor exacto pagado.
-- Seguimiento de pagos: A veces se paga de inmediato en efectivo o transferencia, pero otras veces quedan pagos pendientes. El estado de las compras no queda registrado formalmente.
-- Control de stock: No existe un sistema que indique cuántas unidades de cada producto hay ni cuál es el stock mínimo recomendado.
-- Promociones y decisiones comerciales: Se hacen de forma intuitiva, sin análisis de datos. Marta decide promociones basadas en lo que ve que no se vende o lo que más se mueve, sin estadísticas reales.

-- Problemas a resolver: control de sobrestock y quiebre, costo real de productos por variacion de precios entre proveedores, rastreo de pagos pendientes, optimizacion de busqueda de productos
-- Tareas especificas: Registrar y analizar productos y sus características, Controlar compras y pagos asociados, Visualizar información clave sin necesidad de cruzar manualmente datos, Sentar las bases para, en el futuro, incorporar ventas y clientes si el negocio crece.


DROP TABLE region CASCADE CONSTRAINTS;
DROP TABLE salud CASCADE CONSTRAINTS;
DROP TABLE afp CASCADE CONSTRAINTS;
DROP TABLE medio_pago CASCADE CONSTRAINTS;
DROP TABLE categoria CASCADE CONSTRAINTS;
DROP TABLE marca CASCADE CONSTRAINTS;
DROP TABLE comuna CASCADE CONSTRAINTS;
DROP TABLE empleado CASCADE CONSTRAINTS;
DROP TABLE administrativo CASCADE CONSTRAINTS;
DROP TABLE vendedor CASCADE CONSTRAINTS;
DROP TABLE proveedor CASCADE CONSTRAINTS;
DROP TABLE producto CASCADE CONSTRAINTS;
DROP TABLE venta CASCADE CONSTRAINTS;
DROP TABLE detalle_venta CASCADE CONSTRAINTS;

DROP SEQUENCE seq_salud;
DROP SEQUENCE seq_empleado;

CREATE TABLE region 
    ( 
     id_region  NUMBER (4)  NOT NULL , 
     nom_region VARCHAR2 (255)  NOT NULL 
    ) 
;

CREATE TABLE salud 
    ( 
     id_salud  NUMBER (4)  NOT NULL , 
     nom_salud VARCHAR2 (40)  NOT NULL 
    ) 
;


CREATE TABLE afp 
    ( 
    --solicitudes caso 1
     id_afp  NUMBER (5)  GENERATED ALWAYS AS IDENTITY START WITH 210 MINVALUE 210 NOMAXVALUE INCREMENT BY 6 NOT NULL, 
     nom_afp VARCHAR2 (255)  NOT NULL 
    ) 
;

CREATE TABLE medio_pago 
    ( 
     id_mpago     NUMBER (3)  NOT NULL , 
     nombre_mpago VARCHAR2 (50)  NOT NULL 
    ) 
;

CREATE TABLE categoria 
    ( 
     id_categoria     NUMBER (3)  NOT NULL , 
     nombre_categoria VARCHAR2 (255)  NOT NULL 
    ) 
;

CREATE TABLE marca 
    ( 
     id_marca     NUMBER (3)  NOT NULL , 
     nombre_marca VARCHAR2 (25)  NOT NULL 
    ) 
;

CREATE TABLE comuna 
    ( 
     id_comuna  NUMBER (4)  NOT NULL , 
     nom_comuna VARCHAR2 (100)  NOT NULL , 
     cod_region NUMBER (4)  NOT NULL 
    ) 
;

CREATE TABLE empleado 
    ( 
     id_empleado        NUMBER (4)  NOT NULL , 
     rut_empleado       VARCHAR2 (10)  NOT NULL , 
     nombre_empleado    VARCHAR2 (25)  NOT NULL , 
     apellido_paterno   VARCHAR2 (25)  NOT NULL , 
     apellido_materno   VARCHAR2 (25)  NOT NULL , 
     fecha_contratacion DATE  NOT NULL , 
     sueldo_base        NUMBER (10)  NOT NULL , 
     bono_jefatura      NUMBER (10) , 
     activo             CHAR (1)  NOT NULL , 
     tipo_empleado      VARCHAR2 (25)  NOT NULL , 
     cod_empleado       NUMBER (4) , 
     cod_salud          NUMBER (4)  NOT NULL , 
     cod_afp            NUMBER (5)  NOT NULL 
    ) 
;

CREATE TABLE administrativo 
    ( 
     id_empleado NUMBER (4)  NOT NULL 
    ) 
;

CREATE TABLE vendedor 
    ( 
     id_empleado    NUMBER (4)  NOT NULL , 
     comision_venta NUMBER (5,2)  NOT NULL 
    ) 
;

CREATE TABLE proveedor 
    ( 
     id_proveedor     NUMBER (5)  NOT NULL , 
     nombre_proveedor VARCHAR2 (150)  NOT NULL , 
     rut_proveedor    VARCHAR2 (10)  NOT NULL , 
     telefono         VARCHAR2 (10)  NOT NULL , 
     email            VARCHAR2 (200)  NOT NULL , 
     direccion        VARCHAR2 (200)  NOT NULL , 
     cod_comuna       NUMBER (4)  NOT NULL 
    ) 
;

CREATE TABLE producto 
    ( 
     id_producto     NUMBER (4)  NOT NULL , 
     nombre_producto VARCHAR2 (100)  NOT NULL , 
     precio_unitario NUMBER  NOT NULL , 
     origen_nacional CHAR (1)  NOT NULL , 
     stock_minimo    NUMBER (3)  NOT NULL , 
     activo          CHAR (1)  NOT NULL , 
     cod_marca       NUMBER (3)  NOT NULL , 
     cod_categoria   NUMBER (3)  NOT NULL , 
     cod_proveedor   NUMBER (5)  NOT NULL 
    ) 
;

CREATE TABLE venta 
    ( 
    --solicitudes caso 1
     id_venta     NUMBER (4)  GENERATED ALWAYS AS IDENTITY START WITH 5050 MINVALUE 5050 NOMAXVALUE INCREMENT BY 3 NOT NULL , 
     fecha_venta  DATE  NOT NULL , 
     total_venta  NUMBER (10)  NOT NULL , 
     cod_mpago    NUMBER (3)  NOT NULL , 
     cod_empleado NUMBER (4)  NOT NULL 
    ) 
;

CREATE TABLE detalle_venta 
    ( 
     cod_venta    NUMBER (4)  NOT NULL , 
     cod_producto NUMBER (4)  NOT NULL , 
     cantidad     NUMBER (6)  NOT NULL 
    ) 
;

--solicitudes caso 1
ALTER TABLE administrativo 
    ADD CONSTRAINT administrativo_pk PRIMARY KEY (id_empleado);
ALTER TABLE afp 
    ADD CONSTRAINT afp_pk PRIMARY KEY (id_afp);
ALTER TABLE categoria 
    ADD CONSTRAINT categoria_pk PRIMARY KEY (id_categoria);
ALTER TABLE comuna 
    ADD CONSTRAINT comuna_pk PRIMARY KEY (id_comuna);
ALTER TABLE detalle_venta 
    ADD CONSTRAINT detalle_venta_pk PRIMARY KEY (cod_venta, cod_producto);
ALTER TABLE empleado 
    ADD CONSTRAINT empleado_pk PRIMARY KEY (id_empleado);
ALTER TABLE marca 
    ADD CONSTRAINT marca_pk PRIMARY KEY (id_marca);
ALTER TABLE medio_pago 
    ADD CONSTRAINT medio_pago_pk PRIMARY KEY (id_mpago);
ALTER TABLE producto 
    ADD CONSTRAINT producto_pk PRIMARY KEY (id_producto);
ALTER TABLE proveedor 
    ADD CONSTRAINT proveedor_pk PRIMARY KEY (id_proveedor);
ALTER TABLE region 
    ADD CONSTRAINT region_pk PRIMARY KEY (id_region);
ALTER TABLE salud 
    ADD CONSTRAINT salud_pk PRIMARY KEY (id_salud);
ALTER TABLE vendedor 
    ADD CONSTRAINT vendedor_pk PRIMARY KEY (id_empleado);
ALTER TABLE venta 
    ADD CONSTRAINT venta_pk PRIMARY KEY (id_venta);


ALTER TABLE administrativo 
    ADD CONSTRAINT admin_fk_empleado 
    FOREIGN KEY (id_empleado) 
    REFERENCES empleado(id_empleado)
; 
ALTER TABLE comuna 
    ADD CONSTRAINT comuna_fk_region 
    FOREIGN KEY (cod_region) 
    REFERENCES region(id_region)
;
ALTER TABLE detalle_venta 
    ADD CONSTRAINT det_venta_fk_producto 
    FOREIGN KEY (cod_producto) 
    REFERENCES producto(id_producto)
;
ALTER TABLE detalle_venta 
    ADD CONSTRAINT det_venta_fk_venta 
    FOREIGN KEY (cod_venta) 
    REFERENCES venta(id_venta)
;
ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_afp 
    FOREIGN KEY (cod_afp) 
    REFERENCES afp(id_afp)
;
ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_empleado 
    FOREIGN KEY (cod_empleado) 
    REFERENCES empleado(id_empleado)
;
ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_salud 
    FOREIGN KEY (cod_salud) 
    REFERENCES salud(id_salud)
;
ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_categoria 
    FOREIGN KEY (cod_categoria) 
    REFERENCES categoria(id_categoria)
;
ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_marca 
    FOREIGN KEY (cod_marca) 
    REFERENCES marca(id_marca)
;
ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_proveedor 
    FOREIGN KEY (cod_proveedor) 
    REFERENCES proveedor(id_proveedor)
;

ALTER TABLE proveedor 
    ADD CONSTRAINT proveedor_fk_comuna 
    FOREIGN KEY (cod_comuna) 
    REFERENCES comuna(id_comuna)
;
ALTER TABLE vendedor 
    ADD CONSTRAINT vendedor_fk_empleado 
    FOREIGN KEY (id_empleado) 
    REFERENCES empleado(id_empleado)
;
ALTER TABLE venta 
    ADD CONSTRAINT venta_fk_empleado 
    FOREIGN KEY (cod_empleado) 
    REFERENCES empleado(id_empleado)
;
ALTER TABLE venta 
    ADD CONSTRAINT venta_fk_medio_pago 
    FOREIGN KEY (cod_mpago) 
    REFERENCES medio_pago(id_mpago)
;

--aqui ponemos las solicitdes particulares que se piden en el caso 2
ALTER TABLE empleado 
    ADD CONSTRAINT empleado_sueldo_min_ck CHECK (sueldo_base >= 400000)
;

ALTER TABLE vendedor 
    ADD CONSTRAINT vendedor_comision_ck CHECK (comision_venta BETWEEN 0 AND 0.25)
;

ALTER TABLE producto 
    ADD CONSTRAINT producto_stock_min_ck CHECK (stock_minimo >= 3)
;

ALTER TABLE proveedor 
    ADD CONSTRAINT proveedor_email_uk UNIQUE (email)
;

ALTER TABLE marca 
    ADD CONSTRAINT marca_nombre_uk UNIQUE (nombre_marca)
;

ALTER TABLE detalle_venta 
    ADD CONSTRAINT detalle_venta_cantidad_ck CHECK (cantidad >= 1)
;

COMMIT;


--solicitudes del caso 3 para el poblamienot

CREATE SEQUENCE seq_salud 
START WITH 2050 
    NOMAXVALUE 
    INCREMENT BY 10
    NOCYCLE
    ;
    
CREATE SEQUENCE seq_empleado
    START WITH 750
    NOMAXVALUE
    INCREMENT BY 3
    NOCACHE
    NOCYCLE
    ;
    

INSERT INTO salud VALUES (seq_salud.NEXTVAL, 'FONASA');
INSERT INTO salud VALUES (seq_salud.NEXTVAL, 'COLMENA');
INSERT INTO salud VALUES (seq_salud.NEXTVAL, 'BANMEDICA');
INSERT INTO salud VALUES (seq_salud.NEXTVAL, 'CRUZ BLANCA');

COMMIT;

INSERT INTO afp (nom_afp) VALUES ('AFP Habitat');
INSERT INTO afp (nom_afp) VALUES ('AFP Cuprum');     
INSERT INTO afp (nom_afp) VALUES ('AFP Provida');    
INSERT INTO afp (nom_afp) VALUES ('AFP Planvital'); 
COMMIT;


INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '1111111-1', 'Marcela', 'González', 'Pérez', TO_DATE('15-03-2022', 'DD-MM-YYYY'), 950000, 80000, 'S', 'Administrativo', NULL, 2050, 210);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '2222222-2', 'José', 'Muñoz', 'Ramírez', TO_DATE('10-07-2021', 'DD-MM-YYYY'), 900000, 75000, 'S', 'Administrativo', NULL, 2060, 216);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '3333333-3', 'Verónica', 'Soto', 'Alarcón', TO_DATE('05-01-2020', 'DD-MM-YYYY'), 880000, 70000, 'S', 'Vendedor', 750, 2060, 228);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '4444444-4', 'Luis', 'Reyes', 'Fuentes', TO_DATE('01-04-2023', 'DD-MM-YYYY'), 560000, NULL, 'S', 'Vendedor', 750, 2070, 228);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '5555555-5', 'Claudia', 'Fernández', 'Lagos', TO_DATE('15-04-2023', 'DD-MM-YYYY'), 600000, NULL, 'S', 'Vendedor', 753, 2070, 216);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '6666666-6', 'Carlos', 'Navarro', 'Vega', TO_DATE('01-05-2023', 'DD-MM-YYYY'), 610000, NULL, 'S', 'Administrativo', 753, 2060, 210);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '7777777-7', 'Javiera', 'Pino', 'Rojas', TO_DATE('10-05-2023', 'DD-MM-YYYY'), 650000, NULL, 'S', 'Administrativo', 750, 2050, 210);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '8888888-8', 'Diego', 'Mella', 'Contreras', TO_DATE('12-05-2023', 'DD-MM-YYYY'), 620000, NULL, 'S', 'Vendedor', 750, 2060, 216);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '9999999-9', 'Fernanda', 'Salas', 'Herrera', TO_DATE('18-05-2023', 'DD-MM-YYYY'), 570000, NULL, 'S', 'Vendedor', 753, 2070, 228);

INSERT INTO empleado 
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (seq_empleado.NEXTVAL, '10101010-0', 'Tomás', 'Vidal', 'Espinoza', TO_DATE('01-06-2023', 'DD-MM-YYYY'), 530000, NULL, 'S', 'Vendedor', NULL, 2050, 222);

COMMIT;

INSERT INTO medio_pago VALUES (11, 'Efectivo');
INSERT INTO medio_pago VALUES (12, 'Tarjeta Débito');
INSERT INTO medio_pago VALUES (13, 'Tarjeta Crédito');
INSERT INTO medio_pago VALUES (14, 'Cheque');
COMMIT;

INSERT INTO region VALUES (1, 'Región Metropolitana');
INSERT INTO region VALUES (2, 'Valparaíso');
INSERT INTO region VALUES (3, 'Biobío');
INSERT INTO region VALUES (4, 'Los Lagos');
COMMIT;


INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) 
VALUES (TO_DATE('12-05-2023', 'DD-MM-YYYY'), 225990, 12, 771);

INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) 
VALUES (TO_DATE('23-10-2023', 'DD-MM-YYYY'), 524990, 13, 777);

INSERT INTO venta (fecha_venta, total_venta, cod_mpago, cod_empleado) 
VALUES (TO_DATE('17-02-2023', 'DD-MM-YYYY'), 466990, 11, 759);
COMMIT;

--aqui empezamos el caso 4, finalmente jsjsj

SELECT --INFORME SUELDO TOTAL CON BONITO
    id_empleado AS "IDENTIFICADOR",
    nombre_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS "NOMBRE COMPLETO",
    sueldo_base AS "SALARIO",
    bono_jefatura AS "BONIFICACION",
    sueldo_base + bono_jefatura AS "SALARIO SIMULADO"
FROM empleado
WHERE activo = 'S' 
    AND bono_jefatura IS NOT NULL
ORDER BY "SALARIO SIMULADO" DESC, apellido_paterno DESC
;

SELECT --Informe 2 del posible aumento
    nombre_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS "EMPLEADO",
    sueldo_base AS "SUELDO",
    sueldo_base * 0.08 AS "POSIBLE AUMENTO",
    sueldo_base * 1.08 AS "SUELDO SIMULADO"
FROM empleado
WHERE sueldo_base BETWEEN 550000 AND 800000
ORDER BY sueldo_base ASC;

COMMIT;

