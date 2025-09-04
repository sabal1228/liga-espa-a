TYPE=VIEW
query=select `e`.`id_equipo` AS `id_equipo`,`e`.`nombre` AS `equipo`,`e`.`ciudad` AS `ciudad`,`e`.`estadio` AS `estadio`,`l`.`nombre` AS `liga` from (`liga españa`.`equipos` `e` join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`))
md5=2282f5a319a8ea1414b443a5954cfa7b
updatable=1
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756265807730907
create-version=2
source=SELECT \n    e.id_equipo,\n    e.nombre AS equipo,\n    e.ciudad,\n    e.estadio,\n    l.nombre AS liga\nFROM equipos e\nJOIN ligas l ON e.id_liga = l.id_liga
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `e`.`id_equipo` AS `id_equipo`,`e`.`nombre` AS `equipo`,`e`.`ciudad` AS `ciudad`,`e`.`estadio` AS `estadio`,`l`.`nombre` AS `liga` from (`liga españa`.`equipos` `e` join `liga españa`.`ligas` `l` on(`e`.`id_liga` = `l`.`id_liga`))
mariadb-version=100432
