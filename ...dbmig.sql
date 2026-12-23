SELECT current_database(),
       (SELECT version_num FROM alembic_version) AS revision,
       to_regclass('dag_version') AS dag_version,
       to_regclass('dag_bundle')  AS dag_bundle,
       to_regclass('asset')       AS asset;
