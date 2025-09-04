TYPE=VIEW
query=select `p`.`id_partido` AS `id_partido`,`l`.`nombre` AS `liga`,`e_local`.`nombre` AS `local`,`e_visitante`.`nombre` AS `visitante`,`p`.`fecha_hora` AS `fecha_hora`,`p`.`estadio` AS `estadio`,`p`.`estado` AS `estado` from (((`liga españa`.`partidos` `p` join `liga españa`.`ligas` `l` on(`l`.`id_liga` <> 0)) join `liga españa`.`equipos` `e_local` on(`e_local`.`id_equipo` <> 0)) join `liga españa`.`equipos` `e_visitante` on(`e_visitante`.`id_equipo` <> 0)) where `p`.`estado` = \'Pendiente\' order by `p`.`fecha_hora`
md5=28e2f23d65b124f661674af7ab278a4d
updatable=1
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756315623807032
create-version=2
source=SELECT \n    p.id_partido,\n    l.nombre AS liga,\n    e_local.nombre AS local,\n    e_visitante.nombre AS visitante,\n    p.fecha_hora,\n    p.estadio,\n    p.estado\nFROM partidos p\nJOIN ligas l ON  l.id_liga\nJOIN equipos e_local ON  e_local.id_equipo\nJOIN equipos e_visitante ON e_visitante.id_equipo\nWHERE p.estado = \'Pendiente\'\nORDER BY p.fecha_hora ASC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `p`.`id_partido` AS `id_partido`,`l`.`nombre` AS `liga`,`e_local`.`nombre` AS `local`,`e_visitante`.`nombre` AS `visitante`,`p`.`fecha_hora` AS `fecha_hora`,`p`.`estadio` AS `estadio`,`p`.`estado` AS `estado` from (((`liga españa`.`partidos` `p` join `liga españa`.`ligas` `l` on(`l`.`id_liga` <> 0)) join `liga españa`.`equipos` `e_local` on(`e_local`.`id_equipo` <> 0)) join `liga españa`.`equipos` `e_visitante` on(`e_visitante`.`id_equipo` <> 0)) where `p`.`estado` = \'Pendiente\' order by `p`.`fecha_hora`
mariadb-version=100432
