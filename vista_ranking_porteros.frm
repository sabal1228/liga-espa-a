TYPE=VIEW
query=select `j`.`nombre` AS `portero`,`e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,count(`g`.`id_gol`) AS `goles_recibidos` from (((`liga españa`.`jugadores` `j` join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) left join `liga españa`.`goles` `g` on(`g`.`id_jugador` = `j`.`id_jugador`)) where `j`.`posicion` = \'Portero\' group by `j`.`nombre`,`e`.`nombre`,`l`.`nombre` order by count(`g`.`id_gol`)
md5=8bf52a78e35495526cbf3967bd50b66e
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756314754881059
create-version=2
source=SELECT \n    j.nombre AS portero,\n    e.nombre AS equipo,\n    l.nombre AS liga,\n    COUNT(g.id_gol) AS goles_recibidos\nFROM jugadores j\nJOIN equipos e ON j.id_equipo = e.id_equipo\nJOIN ligas l ON e.id_liga = l.id_liga\nLEFT JOIN goles g ON g.id_jugador = j.id_jugador\nWHERE j.posicion = \'Portero\'\nGROUP BY j.nombre, e.nombre, l.nombre\nORDER BY goles_recibidos ASC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `j`.`nombre` AS `portero`,`e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,count(`g`.`id_gol`) AS `goles_recibidos` from (((`liga españa`.`jugadores` `j` join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) left join `liga españa`.`goles` `g` on(`g`.`id_jugador` = `j`.`id_jugador`)) where `j`.`posicion` = \'Portero\' group by `j`.`nombre`,`e`.`nombre`,`l`.`nombre` order by count(`g`.`id_gol`)
mariadb-version=100432
