TYPE=VIEW
query=select `e`.`nombre` AS `equipo`,`j`.`nombre` AS `jugador`,count(`g`.`id_gol`) AS `goles` from ((`liga españa`.`goles` `g` join `liga españa`.`jugadores` `j` on(`g`.`id_jugador` = `j`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) group by `e`.`nombre`,`j`.`nombre` order by `e`.`nombre`,count(`g`.`id_gol`) desc
md5=3e1881cd1874cdf2139987d655bdebe6
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756316211925085
create-version=2
source=SELECT \n    e.nombre AS equipo,\n    j.nombre AS jugador,\n    COUNT(g.id_gol) AS goles\nFROM goles g\nJOIN jugadores j ON g.id_jugador = j.id_jugador\nJOIN equipos e ON j.id_equipo = e.id_equipo\nGROUP BY e.nombre, j.nombre\nORDER BY e.nombre, goles DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `e`.`nombre` AS `equipo`,`j`.`nombre` AS `jugador`,count(`g`.`id_gol`) AS `goles` from ((`liga españa`.`goles` `g` join `liga españa`.`jugadores` `j` on(`g`.`id_jugador` = `j`.`id_jugador`)) join `liga españa`.`equipos` `e` on(`j`.`id_equipo` = `e`.`id_equipo`)) group by `e`.`nombre`,`j`.`nombre` order by `e`.`nombre`,count(`g`.`id_gol`) desc
mariadb-version=100432
