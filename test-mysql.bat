@echo off
echo ========================================
echo   Probando Conexion a MySQL (WAMP64)
echo ========================================
echo.

echo [1/3] Verificando que WAMP64 este ejecutandose...
echo.

echo [2/3] Probando conexion a MySQL...
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "SELECT VERSION() as MySQL_Version;"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [3/3] ✅ Conexion exitosa a MySQL!
    echo.
    echo Creando base de datos 'hapifhir' si no existe...
    "C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "CREATE DATABASE IF NOT EXISTS hapifhir CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
    
    echo.
    echo ✅ Base de datos 'hapifhir' lista!
    echo.
    echo Ahora puedes ejecutar: .\start.bat
) else (
    echo.
    echo ❌ Error: No se pudo conectar a MySQL
    echo.
    echo Posibles soluciones:
    echo 1. Inicia WAMP64 desde el escritorio
    echo 2. Verifica que el servicio MySQL este ejecutandose (icono verde en WAMP)
    echo 3. Revisa que el puerto 3306 no este en uso
    echo.
)

pause
