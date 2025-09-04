TYPE=VIEW
query=select `e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,sum(case when `t`.`tipo` = \'Amarilla\' then 1 else 0 end) AS `amarillas`,sum(case when `t`.`tipo` = \'Roja\' then 1 else 0 end) AS `rojas`,sum(case when `t`.`tipo` in (\'Amarilla\',\'Roja\') then 1 else 0 end) AS `total_tarjetas` from (((`liga españa`.`equipos` `e` join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) join `liga españa`.`jugadores` `j` on(`j`.`id_equipo` = `e`.`id_equipo`)) left join `liga españa`.`tarjetas` `t` on(`t`.`id_jugador` = `j`.`id_jugador`)) group by `e`.`nombre`,`l`.`nombre` order by sum(case when `t`.`tipo` in (\'Amarilla\',\'Roja\') then 1 else 0 end)
md5=44509e4eec4b734b6aa16ccdeb9bbe17
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756314150110094
create-version=2
source=SELECT \n    e.nombre AS equipo,\n    l.nombre AS liga,\n    SUM(CASE WHEN t.tipo = \'Amarilla\' THEN 1 ELSE 0 END) AS amarillas,\n    SUM(CASE WHEN t.tipo = \'Roja\' THEN 1 ELSE 0 END) AS rojas,\n    SUM(CASE WHEN t.tipo IN (\'Amarilla\',\'Roja\') THEN 1 ELSE 0 END) AS total_tarjetas\nFROM equipos e\nJOIN ligas l ON e.id_liga = l.id_liga\nJOIN jugadores j ON j.id_equipo = e.id_equipo\nLEFT JOIN tarjetas t ON t.id_jugador = j.id_jugador\nGROUP BY e.nombre, l.nombre\nORDER BY total_tarjetas ASC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,sum(case when `t`.`tipo` = \'Amarilla\' then 1 else 0 end) AS `amarillas`,sum(case when `t`.`tipo` = \'Roja\' then 1 else 0 end) AS `rojas`,sum(case when `t`.`tipo` in (\'Amarilla\',\'Roja\') then 1 else 0 end) AS `total_tarjetas` from (((`liga españa`.`equipos` `e` join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`)) join `liga españa`.`jugadores` `j` on(`j`.`id_equipo` = `e`.`id_equipo`)) left join `liga españa`.`tarjetas` `t` on(`t`.`id_jugador` = `j`.`id_jugador`)) group by `e`.`nombre`,`l`.`nombre` order by sum(case when `t`.`tipo` in (\'Amarilla\',\'Roja\') then 1 else 0 end)
mariadb-version=100432
