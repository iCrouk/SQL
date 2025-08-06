/*
b) Obten el cod_prod y nombre de los productos con mayor numero de existencias de nuestro almacen (0,2)
*/
SELECT cod_producto, denominacion
FROM producto as p
Where existencias in (SELECT max(existencias) from producto);

/*
c) Obten la cantidad y el nombre de cada producto vendido/facturado antes del 01/01/2023. (0,5)
*/

SELECT denominacion as DENOMINACIÓN, sum(cantidad) as SUMA_VENDIDA_ANTES_FECHA
FROM factura as f, LineaFactura as lf, producto as p
WHERE f.numero_fac = lf.numero_fac
AND lf.cod_producto = p.cod_producto
AND f.fecha_fac < str_to_date('01/01/2023','%d/%m/%Y')
GROUP BY denominacion;

/*
d) En la Tabla Productos CREA una nueva Columna llamada PAIS. de tipo letras y tres carcateres. (0,2)
Actualiza con los datos señalados en la tabla
*/

ALTER TABLE producto ADD COLUMN pais varchar(3);

UPDATE producto SET pais='SP' WHERE cod_producto in (11,55);
UPDATE producto SET pais='GER' WHERE cod_producto in (22,33,44);

/*ELIMINAR*/
ALTER TABLE producto DROP COLUMN pais;

/*
e) Obten nuestro producto estelar (el/los que más veces han sido facturados.Sin tener en cuenta las catidades)
*/

SELECT denominacion, COUNT(*) as VECES_FACTURADO
FROM Producto as p, LineaFactura as lf
WHERE p.cod_producto = lf.cod_producto
GROUP BY denominacion
HAVING VECES_FACTURADO = (SELECT COUNT(*) as contar FROM LineaFactura GROUP BY cod_producto ORDER BY contar desc LIMIT 1)
ORDER BY denominacion desc;
/*
f) Crea una Vista con los datos de los productos mas caros de cada pais y que no admina modificaciones
*/
DROP VIEW IF EXISTS miVista;
CREATE VIEW miVista AS
	SELECT cod_producto,denominacion, existencias, pvp_unidad, pais 
    FROM  producto
    WHERE pvp_unidad in (SELECT MAX(pvp_unidad) FROM producto GROUP BY pais)
WITH CASCADED CHECK OPTION;
   


