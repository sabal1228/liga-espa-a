TYPE=VIEW
query=select `e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,sum(`c`.`puntos`) AS `puntos_totales`,sum(`c`.`partidos_ganados`) AS `victorias_totales`,sum(`c`.`partidos_empatados`) AS `empates_totales`,sum(`c`.`partidos_perdidos`) AS `derrotas_totales` from ((`liga españa`.`clasificacion` `c` join `liga españa`.`equipos` `e` on(`e`.`id_equipo` <> 0)) join `liga españa`.`ligas` `l` on(`l`.`id_liga` <> 0)) group by `e`.`nombre`,`l`.`nombre` order by sum(`c`.`puntos`) desc
md5=892a8f9cfcb1b2b574d5fa06c4cee977
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756316488274465
create-version=2
source=SELECT \n    e.nombre AS equipo,\n    l.nombre AS liga,\n    SUM(c.puntos) AS puntos_totales,\n    SUM(c.partidos_ganados) AS victorias_totales,\n    SUM(c.partidos_empatados) AS empates_totales,\n    SUM(c.partidos_perdidos) AS derrotas_totales\nFROM clasificacion c\nJOIN equipos e ON  e.id_equipo\nJOIN ligas l ON l.id_liga\nGROUP BY e.nombre, l.nombre\nORDER BY puntos_totales DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,sum(`c`.`puntos`) AS `puntos_totales`,sum(`c`.`partidos_ganados`) AS `victorias_totales`,sum(`c`.`partidos_empatados`) AS `empates_totales`,sum(`c`.`partidos_perdidos`) AS `derrotas_totales` from ((`liga españa`.`clasificacion` `c` join `liga españa`.`equipos` `e` on(`e`.`id_equipo` <> 0)) join `liga españa`.`ligas` `l` on(`l`.`id_liga` <> 0)) group by `e`.`nombre`,`l`.`nombre` order by sum(`c`.`puntos`) desc
mariadb-version=100432
