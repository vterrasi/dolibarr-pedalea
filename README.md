# Módulo Pedalea para Dolibarr

Módulo personalizado para **Dolibarr ERP/CRM** desarrollado durante el curso **MF1214 Administración de sistemas ERP/CRM**, sobre la empresa ficticia de prácticas «Pedalea, S.L.».

## Qué contiene

- `core/modules/modPedalea.class.php` — descriptor del módulo (`modPedalea`, familia CRM, depende de `modSociete`, Dolibarr ≥ 24.0 y PHP ≥ 8.1). Al activarse crea el campo extra **«Nº de socio del club»** (`pedalea_socio`, varchar) en la ficha de terceros, y al desactivarse lo retira mediante el mecanismo estándar de Dolibarr.
- `consultas_administrador.sql` — chuleta de órdenes de administración de **MariaDB** para el entorno Dolibarr del curso: permisos del usuario conectado, parámetros del servidor, creación de un usuario de solo lectura, tamaño de la base de datos y tablas, procesos en curso, consultas lentas y diagnóstico de errores frecuentes de conexión. No es un script para lanzar entero: cada bloque se copia y se ejecuta por separado con el usuario indicado. La clave de ejemplo del usuario de solo lectura está sustituida por un marcador: cámbiala antes de usarla.

## Cómo instalar el módulo

1. Copia la carpeta del módulo dentro de `htdocs/custom/` de tu instalación de Dolibarr, de forma que el descriptor quede en `htdocs/custom/pedalea/core/modules/modPedalea.class.php`.
2. En Dolibarr, ve a **Inicio → Configuración → Módulos** y activa **Pedalea**.
3. En la ficha de un tercero aparecerá el campo extra «Nº de socio del club».

## Contexto

Proyecto formativo del curso MF1214 (administración de sistemas ERP/CRM con Dolibarr, MariaDB y PHP). La empresa Pedalea, S.L. es ficticia y los datos de prácticas no se incluyen en este repositorio.
