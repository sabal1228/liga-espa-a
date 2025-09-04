TYPE=VIEW
query=select `l`.`nombre` AS `liga`,`j`.`nombre` AS `jugador`,`e`.`nombre` AS `equipo`,count(`g`.`id_gol`) AS `goles` from (((`liga españa`.`goles` `g` join `liga españa`.`jugadores` `j` on(`g`.`id_jugador` = `j`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) group by `l`.`nombre`,`j`.`nombre`,`e`.`nombre` order by `l`.`nombre`,count(`g`.`id_gol`) desc
md5=14427f25cc2ae0f1ddcbe049927dd2fc
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756313683494273
create-version=2
source=SELECT \n    l.nombre AS liga,\n    j.nombre AS jugador,\n    e.nombre AS equipo,\n    COUNT(g.id_gol) AS goles\nFROM goles g\nJOIN jugadores j ON g.id_jugador = j.id_jugador\nJOIN equipos e ON j.id_equipo = e.id_equipo\nJOIN ligas l ON e.id_liga = l.id_liga\nGROUP BY l.nombre, j.nombre, e.nombre\nORDER BY l.nombre, goles DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `l`.`nombre` AS `liga`,`j`.`nombre` AS `jugador`,`e`.`nombre` AS `equipo`,count(`g`.`id_gol`) AS `goles` from (((`liga españa`.`goles` `g` join `liga españa`.`jugadores` `j` on(`g`.`id_jugador` = `j`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) group by `l`.`nombre`,`j`.`nombre`,`e`.`nombre` order by `l`.`nombre`,count(`g`.`id_gol`) desc
mariadb-version=100432
