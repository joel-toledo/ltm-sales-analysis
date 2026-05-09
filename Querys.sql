-- LTM - Análisis de ventas
-- Dataset : Ventas LLego Tu Mate - año 2022

--Query 1 — Ticket promedio por forma de pago
--Pregunta: ¿Los clientes que pagan con tarjeta de crédito gastan más por compra que los que pagan en efectivo?

SELECT  LOWER(FP.forma_pago) AS forma_pago,
		ROUND( AVG(V.importe_venta),2) AS promedio_importe , 
		COUNT(*) AS cantidad_ventas ,
		SUM(V.importe_venta) AS venta_total 
			FROM ventas V
INNER JOIN formapago FP ON FP.id_formapago = V.id_formapago 
GROUP BY FP.forma_pago
ORDER BY promedio_importe DESC

--INSIGHT QUERY 1 : La tarjeta de crédito tiene el ticket promedio más alto ($13,536) pero solo 613 transacciones. 
--El efectivo tiene el ticket más bajo ($5,929) pero es el segundo método más usado con 1,661 transacciones.
--La conclusión es clara: los clientes que pagan con tarjeta de crédito gastan más del doble por compra que los que pagan en efectivo. 
--Si LTM quisiera aumentar el ticket promedio, debería incentivar el pago con tarjeta de crédito, por ejemplo con promociones en cuotas.



--Query 2 — ¿Qué turno concentra más ventas y qué producto lidera en ese turno?

SELECT  TOP 3
	PR.producto , 
	COUNT(*) AS cant_ventas,
	SUM(V.importe_venta) AS importe_total
		FROM ventas V 
INNER JOIN turno T ON V.id_turnoventa = T.id_turnoventa
INNER JOIN producto PR ON V.id_producto = PR.id_producto
WHERE V.id_turnoventa = (SELECT TOP 1
				id_turnoventa
			FROM ventas
			GROUP BY id_turnoventa
			ORDER BY COUNT (*) DESC )
GROUP BY PR.producto
ORDER BY importe_total DESC

--INSIGHT QUERY 2 : El turno tarde concentra el 60% de las ventas (2,454 transacciones vs 1,639 de mañana). 
--Dentro de ese turno, los Mates lideran en ingresos totales pero las Bombillas tienen el doble de transacciones. 
--Eso significa que las Bombillas son el producto más comprado pero los Mates generan más dinero por venta. Para LTM, el turno tarde es crítico y cualquier promoción debería enfocarse ahí.



--Query 3 — Evolución de ventas mes a mes
--Pregunta: ¿En qué mes del año se vendió más? ¿Hay estacionalidad?

SELECT  MONTH (fecha) as mes ,
	DATENAME (MONTH , fecha) as nombre_mes , 
	SUM(importe_venta) as importe_ventas ,
	COUNT(*) as cant_ventas
		FROM ventas
GROUP BY MONTH(fecha), DATENAME(MONTH, fecha)
ORDER BY mes ASC

--INSIGHT QUERY 3 : Junio es el mes pico con $4,067,967 y 543 transacciones, casi el doble del promedio mensual. 
--Hay un patrón claro: los meses de invierno (junio, julio) y fin de año (octubre, diciembre) concentran las ventas más altas. 
--Tiene sentido para una empresa que vende mates y termos — son productos de consumo invernal. 
--Para LTM, concentrar campañas de marketing en mayo-junio anticipándose al pico y en septiembre antes del repunte de fin de año sería una decisión estratégica basada en datos.



--Query 4 — Margen de ganancia relativo por provincia
--Pregunta: ¿Qué provincia no solo vende más sino que es más rentable en términos relativos?

SELECT  PR.provincia , 
	SUM(V.importe_venta) as venta,
	SUM(V.costo_producto) as costo , 
	ROUND (SUM(V.importe_venta - costo_producto ) /SUM(importe_venta) * 100 , 2) as margen 
		FROM ventas V
INNER JOIN provincia PR ON V.id_provincia = PR.id_provincia 
GROUP BY PR.provincia
ORDER BY margen DESC

--INSIGHT QUERY 4 : Los márgenes son sorprendentemente parejos, todos entre 46% y 50%. 
--Eso dice algo importante: LTM tiene una estructura de costos consistente en todo el país, no hay provincia donde estén perdiendo rentabilidad. 
--Chubut lidera con 49.97% pero la diferencia con Formosa (46.39%) es de apenas 3.5 puntos.
--Lo interesante es cruzar esto con la query 3 de práctica donde Chaco tenía la mayor venta absoluta. 



--Query 5 — Ranking de vendedores por sexo y forma de pago
--Pregunta: ¿Hay diferencia en el ticket promedio entre compradores masculinos y femeninos según el método de pago?

SELECT  LOWER(S.nombre) as sexo,
	FP.forma_pago,
	COUNT(*) as cant_ventas,
	SUM(V.importe_venta) as venta_total,
	ROUND(AVG(V.importe_venta),2) as avg_importe_total
		FROM ventas V 
INNER JOIN sexo S ON V.id_sexo = S.id_sexo 
INNER JOIN formapago FP ON V.id_formapago = FP.id_formapago
GROUP BY S.nombre, FP.forma_pago
ORDER BY avg_importe_total DESC

--INSIGHT QUERY 5 :En tarjeta de crédito, el sexo masculuni gasta $13,652 promedio y el sexo femenino $13,435, prácticamente igual. 
--Pero en efectivo y débito las mujeres tienen más transacciones que los hombres (903 vs 758 en efectivo, 991 vs 551 en débito). 
--Eso significa que las mujeres compran con más frecuencia pero en tickets similares. El método de pago impacta más en el ticket promedio que el género. 
--La tarjeta de crédito duplica el ticket del efectivo tanto en hombres como en mujeres.



--Query 6 — Top 3 productos por provincia

SELECT provincia, producto, importe FROM
	(SELECT PR.provincia,
		LOWER(P.producto) as producto,
		SUM(V.importe_venta) as importe,
		ROW_NUMBER () OVER (
			PARTITION BY PR.provincia
			ORDER BY SUM(importe_venta) DESC
			) AS RN
		FROM ventas V
INNER JOIN provincia PR ON V.id_provincia = PR.id_provincia 
INNER JOIN producto P ON V.id_producto = P.id_producto
GROUP BY PR.provincia , P.producto ) ranked
WHERE RN <= 3
ORDER BY importe DESC

--INSIGHT QUERY 6 : El patrón es consistente en casi todas las provincias: mates y bombillas lideran en todas partes, con térmicos generalmente en tercer lugar. 
--Chaco domina en volumen absoluto por lejos ($5.3M en mates solo), lo que confirma lo demostrado en queries anteriores.
--Lo interesante para el negocio: si los top 3 productos son siempre los mismos en todas las provincias, LTM no necesita estrategias de producto diferenciadas por región. Puede concentrar su catálogo y logística en esos 3 productos core.
