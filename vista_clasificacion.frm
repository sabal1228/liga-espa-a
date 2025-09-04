TYPE=VIEW
query=select `l`.`nombre` AS `liga`,`e`.`nombre` AS `equipo`,`c`.`puntos` AS `puntos`,`c`.`partidos_jugados` AS `partidos_jugados`,`c`.`partidos_ganados` AS `partidos_ganados`,`c`.`partidos_empatados` AS `partidos_empatados`,`c`.`partidos_perdidos` AS `partidos_perdidos` from ((`liga españa`.`clasificacion` `c` join `liga españa`.`equipos` `e` on(`c`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`c`.`id_liga` = `l`.`id_liga`)) order by `l`.`nombre`,`c`.`puntos` desc
md5=fbcf47014e0ea326ca6a30a95ffd6ee0
updatable=1
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756312588476258
create-version=2
source=SELECT \n    l.nombre AS liga,\n    e.nombre AS equipo,\n    c.puntos,\n    c.partidos_jugados,\n    c.partidos_ganados,\n    c.partidos_empatados,\n    c.partidos_perdidos\nFROM clasificacion c\nJOIN equipos e ON c.id_equipo = e.id_equipo\nJOIN ligas l ON c.id_liga = l.id_liga\nORDER BY l.nombre, c.puntos DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `l`.`nombre` AS `liga`,`e`.`nombre` AS `equipo`,`c`.`puntos` AS `puntos`,`c`.`partidos_jugados` AS `partidos_jugados`,`c`.`partidos_ganados` AS `partidos_ganados`,`c`.`partidos_empatados` AS `partidos_empatados`,`c`.`partidos_perdidos` AS `partidos_perdidos` from ((`liga españa`.`clasificacion` `c` join `liga españa`.`equipos` `e` on(`c`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`c`.`id_liga` = `l`.`id_liga`)) order by `l`.`nombre`,`c`.`puntos` desc
mariadb-version=100432
