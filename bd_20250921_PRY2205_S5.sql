SHOW USER;
--CASO 1
--sub consulta me arroja 2008
SELECT ROUND (AVG(EXTRACT(YEAR FROM fecha_inscripcion)))
FROM Cliente

SELECT 
     TO_CHAR(c.numrun, '99G999G999') || '-' || c.dvrun AS "RUT Cliente",
     INITCAP(c.pnombre || ' ' || c.appaterno) AS "Nombre Cliente",
     UPPER(po.nombre_prof_ofic) AS "Profesión Cliente",
     TO_CHAR(c.fecha_inscripcion,'DD-MM-YYYY') AS "Fecha Inscripción",
     INITCAP(c.direccion) AS "Dirección Cliente"
FROM 
     cliente c
     JOIN profesion_oficio po ON c.cod_prof_ofic = po.cod_prof_ofic
WHERE
     UPPER(po.nombre_prof_ofic) IN ('CONTADOR','VENDEDOR')
     AND
     EXTRACT(YEAR FROM c.fecha_inscripcion)>(
               SELECT ROUND (AVG(EXTRACT(YEAR FROM fecha_inscripcion)))
               FROM Cliente)
ORDER BY c.numrun ASC;

--CASO 2
-- en el rut no se ven puntos
CREATE TABLE CLIENTES_CUPOS_COMPRA AS

SELECT 
     TO_CHAR(c.numrun) || '-' || c.dvrun AS "RUT_CLIENTE",
     TRUNC(MONTHS_BETWEEN(SYSDATE, c.fecha_nacimiento)/12) AS "EDAD",
     TRIM(TO_CHAR(tc.cupo_disp_compra, '$99G999G999')) AS "CUPO_DISPONIBLE_COMPRA",
     UPPER(tip.nombre_tipo_cliente) AS "TIPO_CLIENTE"
FROM
     cliente c
     JOIN tarjeta_cliente tc ON c.numrun = tc.numrun
     JOIN tipo_cliente tip ON c.cod_tipo_cliente = tip.cod_tipo_cliente
WHERE 
     tc.cupo_disp_compra >=( 
          SELECT MAX(cupo_disp_compra)
          FROM tarjeta_cliente
          WHERE EXTRACT(YEAR FROM fecha_solic_tarjeta)= EXTRACT(YEAR FROM SYSDATE)-1)
ORDER BY edad ASC;
          
 
 SELECT * FROM CLIENTES_CUPOS_COMPRA;         