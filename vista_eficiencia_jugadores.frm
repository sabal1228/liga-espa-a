TYPE=VIEW
query=select `j`.`nombre` AS `jugador`,`e`.`nombre` AS `equipo`,count(distinct `g`.`id_gol`) AS `goles`,count(distinct `p`.`id_partido`) AS `partidos_jugados`,round(count(distinct `g`.`id_gol`) / count(distinct `p`.`id_partido`),2) AS `goles_por_partido` from (((`liga españa`.`jugadores` `j` join `liga españa`.`equipos` `e` on(`e`.`id_equipo` <> 0)) join `liga españa`.`partidos` `p` on(`e`.`id_equipo` <> 0 or `e`.`id_equipo` <> 0)) left join `liga españa`.`goles` `g` on(`j`.`id_jugador` <> 0)) group by `j`.`nombre`,`e`.`nombre`
md5=565e46b9affa9b7eaebc377e314bac0b
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756316093848548
create-version=2
source=SELECT \n    j.nombre AS jugador,\n    e.nombre AS equipo,\n    COUNT(DISTINCT g.id_gol) AS goles,\n    COUNT(DISTINCT p.id_partido) AS partidos_jugados,\n    ROUND(COUNT(DISTINCT g.id_gol) / COUNT(DISTINCT p.id_partido), 2) AS goles_por_partido\nFROM jugadores j\nJOIN equipos e ON  e.id_equipo\nJOIN partidos p ON ( e.id_equipo OR  e.id_equipo)\nLEFT JOIN goles g ON j.id_jugador\nGROUP BY j.nombre, e.nombre
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `j`.`nombre` AS `jugador`,`e`.`nombre` AS `equipo`,count(distinct `g`.`id_gol`) AS `goles`,count(distinct `p`.`id_partido`) AS `partidos_jugados`,round(count(distinct `g`.`id_gol`) / count(distinct `p`.`id_partido`),2) AS `goles_por_partido` from (((`liga españa`.`jugadores` `j` join `liga españa`.`equipos` `e` on(`e`.`id_equipo` <> 0)) join `liga españa`.`partidos` `p` on(`e`.`id_equipo` <> 0 or `e`.`id_equipo` <> 0)) left join `liga españa`.`goles` `g` on(`j`.`id_jugador` <> 0)) group by `j`.`nombre`,`e`.`nombre`
mariadb-version=100432
