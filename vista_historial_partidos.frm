TYPE=VIEW
query=select `p`.`id_partido` AS `id_partido`,`l`.`nombre` AS `liga`,`e_local`.`nombre` AS `local`,`e_visitante`.`nombre` AS `visitante`,`p`.`fecha_hora` AS `fecha_hora`,`p`.`estadio` AS `estadio`,`p`.`goles_local` AS `goles_local`,`p`.`goles_visitante` AS `goles_visitante`,case when `p`.`goles_local` > `p`.`goles_visitante` then `e_local`.`nombre` when `p`.`goles_visitante` > `p`.`goles_local` then `e_visitante`.`nombre` else \'Empate\' end AS `resultado` from (((`liga españa`.`partidos` `p` join `liga españa`.`ligas` `l` on(`p`.`id_liga` = `l`.`id_liga`)) join `liga españa`.`equipos` `e_local` on(`e_local`.`id_equipo` <> 0)) join `liga españa`.`equipos` `e_visitante` on(`e_visitante`.`id_equipo` <> 0))
md5=5cdb3618878009107cf315ae430b8158
updatable=1
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756315088334789
create-version=2
source=SELECT \n    p.id_partido,\n    l.nombre AS liga,\n    e_local.nombre AS local,\n    e_visitante.nombre AS visitante,\n    p.fecha_hora,\n    p.estadio,\n    p.goles_local,\n    p.goles_visitante,\n    CASE \n        WHEN p.goles_local > p.goles_visitante THEN e_local.nombre\n        WHEN p.goles_visitante > p.goles_local THEN e_visitante.nombre\n        ELSE \'Empate\'\n    END AS resultado\nFROM partidos p\nJOIN ligas l ON p.id_liga = l.id_liga\nJOIN equipos e_local ON e_local.id_equipo\nJOIN equipos e_visitante ON e_visitante.id_equipo
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `p`.`id_partido` AS `id_partido`,`l`.`nombre` AS `liga`,`e_local`.`nombre` AS `local`,`e_visitante`.`nombre` AS `visitante`,`p`.`fecha_hora` AS `fecha_hora`,`p`.`estadio` AS `estadio`,`p`.`goles_local` AS `goles_local`,`p`.`goles_visitante` AS `goles_visitante`,case when `p`.`goles_local` > `p`.`goles_visitante` then `e_local`.`nombre` when `p`.`goles_visitante` > `p`.`goles_local` then `e_visitante`.`nombre` else \'Empate\' end AS `resultado` from (((`liga españa`.`partidos` `p` join `liga españa`.`ligas` `l` on(`p`.`id_liga` = `l`.`id_liga`)) join `liga españa`.`equipos` `e_local` on(`e_local`.`id_equipo` <> 0)) join `liga españa`.`equipos` `e_visitante` on(`e_visitante`.`id_equipo` <> 0))
mariadb-version=100432
