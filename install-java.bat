@echo off
echo ========================================
echo    Instalacion de Java 17
echo ========================================
echo.

echo [1/4] Descargando OpenJDK 17...
powershell -Command "& {Invoke-WebRequest -Uri 'https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.9%2B9/OpenJDK17U-jdk_x64_windows_hotspot_17.0.9_9.zip' -OutFile 'openjdk17.zip'}"

if not exist "openjdk17.zip" (
    echo ERROR: No se pudo descargar Java
    pause
    exit /b 1
)

echo.
echo [2/4] Extrayendo Java...
powershell -Command "& {Expand-Archive -Path 'openjdk17.zip' -DestinationPath 'C:\java' -Force}"

echo.
echo [3/4] Configurando variables de entorno...
setx JAVA_HOME "C:\java\jdk-17.0.9+9" /M
setx PATH "%PATH%;C:\java\jdk-17.0.9+9\bin" /M

echo.
echo [4/4] Limpiando archivos temporales...
del openjdk17.zip

echo.
echo ========================================
echo    JAVA INSTALADO EXITOSAMENTE
echo ========================================
echo.
echo IMPORTANTE: Reinicie el PowerShell o Command Prompt
echo para que los cambios en el PATH surtan efecto.
echo.
echo Luego ejecute: .\install.bat
echo.
pause



