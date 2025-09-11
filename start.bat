@echo off
echo ========================================
echo    Iniciando Servidor HAPI FHIR
echo ========================================
echo.

echo Verificando que la aplicacion este compilada...
if not exist "target\hapi-fhir-server-1.0.0.jar" (
    echo ERROR: La aplicacion no esta compilada
    echo Ejecute install.bat primero
    pause
    exit /b 1
)

echo Iniciando servidor...
echo.
echo URL del servidor: http://localhost:8080/hapi-fhir-jpaserver
echo Console H2: http://localhost:8080/hapi-fhir-jpaserver/h2-console
echo Metadatos FHIR: http://localhost:8080/hapi-fhir-jpaserver/fhir/metadata
echo.
echo Presione Ctrl+C para detener el servidor
echo.

java -jar target\hapi-fhir-server-1.0.0.jar

pause