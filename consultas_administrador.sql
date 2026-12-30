-- =====================================================================
-- MariaDB para el administrador (ERP_07 · MF1214_3) · Chuleta de órdenes
-- Pedalea, S.L. · Dolibarr con DoliWamp
-- =====================================================================
--
-- No es un script para lanzar entero: copia la orden que necesites y
-- pégala en mysql.exe. Cada bloque dice con qué usuario se teclea.
--
-- Conectarse (en el Símbolo del sistema, slide 7):
--   cd C:\dolibarr\bin\mariadb\mariadb11.4.9\bin
--   mysql.exe -u dolibarrmysql -p dolibarr      (para trabajar con Dolibarr)
--   mysql.exe -u root -p                        (para administrar)
-- Cada orden termina en ;  ·  Para salir: exit
--
-- Si sale un código de error que no conoces, la lista oficial (en inglés):
--   https://mariadb.com/docs/server/reference/error-codes/mariadb-error-code-reference
--
-- Los tres de acceso (slide 22):
--   1045  Usuario o contraseña incorrectos
--   1044  Entra, pero esa base de datos no es suya
--   1142  Puede usar la base, pero no esa orden
-- Y los de conexión:
--   1040  Too many connections: todas las conexiones ocupadas (slide 29)
--   2002 / 2003  Can't connect: no hay servidor escuchando (servicio parado)


-- ---------------------------------------------------------------------
-- 1 · LAS PRIMERAS PREGUNTAS  (como dolibarrmysql · slides 9 y 20)
-- ---------------------------------------------------------------------
SELECT VERSION();                       -- qué MariaDB tienes
SHOW GRANTS;                            -- qué permisos tiene el usuario con el que has entrado
SHOW TABLES LIKE 'llx_societe%';        -- las tablas de Dolibarr empiezan por llx_
SELECT COUNT(*) FROM llx_societe;       -- cuántos terceros hay
SELECT COUNT(*) FROM llx_product;       -- cuántos productos hay


-- ---------------------------------------------------------------------
-- 2 · PARÁMETROS  (como dolibarrmysql · slides 16 y 18)
--     Se VEN aquí; se CAMBIAN en my.ini (copia antes my.ini.bak)
--     y se reinicia DoliWamp.
-- ---------------------------------------------------------------------
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';   -- sale en bytes: 268435456 = 256M
SHOW VARIABLES LIKE 'max_connections';           -- el tope (DoliWamp: 255)
SHOW GLOBAL STATUS LIKE 'Max_used_connections';  -- el máximo que ha habido a la vez


-- ---------------------------------------------------------------------
-- 3 · UN USUARIO SOLO PARA LEER  (como root · slides 21 y 22)
-- ---------------------------------------------------------------------
CREATE USER 'informes'@'localhost' IDENTIFIED BY 'CAMBIAR_ESTA_CLAVE';
GRANT SELECT ON dolibarr.* TO 'informes'@'localhost';

-- Ya como informes (mysql.exe -u informes -p dolibarr):
SELECT nom AS cliente FROM llx_societe WHERE client IN (1,3) ORDER BY nom;
-- DELETE FROM llx_societe WHERE rowid = 1;    -- da ERROR 1142: no tiene permiso para borrar

-- Para quitarlo, otra vez como root:
DROP USER 'informes'@'localhost';


-- ---------------------------------------------------------------------
-- 4 · CUÁNTO OCUPA  (como dolibarrmysql · slide 23)
-- ---------------------------------------------------------------------
-- La base entera, en MB:
SELECT table_schema AS base, ROUND(SUM(data_length+index_length)/1024/1024,2) AS MB
FROM information_schema.tables WHERE table_schema='dolibarr' GROUP BY table_schema;

-- Las 5 tablas que más ocupan:
SELECT table_name AS tabla, table_rows AS filas, ROUND((data_length+index_length)/1024,0) AS KB
FROM information_schema.tables WHERE table_schema='dolibarr' ORDER BY (data_length+index_length) DESC LIMIT 5;

-- Cuántas tablas tiene la base:
SELECT COUNT(*) AS tablas FROM information_schema.tables WHERE table_schema='dolibarr';


-- ---------------------------------------------------------------------
-- 5 · QUÉ ESTÁ HACIENDO EL SERVIDOR  (como dolibarrmysql · slide 25)
-- ---------------------------------------------------------------------
SHOW PROCESSLIST;                        -- cada conexión y qué hace. Time alto = algo atascado

SHOW GLOBAL STATUS WHERE Variable_name IN
('Uptime','Threads_connected','Max_used_connections',
 'Questions','Slow_queries','Aborted_connects');

-- Una consulta atascada se corta con KILL y el Id que da PROCESSLIST:
-- KILL 166;


-- ---------------------------------------------------------------------
-- 6 · LAS CONSULTAS LENTAS  (como dolibarrmysql · slide 26)
-- ---------------------------------------------------------------------
SHOW VARIABLES LIKE 'slow_query_log%';   -- ¿está activado? ¿en qué fichero?
SHOW VARIABLES LIKE 'long_query_time';   -- a partir de cuántos segundos es «lenta»

-- Para activarlo, en my.ini, sección [mysqld], y reiniciar:
--   slow_query_log=1
--   slow_query_log_file=C:/dolibarr/logs/mysql-slow.log
--   long_query_time=2


-- ---------------------------------------------------------------------
-- 7 · SI ALGO FALLA  (slides 27 a 30)
-- ---------------------------------------------------------------------
-- Dolibarr dice «Failed to connect»:
--   1. ¿Está en marcha el servicio doliwampmysqld?
--   2. Si va, ¿han cambiado la contraseña o el puerto? (conf.php, my.ini)
-- El servicio no arranca:   lee C:\dolibarr\logs\mysql.log de abajo arriba
-- ERROR 1040:               entra como root, SHOW PROCESSLIST; y KILL de la atascada
-- Y siempre: apúntalo en la ficha de incidencia (ERP_06).
