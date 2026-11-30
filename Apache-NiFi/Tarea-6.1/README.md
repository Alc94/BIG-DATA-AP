# Entorno NiFi 2.6.0 + PostgreSQL (tarea 6.1)

Estructura:

    nifi-postgres/
    |-- docker-compose.yml
    |-- init/
    |   `-- 01_schema.sql          # crea la tabla al inicializar PostgreSQL
    `-- nifi/
        `-- jdbc/
            `-- postgresql-42.7.14.jar   # lo descargas tu (ver LEEME.txt)

## Puesta en marcha

1. Descarga el driver en nifi/jdbc/ (ver nifi/jdbc/LEEME.txt).
2. Si la red bigdata ya existe, pon 'external: true' en el compose.
3. Arranca todo:

       docker compose up -d
       docker compose ps

4. Entra en https://localhost:8443/nifi
   Usuario: admin   Contrasena: nifiBigData2026

NiFi: admin / nifiBigData2026 (definido en el compose).
PostgreSQL: nifi_user / nifi_pass, base de datos nifi_db.
Desde el PC, PostgreSQL esta en localhost:5433 (para DBeaver).
Entre contenedores, NiFi se conecta a postgres-nifi:5432.
