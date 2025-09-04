TYPE=VIEW
query=select `j`.`id_jugador` AS `id_jugador`,`j`.`nombre` AS `nombre`,`j`.`posicion` AS `posicion`,`e`.`nombre` AS `equipo`,count(case when `t`.`tipo` = \'Amarilla\' then 1 end) AS `total_amarillas`,count(case when `t`.`tipo` = \'Roja\' then 1 end) AS `total_rojas` from ((`liga españa`.`jugadores` `j` left join `liga españa`.`tarjetas` `t` on(`j`.`id_jugador` = `t`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) group by `j`.`id_jugador`,`j`.`nombre`,`j`.`posicion`,`e`.`nombre`
md5=5aa519a340f88a8cdee766135f289d64
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756264520290430
create-version=2
source=SELECT \n    j.id_jugador,\n    j.nombre,\n    j.posicion,\n    e.nombre AS equipo,\n    COUNT(CASE WHEN t.tipo = \'Amarilla\' THEN 1 END) AS total_amarillas,\n    COUNT(CASE WHEN t.tipo = \'Roja\' THEN 1 END) AS total_rojas\nFROM jugadores j\nLEFT JOIN tarjetas t ON j.id_jugador = t.id_jugador\nJOIN equipos e ON j.id_equipo = e.id_equipo\nGROUP BY j.id_jugador, j.nombre, j.posicion, e.nombre
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `j`.`id_jugador` AS `id_jugador`,`j`.`nombre` AS `nombre`,`j`.`posicion` AS `posicion`,`e`.`nombre` AS `equipo`,count(case when `t`.`tipo` = \'Amarilla\' then 1 end) AS `total_amarillas`,count(case when `t`.`tipo` = \'Roja\' then 1 end) AS `total_rojas` from ((`liga españa`.`jugadores` `j` left join `liga españa`.`tarjetas` `t` on(`j`.`id_jugador` = `t`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) group by `j`.`id_jugador`,`j`.`nombre`,`j`.`posicion`,`e`.`nombre`
mariadb-version=100432
