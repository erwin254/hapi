@echo off
echo ========================================
echo   Iniciando Servidor HAPI FHIR
echo ========================================
echo.

set HAPI_DIR=C:\hapi-fhir-server\hapi-fhir-8.4.0-standard-distribution

echo [1/4] Verificando directorio de HAPI FHIR...
if not exist "%HAPI_DIR%" (
    echo ERROR: Directorio de HAPI FHIR no encontrado
    echo Ejecute primero install-hapi-fhir.bat
    pause
    exit /b 1
)
echo ✅ Directorio encontrado: %HAPI_DIR%

echo [2/4] Verificando MySQL...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "SELECT VERSION();" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: MySQL no esta ejecutandose
    echo Por favor inicie WAMP64 y asegurese de que MySQL este funcionando
    pause
    exit /b 1
)
echo ✅ MySQL funcionando

echo [3/4] Verificando base de datos hapifhir...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "USE hapifhir; SHOW TABLES;" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ⚠️  Base de datos hapifhir no encontrada, creandola...
    "C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "CREATE DATABASE IF NOT EXISTS hapifhir CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
    echo ✅ Base de datos hapifhir creada
) else (
    echo ✅ Base de datos hapifhir encontrada
)

echo [4/4] Iniciando servidor HAPI FHIR...
echo.
echo URL del servidor: http://localhost:8080/fhir/
echo Metadatos: http://localhost:8080/fhir/metadata
echo Console H2: http://localhost:8080/h2-console
echo.
echo Presione Ctrl+C para detener el servidor
echo.

cd /d "%HAPI_DIR%"

REM Verificar si el JAR ya esta compilado
if exist "target\hapi-fhir-8.4.0-standard-distribution.jar" (
    echo ✅ JAR encontrado, iniciando servidor...
    java -jar target\hapi-fhir-8.4.0-standard-distribution.jar
) else (
    echo ⚠️  JAR no encontrado, compilando e iniciando...
    mvn clean package -DskipTests
    if %ERRORLEVEL% EQU 0 (
        echo ✅ Compilacion exitosa, iniciando servidor...
        java -jar target\hapi-fhir-8.4.0-standard-distribution.jar
    ) else (
        echo ERROR: Error en la compilacion
        pause
        exit /b 1
    )
)

pause
