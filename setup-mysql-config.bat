@echo off
echo ========================================
echo   Configuracion MySQL para HAPI FHIR
echo ========================================
echo.

set HAPI_DIR=C:\hapi-fhir-server
set CONFIG_FILE=%HAPI_DIR%\hapi-fhir-8.4.0-standard-distribution\src\main\resources\application.yaml

echo [1/4] Verificando archivo de configuracion...
if not exist "%CONFIG_FILE%" (
    echo ERROR: Archivo de configuracion no encontrado en:
    echo %CONFIG_FILE%
    echo.
    echo Asegurese de haber ejecutado install-hapi-fhir.bat primero
    pause
    exit /b 1
)
echo ✅ Archivo de configuracion encontrado

echo [2/4] Creando backup del archivo original...
copy "%CONFIG_FILE%" "%CONFIG_FILE%.backup" >nul
echo ✅ Backup creado: %CONFIG_FILE%.backup

echo [3/4] Configurando MySQL en application.yaml...
(
echo # HAPI FHIR Configuration with MySQL
echo server:
echo   port: 8080
echo   servlet:
echo     context-path: /fhir
echo.
echo spring:
echo   application:
echo     name: hapi-fhir-server
echo   datasource:
echo     url: jdbc:mysql://localhost:3306/hapifhir?createDatabaseIfNotExist=true^&useSSL=false^&allowPublicKeyRetrieval=true^&serverTimezone=UTC
echo     username: root
echo     password: 
echo     driver-class-name: com.mysql.cj.jdbc.Driver
echo   jpa:
echo     hibernate:
echo       ddl-auto: update
echo     show-sql: false
echo     properties:
echo       hibernate:
echo         dialect: org.hibernate.dialect.MySQLDialect
echo         format_sql: true
echo.
echo # HAPI FHIR specific configuration
echo hapi:
echo   fhir:
echo     server_address: http://localhost:8080/fhir
echo     encoding: UTF-8
echo     validation:
echo       requests_enabled: true
echo       responses_enabled: true
echo     search:
echo       default_count: 20
echo       max_count: 100
echo.
echo # Logging configuration
echo logging:
echo   level:
echo     ca.uhn.fhir: INFO
echo     org.springframework: WARN
echo     org.hibernate.SQL: WARN
echo   pattern:
echo     console: "%%d{yyyy-MM-dd HH:mm:ss} - %%msg%%n"
echo.
echo # Management endpoints
echo management:
echo   endpoints:
echo     web:
echo       exposure:
echo         include: health,info,metrics
echo   endpoint:
echo     health:
echo       show-details: always
) > "%CONFIG_FILE%"
echo ✅ Configuracion MySQL aplicada

echo [4/4] Verificando conexion a MySQL...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "USE hapifhir; SHOW TABLES;" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: No se pudo conectar a la base de datos hapifhir
    echo Verifique que MySQL este ejecutandose en WAMP64
    pause
    exit /b 1
)
echo ✅ Conexion a MySQL verificada

echo.
echo ========================================
echo   CONFIGURACION MYSQL COMPLETADA
echo ========================================
echo.
echo ✅ HAPI FHIR configurado para usar MySQL
echo ✅ Base de datos: hapifhir
echo ✅ Usuario: root
echo ✅ Puerto: 3306
echo ✅ Archivo de configuracion actualizado
echo.
echo Para iniciar el servidor:
echo 1. cd /d "%HAPI_DIR%\hapi-fhir-8.4.0-standard-distribution"
echo 2. mvn spring-boot:run
echo.
echo O compilar y ejecutar JAR:
echo 1. mvn clean package -DskipTests
echo 2. java -jar target\hapi-fhir-8.4.0-standard-distribution.jar
echo.
pause
