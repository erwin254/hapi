@echo off
echo ========================================
echo   Configuracion HAPI FHIR
echo ========================================
echo.
echo Este script configura HAPI FHIR 8.4.0
echo para usar MySQL y compila el proyecto
echo.

REM Verificar que Java este instalado
echo [1/5] Verificando Java...
java -version
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java no esta instalado o no esta en el PATH
    echo Por favor instale Java 17 o superior
    pause
    exit /b 1
)
echo ✅ Java encontrado

REM Verificar que Maven este instalado
echo [2/5] Verificando Maven...
mvn -version
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven no esta instalado o no esta en el PATH
    echo Por favor instale Apache Maven
    pause
    exit /b 1
)
echo ✅ Maven encontrado

REM Verificar que WAMP64 este ejecutandose
echo [3/5] Verificando MySQL (WAMP64)...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "SELECT VERSION();" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: MySQL no esta ejecutandose
    echo Por favor inicie WAMP64 y asegurese de que MySQL este funcionando
    echo Icono verde en la bandeja del sistema
    pause
    exit /b 1
)
echo ✅ MySQL funcionando

REM Verificar que el directorio de HAPI FHIR existe
echo [4/5] Verificando instalacion de HAPI FHIR...
set HAPI_DIR=C:\wamp64\www\hapi
if not exist "%HAPI_DIR%" (
    echo ERROR: Directorio de HAPI FHIR no encontrado
    echo Por favor extraiga manualmente la distribucion oficial a:
    echo %HAPI_DIR%
    echo.
    echo Descargue desde: https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip
    pause
    exit /b 1
)

if not exist "%HAPI_DIR%\pom.xml" (
    echo ERROR: Archivo pom.xml no encontrado
    echo Asegurese de haber extraido correctamente la distribucion oficial
    pause
    exit /b 1
)
echo ✅ HAPI FHIR encontrado en: %HAPI_DIR%

REM Configurar base de datos MySQL
echo [5/7] Configurando base de datos MySQL...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "CREATE DATABASE IF NOT EXISTS hapifhir CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: No se pudo crear la base de datos
    pause
    exit /b 1
)
echo ✅ Base de datos 'hapifhir' creada

REM Cambiar al directorio de HAPI FHIR
cd /d "%HAPI_DIR%"

REM Compilar el proyecto
echo [6/7] Compilando proyecto...
mvn clean package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Error al compilar el proyecto
    echo Verifique que todos los archivos esten presentes
    pause
    exit /b 1
)
echo ✅ Proyecto compilado exitosamente

REM Verificar que el JAR se creo
echo [7/7] Verificando JAR generado...
if not exist "target\hapi-fhir-server-1.0.0.jar" (
    echo ERROR: JAR no se genero correctamente
    echo Verifique la compilacion
    pause
    exit /b 1
)
echo ✅ JAR generado: target\hapi-fhir-server-1.0.0.jar

echo.
echo ========================================
echo   CONFIGURACION COMPLETADA
echo ========================================
echo.
echo ✅ HAPI FHIR 8.4.0 configurado correctamente
echo ✅ MySQL configurado
echo ✅ Base de datos 'hapifhir' creada
echo ✅ Proyecto compilado
echo ✅ JAR generado: target\hapi-fhir-server-1.0.0.jar
echo.
echo Para ejecutar el servidor:
echo 1. java -jar target\hapi-fhir-server-1.0.0.jar
echo.
echo O ejecutar directamente con Maven:
echo 1. mvn spring-boot:run
echo.
echo URLs del servidor:
echo - Servidor: http://localhost:8080/
echo - Health: http://localhost:8080/health
echo - Console H2: http://localhost:8080/h2-console
echo.
pause
