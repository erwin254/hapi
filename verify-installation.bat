 a pasos@echo off
echo ========================================
echo   Verificacion de Instalacion HAPI FHIR
echo ========================================
echo.

echo [1/5] Verificando Java...
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ ERROR: Java no esta instalado o no esta en el PATH
    echo Por favor instale Java 17 o superior
    pause
    exit /b 1
)
echo ✅ Java encontrado

echo [2/5] Verificando Maven...
mvn -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ ERROR: Maven no esta instalado o no esta en el PATH
    echo Por favor instale Apache Maven
    pause
    exit /b 1
)
echo ✅ Maven encontrado

echo [3/5] Verificando MySQL (WAMP64)...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "SELECT VERSION();" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ❌ ERROR: MySQL no esta ejecutandose
    echo Por favor inicie WAMP64 y asegurese de que MySQL este funcionando
    echo Icono verde en la bandeja del sistema
    pause
    exit /b 1
)
echo ✅ MySQL funcionando

echo [4/5] Verificando distribucion oficial de HAPI FHIR...
if not exist "lib\" (
    echo ❌ ERROR: Directorio lib no encontrado
    echo La distribucion oficial de HAPI FHIR no se extrajo correctamente
    goto :missing_distribution
)
if not exist "javadoc\" (
    echo ❌ ERROR: Directorio javadoc no encontrado
    echo La distribucion oficial de HAPI FHIR no se extrajo correctamente
    goto :missing_distribution
)
if not exist "src\" (
    echo ❌ ERROR: Directorio src no encontrado
    echo La distribucion oficial de HAPI FHIR no se extrajo correctamente
    goto :missing_distribution
)
echo ✅ Distribucion oficial de HAPI FHIR encontrada
goto :check_pom

:missing_distribution
echo.
echo SOLUCION:
echo 1. Descargue desde: https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip
echo 2. Extraiga el contenido del ZIP a: C:\wamp64\www\hapi\
echo 3. Vuelva a ejecutar este script
echo.
pause
exit /b 1

:check_pom

echo [5/6] Verificando archivos de configuracion...
if not exist "pom.xml" (
    echo ⚠️  ADVERTENCIA: Archivo pom.xml no encontrado
    echo Esto es normal - se agrega en el paso de fusionar mejoras del sistema
    echo ✅ Verificacion de distribucion oficial completada
) else (
    echo ✅ Archivo pom.xml encontrado (mejoras del sistema ya aplicadas)
)

echo [6/6] Verificando JAR compilado...
if not exist "target\hapi-fhir-server-1.0.0.jar" (
    echo ⚠️  ADVERTENCIA: JAR no compilado aun
    echo Para compilar ejecute: mvn clean package -DskipTests
    echo O use el script: .\setup-hapi-fhir.bat
    echo ✅ Verificacion de requisitos completada
) else (
    echo ✅ JAR compilado encontrado: target\hapi-fhir-server-1.0.0.jar
    echo ✅ Sistema completamente listo para ejecutar
)

echo.
echo ========================================
echo   VERIFICACION COMPLETADA
echo ========================================
echo.
echo ✅ Todos los requisitos cumplidos
echo ✅ HAPI FHIR listo para configurar y compilar
echo.
echo SIGUIENTE PASO:
echo Ejecute: .\setup-hapi-fhir.bat
echo.
echo O si ya esta compilado:
echo Ejecute: java -jar target\hapi-fhir-server-1.0.0.jar
echo.
pause
