CREATE TABLE PRODUCTOS(
NOMBRE CHAR(30) NOT NULL PRIMARY KEY,
DESCRIPCION CHAR(10),
TALLA CHAR(1) DEFAULT 'U',
PRECIO SMALLINT NOT NULL
);
ALTER TABLE PRODUCTOS ALTER COLUMN DESCRIPCION CHAR(19);

INSERT INTO PRODUCTOS(NOMBRE,TALLA,PRECIO)
VALUES('Sudadera manga larga', 'S', 25);
SELECT * FROM PRODUCTOS;

INSERT INTO Productos (Nombre, Descripcion, Precio) 
VALUES ('Sudadera manga corta','Roja',25);
SELECT * FROM Productos;

INSERT INTO Productos (Nombre, Descripcion, Talla, Precio) 
VALUES ('Sudadera sin manga','ROJO','L',25);
SELECT * FROM PRODUCTOS;

INSERT INTO Productos VALUES ('Camisa','Blanca','M',55);
SELECT * FROM PRODUCTOS;

INSERT INTO PRODUCTOS
  	(Nombre, Descripcion,  Precio )
	VALUES
		('Camiseta','Blanca',55),
		('Sweeter rayado','Negro',45),
		('Pantalón deportivo','Negro',50),
		('Short baño','Varios colores',35);
SELECT * FROM PRODUCTOS;

-- Delete PRODUCTOS nos borra el contenido de la tabla, 

-- no confundir con DROP table, que nos borra la tabla


-- primeiro selecciona a tabla productos e despois borra aqueles nos que a tabla sexa U
DELETE FROM PRODUCTOS
WHERE talla = 'U'
;

-- borra os 3 primeiros elementos da tabla productos cuxa talla sexa U. 
DELETE TOP(3)
FROM PRODUCTOS
WHERE talla = 'U';


INSERT INTO PRODUCTOS VALUES('LACOSTE','VERDE','U', 25);
SELECT * FROM PRODUCTOS;

--borra o 25% dos elementos que estén na tabla productos e cuxo precio sexa de 25, empezando por arriba. 
DELETE TOP(25) PERCENT
FROM PRODUCTOS
WHERE PRECIO = 25;

DELETE TOP(25) PERCENT
FROM PRODUCTOS
WHERE PRECIO = 25 AND DESCRIPCION ='ROJO';


--************************************************************
--*********************UPDATE*****************************
--************************************************************

SELECT * FROM PRODUCTOS;

-- na tabla productos, cambiamos o nombre de "camisa" a "camisola" e o seu precio a 60. 
UPDATE PRODUCTOS
  SET nombre = 'Camisola',
      PRECIO  = 60
  WHERE NOMBRE = 'Camisa';

SELECT * FROM PRODUCTOS;

-- Añadimos una columna nueva a la tabla IVA de tipo Tinyint.

ALTER TABLE PRODUCTOS
ADD  IVA TINYINT;

UPDATE PRODUCTOS SET IVA = 1;
-- Como consecuencia del convenio se aumenta el PRECIO a todos los PRODUCTOS en un 5.33% y la comision en un 6.19% a todos los vendedores.

UPDATE PRODUCTOS
SET PRECIO  = PRECIO*1.0533,
IVA = IVA*1.0619;

--Al estar IVa como entero, no coge los decimales.

ALTER TABLE PRODUCTOS
ALTER COLUMN IVA DECIMAL(4,2);

SELECT * FROM PRODUCTOS;

UPDATE PRODUCTOS
				SET PRECIO  = PRECIO*1.0533,
				IVA = IVA*1.0619;
