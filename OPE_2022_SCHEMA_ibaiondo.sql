DROP SCHEMA IF EXISTS ibaiondo; 
Create Schema IF NOT EXISTS ibaiondo;

USE ibaiondo;

/*
FACTURA
*/
DROP TABLE IF EXISTS factura;
CREATE TABLE IF NOT EXISTS factura(
numero_fac integer,
fecha_fac date NOT NULL,
total_fac double(10,2),
CONSTRAINT PK_factura PRIMARY KEY (numero_fac)
)DEFAULT COLLATE='utf8mb4_unicode_ci', CHARACTER SET ='utf8mb4',ENGINE='InnoDB';


/*
PRODUCTO
*/
DROP TABLE IF EXISTS producto;
CREATE TABLE IF NOT EXISTS producto(
cod_producto integer,
denominacion varchar(100) NOT NULL,
existencias integer NOT NULL,
pvp_unidad double (10,2) NOT NULL,
CONSTRAINT PK_producto PRIMARY KEY (cod_producto)
)DEFAULT COLLATE='utf8mb4_unicode_ci', CHARACTER SET ='utf8mb4',ENGINE='InnoDB';


/*
LINEA FACTURA
*/
DROP TABLE IF EXISTS LineaFactura;
CREATE TABLE IF NOT EXISTS LineaFactura(
numero_fac integer NOT NULL,
cod_producto integer NOT NULL,
cantidad integer NOT NULL,
CONSTRAINT PK_LineaFactura PRIMARY KEY (numero_fac,cod_producto),
CONSTRAINT FK_LineaFactura_factura FOREIGN KEY (numero_fac) REFERENCES factura (numero_fac) ON DELETE RESTRICT ON UPDATE RESTRICT,
CONSTRAINT FK_LineaFactura_producto FOREIGN KEY (cod_producto) REFERENCES producto(cod_producto) ON DELETE CASCADE ON UPDATE CASCADE
)DEFAULT COLLATE='utf8mb4_unicode_ci', CHARACTER SET ='utf8mb4',ENGINE='InnoDB';

/*
FACTURA INSERT
*/
INSERT INTO factura(numero_fac,fecha_fac,total_fac) VALUES
(1,str_to_date('01/01/2021','%d/%m/%Y'),10000.03),
(2,str_to_date('01/04/2022','%d/%m/%Y'),10500.67),
(3,str_to_date('01/06/2023','%d/%m/%Y'),5000),
(4,str_to_date('01/08/2023','%d/%m/%Y'),5856.7);

/*
PRODUCTO INSERT
*/
INSERT INTO producto(cod_producto,denominacion,existencias,pvp_unidad) VALUES 
(11,'ROTULADOR',23,100),
(22,'CUADERNO',34,12),
(33,'MARCADOR',10,300),
(44,'CAJA CLIP',98,260),
(55,'BOLÍGRAFO',10000,1.15);
/*
INSERT LINEA FACTURA
*/

INSERT INTO LineaFactura(numero_fac,cod_producto,cantidad) VALUES 
(1,11,10),(1,22,20),(2,22,10),(3,33,30),(1,33,5),(4,33,11),(3,22,15);











