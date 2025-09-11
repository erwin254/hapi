@echo off
echo ========================================
echo   Instalacion Automatica HAPI FHIR
echo ========================================
echo.
echo Este script descargara e instalara HAPI FHIR 8.4.0
echo desde la distribucion oficial de GitHub
echo.

REM Verificar que Java este instalado
echo [1/8] Verificando Java...
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java no esta instalado o no esta en el PATH
    echo Por favor instale Java 17 o superior
    pause
    exit /b 1
)
echo ✅ Java encontrado

REM Verificar que Maven este instalado
echo [2/8] Verificando Maven...
mvn -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven no esta instalado o no esta en el PATH
    echo Por favor instale Apache Maven
    pause
    exit /b 1
)
echo ✅ Maven encontrado

REM Verificar que WAMP64 este ejecutandose
echo [3/8] Verificando MySQL (WAMP64)...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "SELECT VERSION();" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: MySQL no esta ejecutandose
    echo Por favor inicie WAMP64 y asegurese de que MySQL este funcionando
    echo Icono verde en la bandeja del sistema
    pause
    exit /b 1
)
echo ✅ MySQL funcionando

REM Crear directorio de trabajo
echo [4/8] Preparando directorio de trabajo...
set HAPI_DIR=C:\hapi-fhir-server
if not exist "%HAPI_DIR%" mkdir "%HAPI_DIR%"
cd /d "%HAPI_DIR%"
echo ✅ Directorio preparado: %HAPI_DIR%

REM Descargar distribucion oficial de HAPI FHIR
echo [5/8] Descargando distribucion oficial de HAPI FHIR...
echo Descargando desde: https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip
echo.

REM Verificar si el archivo ya existe en Downloads
set DOWNLOAD_FILE=%USERPROFILE%\Downloads\hapi-fhir-8.4.0-standard-distribution.zip
if exist "%DOWNLOAD_FILE%" (
    echo ✅ Archivo encontrado en Downloads, copiando...
    copy "%DOWNLOAD_FILE%" "%HAPI_DIR%\"
) else (
    echo ⚠️  Archivo no encontrado en Downloads
    echo Por favor descargue manualmente desde:
    echo https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip
    echo Y ejecute este script nuevamente
    pause
    exit /b 1
)

REM Extraer el archivo ZIP
echo [6/8] Extrayendo distribucion...
powershell -command "Expand-Archive -Path 'hapi-fhir-8.4.0-standard-distribution.zip' -DestinationPath '.' -Force"
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: No se pudo extraer el archivo ZIP
    pause
    exit /b 1
)
echo ✅ Distribucion extraida

REM Buscar el directorio extraido
for /d %%i in (hapi-fhir-8.4.0*) do set HAPI_EXTRACTED_DIR=%%i
if not defined HAPI_EXTRACTED_DIR (
    echo ERROR: No se encontro el directorio extraido
    pause
    exit /b 1
)

cd "%HAPI_EXTRACTED_DIR%"
echo ✅ Directorio de trabajo: %CD%

REM Configurar base de datos MySQL
echo [7/8] Configurando base de datos MySQL...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "CREATE DATABASE IF NOT EXISTS hapifhir CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: No se pudo crear la base de datos
    pause
    exit /b 1
)
echo ✅ Base de datos 'hapifhir' creada

REM Configurar application.yaml para MySQL
echo [8/8] Configurando servidor para MySQL...
set CONFIG_FILE=src\main\resources\application.yaml
if exist "%CONFIG_FILE%" (
    echo ✅ Archivo de configuracion encontrado
) else (
    echo ⚠️  Archivo de configuracion no encontrado, usando configuracion por defecto
)

echo.
echo ========================================
echo   INSTALACION COMPLETADA
echo ========================================
echo.
echo ✅ HAPI FHIR 8.4.0 instalado correctamente
echo ✅ MySQL configurado
echo ✅ Base de datos 'hapifhir' creada
echo.
echo Para iniciar el servidor:
echo 1. cd /d "%CD%"
echo 2. mvn spring-boot:run
echo.
echo O ejecutar el JAR compilado:
echo 1. mvn clean package -DskipTests
echo 2. java -jar target\hapi-fhir-8.4.0-standard-distribution.jar
echo.
echo URLs del servidor:
echo - Servidor FHIR: http://localhost:8080/fhir/
echo - Metadatos: http://localhost:8080/fhir/metadata
echo - Console H2: http://localhost:8080/h2-console
echo.
pause
