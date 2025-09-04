TYPE=VIEW
query=select `l`.`nombre` AS `liga`,count(`p`.`id_partido`) AS `total_partidos`,sum(`p`.`goles_local` + `p`.`goles_visitante`) AS `total_goles`,round(avg(`p`.`goles_local` + `p`.`goles_visitante`),2) AS `promedio_goles` from (`liga españa`.`partidos` `p` join `liga españa`.`ligas` `l` on(`p`.`id_liga` = `l`.`id_liga`)) where `p`.`estado` = \'Finalizado\' group by `l`.`nombre`
md5=eddc56c63eb634cc66650b50625da615
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756315658306993
create-version=2
source=SELECT \n    l.nombre AS liga,\n    COUNT(p.id_partido) AS total_partidos,\n    SUM(p.goles_local + p.goles_visitante) AS total_goles,\n    ROUND(AVG(p.goles_local + p.goles_visitante), 2) AS promedio_goles\nFROM partidos p\nJOIN ligas l ON p.id_liga = l.id_liga\nWHERE p.estado = \'Finalizado\'\nGROUP BY l.nombre
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `l`.`nombre` AS `liga`,count(`p`.`id_partido`) AS `total_partidos`,sum(`p`.`goles_local` + `p`.`goles_visitante`) AS `total_goles`,round(avg(`p`.`goles_local` + `p`.`goles_visitante`),2) AS `promedio_goles` from (`liga españa`.`partidos` `p` join `liga españa`.`ligas` `l` on(`p`.`id_liga` = `l`.`id_liga`)) where `p`.`estado` = \'Finalizado\' group by `l`.`nombre`
mariadb-version=100432
