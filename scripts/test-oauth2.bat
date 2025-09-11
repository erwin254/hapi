@echo off
echo ========================================
echo    Prueba de Autenticacion OAuth2
echo ========================================
echo.

echo [1/3] Obteniendo token de acceso...
echo.

curl -X POST http://localhost:8080/hapi-fhir-jpaserver/oauth2/token ^
  -H "Content-Type: application/x-www-form-urlencoded" ^
  -d "grant_type=client_credentials&client_id=hapi-client&client_secret=hapi-secret&scope=fhir-user" ^
  -o token_response.json

if %errorlevel% neq 0 (
    echo ERROR: No se pudo obtener el token
    echo Verifique que el servidor este ejecutandose
    pause
    exit /b 1
)

echo Respuesta del token:
type token_response.json
echo.

echo [2/3] Extrayendo access_token...
for /f "tokens=2 delims=:" %%a in ('findstr "access_token" token_response.json') do (
    set token=%%a
)
set token=%token:"=%
set token=%token:,=%
set token=%token: =%

echo Token extraido: %token%
echo.

echo [3/3] Probando acceso a recursos FHIR...
echo.

curl -X GET http://localhost:8080/hapi-fhir-jpaserver/fhir/metadata ^
  -H "Authorization: Bearer %token%" ^
  -o metadata_response.json

if %errorlevel% neq 0 (
    echo ERROR: No se pudo acceder a los metadatos
    pause
    exit /b 1
)

echo Metadatos FHIR obtenidos exitosamente!
echo Respuesta:
type metadata_response.json
echo.

echo ========================================
echo    PRUEBA COMPLETADA EXITOSAMENTE
echo ========================================
echo.
echo El servidor OAuth2 esta funcionando correctamente
echo Token de acceso: %token%
echo.

del token_response.json
del metadata_response.json

pause



