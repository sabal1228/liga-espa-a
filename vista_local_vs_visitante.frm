TYPE=VIEW
query=select `e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,sum(case when `e`.`id_equipo` then `p`.`goles_local` else 0 end) AS `goles_local`,sum(case when `e`.`id_equipo` then `p`.`goles_visitante` else 0 end) AS `goles_visitante`,sum(case when `e`.`id_equipo` then `p`.`goles_visitante` else 0 end) AS `goles_recibidos_local`,sum(case when `e`.`id_equipo` then `p`.`goles_local` else 0 end) AS `goles_recibidos_visitante` from ((`liga españa`.`equipos` `e` join `liga españa`.`ligas` `l` on(`l`.`id_liga` <> 0)) join `liga españa`.`partidos` `p` on(`e`.`id_equipo` <> 0 or `e`.`id_equipo` <> 0)) group by `e`.`nombre`,`l`.`nombre`
md5=fb7c8c896979bda7362f67d34eb5bffd
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756315856447423
create-version=2
source=SELECT \n    e.nombre AS equipo,\n    l.nombre AS liga,\n    SUM(CASE WHEN e.id_equipo THEN p.goles_local ELSE 0 END) AS goles_local,\n    SUM(CASE WHEN e.id_equipo THEN p.goles_visitante ELSE 0 END) AS goles_visitante,\n    SUM(CASE WHEN e.id_equipo THEN p.goles_visitante ELSE 0 END) AS goles_recibidos_local,\n    SUM(CASE WHEN e.id_equipo THEN p.goles_local ELSE 0 END) AS goles_recibidos_visitante\nFROM equipos e\nJOIN ligas l ON l.id_liga\nJOIN partidos p ON ( e.id_equipo OR  e.id_equipo)\nGROUP BY e.nombre, l.nombre
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `e`.`nombre` AS `equipo`,`l`.`nombre` AS `liga`,sum(case when `e`.`id_equipo` then `p`.`goles_local` else 0 end) AS `goles_local`,sum(case when `e`.`id_equipo` then `p`.`goles_visitante` else 0 end) AS `goles_visitante`,sum(case when `e`.`id_equipo` then `p`.`goles_visitante` else 0 end) AS `goles_recibidos_local`,sum(case when `e`.`id_equipo` then `p`.`goles_local` else 0 end) AS `goles_recibidos_visitante` from ((`liga españa`.`equipos` `e` join `liga españa`.`ligas` `l` on(`l`.`id_liga` <> 0)) join `liga españa`.`partidos` `p` on(`e`.`id_equipo` <> 0 or `e`.`id_equipo` <> 0)) group by `e`.`nombre`,`l`.`nombre`
mariadb-version=100432
