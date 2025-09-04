TYPE=VIEW
query=select `l`.`id_liga` AS `id_liga`,`l`.`nombre` AS `nombre`,`l`.`pais` AS `pais`,`l`.`temporada` AS `temporada`,`l`.`fecha_inicio` AS `fecha_inicio`,`l`.`fecha_fin` AS `fecha_fin`,to_days(`l`.`fecha_fin`) - to_days(`l`.`fecha_inicio`) AS `duracion_dias`,count(`e`.`id_equipo`) AS `total_equipos` from (`liga españa`.`ligas` `l` left join `liga españa`.`equipos` `e` on(`l`.`id_liga` = `e`.`id_liga`)) group by `l`.`id_liga`,`l`.`nombre`,`l`.`pais`,`l`.`temporada`,`l`.`fecha_inicio`,`l`.`fecha_fin`
md5=a85f3608296c1d1757e0c590e43650b3
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756256295804792
create-version=2
source=SELECT \n    l.id_liga,\n    l.nombre,\n    l.pais,\n    l.temporada,\n    l.fecha_inicio,\n    l.fecha_fin,\n    DATEDIFF(l.fecha_fin, l.fecha_inicio) AS duracion_dias,\n    COUNT(e.id_equipo) AS total_equipos\nFROM ligas l\nLEFT JOIN equipos e ON l.id_liga = e.id_liga\nGROUP BY \n    l.id_liga,\n    l.nombre,\n    l.pais,\n    l.temporada,\n    l.fecha_inicio,\n    l.fecha_fin
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `l`.`id_liga` AS `id_liga`,`l`.`nombre` AS `nombre`,`l`.`pais` AS `pais`,`l`.`temporada` AS `temporada`,`l`.`fecha_inicio` AS `fecha_inicio`,`l`.`fecha_fin` AS `fecha_fin`,to_days(`l`.`fecha_fin`) - to_days(`l`.`fecha_inicio`) AS `duracion_dias`,count(`e`.`id_equipo`) AS `total_equipos` from (`liga españa`.`ligas` `l` left join `liga españa`.`equipos` `e` on(`l`.`id_liga` = `e`.`id_liga`)) group by `l`.`id_liga`,`l`.`nombre`,`l`.`pais`,`l`.`temporada`,`l`.`fecha_inicio`,`l`.`fecha_fin`
mariadb-version=100432
