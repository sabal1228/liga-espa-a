TYPE=VIEW
query=select `a`.`nombre` AS `arbitro`,count(`ap`.`id_partido`) AS `partidos_dirigidos` from (`liga españa`.`arbitros` `a` join `liga españa`.`arbitros_partido` `ap` on(`a`.`id_arbitro` = `ap`.`id_arbitro`)) group by `a`.`nombre` order by count(`ap`.`id_partido`) desc
md5=e58705d746e1605c9d8d21869e0bcc33
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756315880522037
create-version=2
source=SELECT \n    a.nombre AS arbitro,\n    COUNT(ap.id_partido) AS partidos_dirigidos\nFROM arbitros a\nJOIN arbitros_partido ap ON a.id_arbitro = ap.id_arbitro\nGROUP BY a.nombre\nORDER BY partidos_dirigidos DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `a`.`nombre` AS `arbitro`,count(`ap`.`id_partido`) AS `partidos_dirigidos` from (`liga españa`.`arbitros` `a` join `liga españa`.`arbitros_partido` `ap` on(`a`.`id_arbitro` = `ap`.`id_arbitro`)) group by `a`.`nombre` order by count(`ap`.`id_partido`) desc
mariadb-version=100432
