TYPE=VIEW
query=select `e`.`nombre` AS `equipo`,group_concat(case when `e`.`id_equipo` <> 0 and `p`.`goles_local` > `p`.`goles_visitante` or `e`.`id_equipo` <> 0 and `p`.`goles_visitante` > `p`.`goles_local` then \'V\' when `p`.`goles_local` = `p`.`goles_visitante` then \'E\' else \'D\' end order by `p`.`fecha_hora` DESC separator \',\' limit 5) AS `ultimos_5` from (`liga españa`.`equipos` `e` join `liga españa`.`partidos` `p` on(`e`.`id_equipo` <> 0 or `e`.`id_equipo` <> 0)) where `p`.`estado` = \'Finalizado\' group by `e`.`nombre`
md5=4f8cc906c62b9a6c40b3ffac47867a21
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=2
with_check_option=0
timestamp=0001756315971572292
create-version=2
source=SELECT \n    e.nombre AS equipo,\n    GROUP_CONCAT(\n        CASE \n            WHEN (e.id_equipo AND p.goles_local > p.goles_visitante) \n              OR (e.id_equipo AND p.goles_visitante > p.goles_local) \n            THEN \'V\'\n            WHEN p.goles_local = p.goles_visitante THEN \'E\'\n            ELSE \'D\'\n        END\n        ORDER BY p.fecha_hora DESC\n        LIMIT 5\n    ) AS ultimos_5\nFROM equipos e\nJOIN partidos p ON ( e.id_equipo OR e.id_equipo)\nWHERE p.estado = \'Finalizado\'\nGROUP BY e.nombre
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_unicode_ci
view_body_utf8=select `e`.`nombre` AS `equipo`,group_concat(case when `e`.`id_equipo` <> 0 and `p`.`goles_local` > `p`.`goles_visitante` or `e`.`id_equipo` <> 0 and `p`.`goles_visitante` > `p`.`goles_local` then \'V\' when `p`.`goles_local` = `p`.`goles_visitante` then \'E\' else \'D\' end order by `p`.`fecha_hora` DESC separator \',\' limit 5) AS `ultimos_5` from (`liga españa`.`equipos` `e` join `liga españa`.`partidos` `p` on(`e`.`id_equipo` <> 0 or `e`.`id_equipo` <> 0)) where `p`.`estado` = \'Finalizado\' group by `e`.`nombre`
mariadb-version=100432
