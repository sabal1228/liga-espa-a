TYPE=VIEW
query=select `e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,`c`.`puntos` AS `puntos`,`c`.`diferencia_goles` AS `diferencia_goles` from ((`liga españa`.`clasificacion` `c` join `liga españa`.`equipos` `e` on(`c`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`c`.`id_liga` = `l`.`id_liga`)) order by `c`.`puntos` desc,`c`.`diferencia_goles` desc
md5=e265feeb78bb15bd05f8cb82d885cc68
updatable=1
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756266051265912
create-version=2
source=SELECT \n    e.nombre AS equipo,\n    l.nombre AS liga,\n    c.puntos,\n    c.diferencia_goles\nFROM clasificacion c\nJOIN equipos e ON c.id_equipo = e.id_equipo\nJOIN ligas l ON c.id_liga = l.id_liga\nORDER BY c.puntos DESC, c.diferencia_goles DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,`c`.`puntos` AS `puntos`,`c`.`diferencia_goles` AS `diferencia_goles` from ((`liga españa`.`clasificacion` `c` join `liga españa`.`equipos` `e` on(`c`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`c`.`id_liga` = `l`.`id_liga`)) order by `c`.`puntos` desc,`c`.`diferencia_goles` desc
mariadb-version=100432
