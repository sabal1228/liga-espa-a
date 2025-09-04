TYPE=VIEW
query=select `j`.`nombre` AS `jugador`,`e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,count(`g`.`id_gol`) AS `total_goles` from (((`liga españa`.`goles` `g` join `liga españa`.`jugadores` `j` on(`g`.`id_jugador` = `j`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) group by `j`.`nombre`,`e`.`nombre`,`l`.`nombre` order by count(`g`.`id_gol`) desc limit 10
md5=fafe252aea72094e31bba0b92d523ae8
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756314129228864
create-version=2
source=SELECT \n    j.nombre AS jugador,\n    e.nombre AS equipo,\n    l.nombre AS liga,\n    COUNT(g.id_gol) AS total_goles\nFROM goles g\nJOIN jugadores j ON g.id_jugador = j.id_jugador\nJOIN equipos e ON j.id_equipo = e.id_equipo\nJOIN ligas l ON e.id_liga = l.id_liga\nGROUP BY j.nombre, e.nombre, l.nombre\nORDER BY total_goles DESC\nLIMIT 10
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `j`.`nombre` AS `jugador`,`e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,count(`g`.`id_gol`) AS `total_goles` from (((`liga españa`.`goles` `g` join `liga españa`.`jugadores` `j` on(`g`.`id_jugador` = `j`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) group by `j`.`nombre`,`e`.`nombre`,`l`.`nombre` order by count(`g`.`id_gol`) desc limit 10
mariadb-version=100432
