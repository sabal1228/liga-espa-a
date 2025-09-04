TYPE=VIEW
query=select `p`.`id_partido` AS `id_partido`,`l`.`nombre` AS `liga`,`e_local`.`nombre` AS `local`,`e_visitante`.`nombre` AS `visitante`,`p`.`goles_local` AS `goles_local`,`p`.`goles_visitante` AS `goles_visitante`,`p`.`goles_local` + `p`.`goles_visitante` AS `total_goles` from (((`liga españa`.`partidos` `p` join `liga españa`.`ligas` `l` on(`l`.`id_liga` <> 0)) join `liga españa`.`equipos` `e_local` on(`e_local`.`id_equipo` <> 0)) join `liga españa`.`equipos` `e_visitante` on(`e_visitante`.`id_equipo` <> 0)) where `p`.`goles_local` + `p`.`goles_visitante` >= 3 order by `p`.`goles_local` + `p`.`goles_visitante` desc
md5=9d35d56ef1a90fdc97dbd912b3cc1a0c
updatable=1
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756316295381695
create-version=2
source=SELECT \n    p.id_partido,\n    l.nombre AS liga,\n    e_local.nombre AS local,\n    e_visitante.nombre AS visitante,\n    p.goles_local,\n    p.goles_visitante,\n    (p.goles_local + p.goles_visitante) AS total_goles\nFROM partidos p\nJOIN ligas l ON l.id_liga\nJOIN equipos e_local ON  e_local.id_equipo\nJOIN equipos e_visitante ON  e_visitante.id_equipo\nWHERE (p.goles_local + p.goles_visitante) >= 3\nORDER BY total_goles DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `p`.`id_partido` AS `id_partido`,`l`.`nombre` AS `liga`,`e_local`.`nombre` AS `local`,`e_visitante`.`nombre` AS `visitante`,`p`.`goles_local` AS `goles_local`,`p`.`goles_visitante` AS `goles_visitante`,`p`.`goles_local` + `p`.`goles_visitante` AS `total_goles` from (((`liga españa`.`partidos` `p` join `liga españa`.`ligas` `l` on(`l`.`id_liga` <> 0)) join `liga españa`.`equipos` `e_local` on(`e_local`.`id_equipo` <> 0)) join `liga españa`.`equipos` `e_visitante` on(`e_visitante`.`id_equipo` <> 0)) where `p`.`goles_local` + `p`.`goles_visitante` >= 3 order by `p`.`goles_local` + `p`.`goles_visitante` desc
mariadb-version=100432
