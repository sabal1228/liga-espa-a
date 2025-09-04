TYPE=VIEW
query=select `p`.`id_partido` AS `id_partido`,`p`.`fecha_hora` AS `fecha_hora`,`p`.`estadio` AS `estadio`,`e1`.`nombre` AS `equipo_local`,`e2`.`nombre` AS `equipo_visitante`,`p`.`goles_local` AS `goles_local`,`p`.`goles_visitante` AS `goles_visitante`,`a`.`nombre` AS `arbitro`,`a`.`nacionalidad` AS `pais_arbitro`,`p`.`estado` AS `estado` from ((((`liga españa`.`partidos` `p` join `liga españa`.`equipos` `e1` on(`p`.`id_equipo_local` = `e1`.`id_equipo`)) join `liga españa`.`equipos` `e2` on(`p`.`id_equipo_visitante` = `e2`.`id_equipo`)) join `liga españa`.`arbitros_partido` `ap` on(`p`.`id_partido` = `ap`.`id_partido`)) join `liga españa`.`arbitros` `a` on(`ap`.`id_arbitro` = `a`.`id_arbitro`))
md5=b4344d3443bb81ea56ef90f0850ce293
updatable=1
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756264470721409
create-version=2
source=SELECT \n    p.id_partido,\n    p.fecha_hora,\n    p.estadio,\n    e1.nombre AS equipo_local,\n    e2.nombre AS equipo_visitante,\n    p.goles_local,\n    p.goles_visitante,\n    a.nombre AS arbitro,\n    a.nacionalidad AS pais_arbitro,\n    p.estado\nFROM partidos p\nJOIN equipos e1 ON p.id_equipo_local = e1.id_equipo\nJOIN equipos e2 ON p.id_equipo_visitante = e2.id_equipo\nJOIN arbitros_partido ap ON p.id_partido = ap.id_partido\nJOIN arbitros a ON ap.id_arbitro = a.id_arbitro
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `p`.`id_partido` AS `id_partido`,`p`.`fecha_hora` AS `fecha_hora`,`p`.`estadio` AS `estadio`,`e1`.`nombre` AS `equipo_local`,`e2`.`nombre` AS `equipo_visitante`,`p`.`goles_local` AS `goles_local`,`p`.`goles_visitante` AS `goles_visitante`,`a`.`nombre` AS `arbitro`,`a`.`nacionalidad` AS `pais_arbitro`,`p`.`estado` AS `estado` from ((((`liga españa`.`partidos` `p` join `liga españa`.`equipos` `e1` on(`p`.`id_equipo_local` = `e1`.`id_equipo`)) join `liga españa`.`equipos` `e2` on(`p`.`id_equipo_visitante` = `e2`.`id_equipo`)) join `liga españa`.`arbitros_partido` `ap` on(`p`.`id_partido` = `ap`.`id_partido`)) join `liga españa`.`arbitros` `a` on(`ap`.`id_arbitro` = `a`.`id_arbitro`))
mariadb-version=100432
