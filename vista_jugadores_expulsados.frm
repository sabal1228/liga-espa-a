TYPE=VIEW
query=select `j`.`nombre` AS `jugador`,`e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,count(`t`.`id_tarjeta`) AS `rojas` from (((`liga españa`.`tarjetas` `t` join `liga españa`.`jugadores` `j` on(`t`.`id_jugador` = `j`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) where `t`.`tipo` = \'Roja\' group by `j`.`nombre`,`e`.`nombre`,`l`.`nombre` order by count(`t`.`id_tarjeta`) desc
md5=2ce861501c6f59ef6d44f3b01b81ea41
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756316637684486
create-version=2
source=SELECT \n    j.nombre AS jugador,\n    e.nombre AS equipo,\n    l.nombre AS liga,\n    COUNT(t.id_tarjeta) AS rojas\nFROM tarjetas t\nJOIN jugadores j ON t.id_jugador = j.id_jugador\nJOIN equipos e ON j.id_equipo = e.id_equipo\nJOIN ligas l ON e.id_liga = l.id_liga\nWHERE t.tipo = \'Roja\'\nGROUP BY j.nombre, e.nombre, l.nombre\nORDER BY rojas DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `j`.`nombre` AS `jugador`,`e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,count(`t`.`id_tarjeta`) AS `rojas` from (((`liga españa`.`tarjetas` `t` join `liga españa`.`jugadores` `j` on(`t`.`id_jugador` = `j`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) where `t`.`tipo` = \'Roja\' group by `j`.`nombre`,`e`.`nombre`,`l`.`nombre` order by count(`t`.`id_tarjeta`) desc
mariadb-version=100432
