@echo off
echo ========================================
echo    Instalacion del Servidor HAPI FHIR
echo ========================================
echo.

echo [1/5] Verificando Java...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java no esta instalado o no esta en el PATH
    echo Por favor instale Java 17 o superior
    pause
    exit /b 1
)
echo Java encontrado ✓

echo.
echo [2/5] Verificando Maven...
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Maven no esta instalado o no esta en el PATH
    echo Por favor instale Apache Maven
    pause
    exit /b 1
)
echo Maven encontrado ✓

echo.
echo [3/5] Creando directorio de datos...
if not exist "data" mkdir data
echo Directorio de datos creado ✓

echo.
echo [4/5] Compilando el proyecto...
call mvn clean compile
if %errorlevel% neq 0 (
    echo ERROR: Fallo en la compilacion
    pause
    exit /b 1
)
echo Compilacion exitosa ✓

echo.
echo [5/5] Empaquetando la aplicacion...
call mvn package -DskipTests
if %errorlevel% neq 0 (
    echo ERROR: Fallo en el empaquetado
    pause
    exit /b 1
)
echo Empaquetado exitoso ✓

echo.
echo ========================================
echo    INSTALACION COMPLETADA
echo ========================================
echo.
echo Para iniciar el servidor ejecute:
echo   start.bat
echo.
echo Para configurar la base de datos vea:
echo   GUIA_INSTALACION.md
echo.
pause