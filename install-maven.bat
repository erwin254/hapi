@echo off
echo ========================================
echo    Instalacion de Apache Maven
echo ========================================
echo.

echo [1/4] Descargando Maven...
powershell -Command "& {Invoke-WebRequest -Uri 'https://dlcdn.apache.org/maven/maven-3/3.9.5/binaries/apache-maven-3.9.5-bin.zip' -OutFile 'maven.zip'}"

if not exist "maven.zip" (
    echo ERROR: No se pudo descargar Maven
    pause
    exit /b 1
)

echo.
echo [2/4] Creando directorio de instalacion...
if not exist "C:\Program Files\Apache" mkdir "C:\Program Files\Apache"

echo.
echo [3/4] Extrayendo Maven...
powershell -Command "& {Expand-Archive -Path 'maven.zip' -DestinationPath 'C:\Program Files\Apache' -Force}"

echo.
echo [4/4] Configurando variables de entorno...
setx MAVEN_HOME "C:\Program Files\Apache\apache-maven-3.9.5" /M
setx PATH "%PATH%;C:\Program Files\Apache\apache-maven-3.9.5\bin" /M

echo.
echo [5/5] Limpiando archivos temporales...
del maven.zip

echo.
echo ========================================
echo    MAVEN INSTALADO EXITOSAMENTE
echo ========================================
echo.
echo IMPORTANTE: Reinicie el PowerShell o Command Prompt
echo para que los cambios en el PATH surtan efecto.
echo.
echo Luego ejecute: .\install.bat
echo.
pause
