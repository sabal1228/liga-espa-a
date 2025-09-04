TYPE=VIEW
query=select `e`.`id_equipo` AS `id_equipo`,`e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,`c`.`partidos_jugados` AS `partidos_jugados`,`c`.`partidos_ganados` AS `partidos_ganados`,`c`.`partidos_empatados` AS `partidos_empatados`,`c`.`partidos_perdidos` AS `partidos_perdidos`,`c`.`puntos` AS `puntos`,count(distinct `g`.`id_gol`) AS `goles_marcados`,count(distinct `t`.`id_tarjeta`) AS `tarjetas_totales` from (((((`liga españa`.`equipos` `e` join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) left join `liga españa`.`clasificacion` `c` on(`e`.`id_equipo` = `c`.`id_equipo`)) left join `liga españa`.`jugadores` `j` on(`j`.`id_equipo` = `e`.`id_equipo`)) left join `liga españa`.`goles` `g` on(`g`.`id_jugador` = `j`.`id_jugador`)) left join `liga españa`.`tarjetas` `t` on(`t`.`id_jugador` = `j`.`id_jugador`)) group by `e`.`id_equipo`,`e`.`nombre`,`l`.`nombre`,`c`.`partidos_jugados`,`c`.`partidos_ganados`,`c`.`partidos_empatados`,`c`.`partidos_perdidos`,`c`.`puntos`
md5=1fba8776e7e632f697d67ab19c81e186
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756314039295138
create-version=2
source=SELECT \n    e.id_equipo,\n    e.nombre AS equipo,\n    l.nombre AS liga,\n    c.partidos_jugados,\n    c.partidos_ganados,\n    c.partidos_empatados,\n    c.partidos_perdidos,\n    c.puntos,\n    COUNT(DISTINCT g.id_gol) AS goles_marcados,\n    COUNT(DISTINCT t.id_tarjeta) AS tarjetas_totales\nFROM equipos e\nJOIN ligas l ON e.id_liga = l.id_liga\nLEFT JOIN clasificacion c ON e.id_equipo = c.id_equipo\nLEFT JOIN jugadores j ON j.id_equipo = e.id_equipo\nLEFT JOIN goles g ON g.id_jugador = j.id_jugador\nLEFT JOIN tarjetas t ON t.id_jugador = j.id_jugador\nGROUP BY e.id_equipo, e.nombre, l.nombre, c.partidos_jugados, c.partidos_ganados, c.partidos_empatados, c.partidos_perdidos, c.puntos
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `e`.`id_equipo` AS `id_equipo`,`e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,`c`.`partidos_jugados` AS `partidos_jugados`,`c`.`partidos_ganados` AS `partidos_ganados`,`c`.`partidos_empatados` AS `partidos_empatados`,`c`.`partidos_perdidos` AS `partidos_perdidos`,`c`.`puntos` AS `puntos`,count(distinct `g`.`id_gol`) AS `goles_marcados`,count(distinct `t`.`id_tarjeta`) AS `tarjetas_totales` from (((((`liga españa`.`equipos` `e` join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) left join `liga españa`.`clasificacion` `c` on(`e`.`id_equipo` = `c`.`id_equipo`)) left join `liga españa`.`jugadores` `j` on(`j`.`id_equipo` = `e`.`id_equipo`)) left join `liga españa`.`goles` `g` on(`g`.`id_jugador` = `j`.`id_jugador`)) left join `liga españa`.`tarjetas` `t` on(`t`.`id_jugador` = `j`.`id_jugador`)) group by `e`.`id_equipo`,`e`.`nombre`,`l`.`nombre`,`c`.`partidos_jugados`,`c`.`partidos_ganados`,`c`.`partidos_empatados`,`c`.`partidos_perdidos`,`c`.`puntos`
mariadb-version=100432
