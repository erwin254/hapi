-- Script de configuración de base de datos para HAPI FHIR
-- Ejecutar este script después de crear la base de datos

-- Para PostgreSQL
-- CREATE USER hapi_user WITH PASSWORD 'hapi_password';
-- CREATE DATABASE hapi_fhir OWNER hapi_user;
-- GRANT ALL PRIVILEGES ON DATABASE hapi_fhir TO hapi_user;

-- Para MySQL
-- CREATE DATABASE hapi_fhir CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- CREATE USER 'hapi_user'@'localhost' IDENTIFIED BY 'hapi_password';
-- GRANT ALL PRIVILEGES ON hapi_fhir.* TO 'hapi_user'@'localhost';
-- FLUSH PRIVILEGES;

-- Configuraciones adicionales para optimización

-- PostgreSQL: Configuraciones recomendadas
-- ALTER DATABASE hapi_fhir SET default_transaction_isolation = 'read committed';
-- ALTER DATABASE hapi_fhir SET log_statement = 'mod';
-- ALTER DATABASE hapi_fhir SET log_min_duration_statement = 1000;

-- MySQL: Configuraciones recomendadas
-- SET GLOBAL innodb_buffer_pool_size = 1073741824; -- 1GB
-- SET GLOBAL innodb_log_file_size = 268435456; -- 256MB
-- SET GLOBAL max_connections = 200;

-- Crear índices adicionales para mejorar el rendimiento (opcional)
-- Estos índices se crean automáticamente por HAPI FHIR, pero se pueden agregar manualmente si es necesario

-- Para tablas de recursos FHIR (ejemplo para Patient)
-- CREATE INDEX idx_patient_name ON hfj_spidx_string (resource_id) WHERE sp_name = 'name';
-- CREATE INDEX idx_patient_birthdate ON hfj_spidx_date (resource_id) WHERE sp_name = 'birthdate';
-- CREATE INDEX idx_patient_gender ON hfj_spidx_token (resource_id) WHERE sp_name = 'gender';



