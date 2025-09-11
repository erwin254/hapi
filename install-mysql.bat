@echo off
echo ========================================
echo   Instalacion de MySQL
echo ========================================
echo.

echo [1/4] Descargando MySQL Community Server...
echo Descargando desde: https://dev.mysql.com/downloads/mysql/

echo.
echo Por favor descarga MySQL Community Server manualmente desde:
echo https://dev.mysql.com/downloads/mysql/
echo.
echo Selecciona:
echo - MySQL Community Server
echo - Version: 8.0 o superior
echo - Platform: Microsoft Windows
echo - OS Version: Windows x86, 64-bit
echo.
echo Descarga el archivo .msi y ejecutalo como administrador
echo.

echo [2/4] Configuracion recomendada durante la instalacion:
echo - Config Type: Development Computer
echo - Authentication Method: Use Strong Password Encryption for Authentication
echo - Root Password: (configura una contraseña segura, ejemplo: MySql2024!)
echo - MySQL User Accounts: Usar contraseña root
echo.

echo [3/4] Despues de la instalacion:
echo - MySQL Workbench se instalara automaticamente
echo - El servicio MySQL se iniciara automaticamente
echo - Puerto por defecto: 3306
echo.

echo [4/4] Verificacion de la instalacion...
echo Ejecuta en una nueva ventana de comandos:
echo mysql -u root -p
echo.
echo Si te pide contraseña, la instalacion fue exitosa.

pause
