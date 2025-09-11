# Script de instalación automática de HAPI FHIR
# PowerShell version

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Instalacion Automatica HAPI FHIR" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Este script descargara e instalara HAPI FHIR 8.4.0" -ForegroundColor Yellow
Write-Host "desde la distribucion oficial de GitHub" -ForegroundColor Yellow
Write-Host ""

# Verificar que Java este instalado
Write-Host "[1/8] Verificando Java..." -ForegroundColor Green
try {
    $javaVersion = java -version 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Java no encontrado"
    }
    Write-Host "✅ Java encontrado" -ForegroundColor Green
    Write-Host $javaVersion[0] -ForegroundColor Gray
} catch {
    Write-Host "ERROR: Java no esta instalado o no esta en el PATH" -ForegroundColor Red
    Write-Host "Por favor instale Java 17 o superior" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar que Maven este instalado
Write-Host "[2/8] Verificando Maven..." -ForegroundColor Green
try {
    $mavenVersion = mvn -version 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Maven no encontrado"
    }
    Write-Host "✅ Maven encontrado" -ForegroundColor Green
    Write-Host $mavenVersion[0] -ForegroundColor Gray
} catch {
    Write-Host "ERROR: Maven no esta instalado o no esta en el PATH" -ForegroundColor Red
    Write-Host "Por favor instale Apache Maven" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar que WAMP64 este ejecutandose
Write-Host "[3/8] Verificando MySQL (WAMP64)..." -ForegroundColor Green
try {
    $mysqlPath = "C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe"
    if (-not (Test-Path $mysqlPath)) {
        throw "MySQL no encontrado en WAMP64"
    }
    
    $mysqlVersion = & $mysqlPath -u root -e "SELECT VERSION();" 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "MySQL no esta ejecutandose"
    }
    Write-Host "✅ MySQL funcionando" -ForegroundColor Green
    Write-Host "Versión MySQL: $($mysqlVersion[2])" -ForegroundColor Gray
} catch {
    Write-Host "ERROR: MySQL no esta ejecutandose" -ForegroundColor Red
    Write-Host "Por favor inicie WAMP64 y asegurese de que MySQL este funcionando" -ForegroundColor Red
    Write-Host "Icono verde en la bandeja del sistema" -ForegroundColor Yellow
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Crear directorio de trabajo
Write-Host "[4/8] Preparando directorio de trabajo..." -ForegroundColor Green
$hapiDir = "C:\hapi-fhir-server"
if (-not (Test-Path $hapiDir)) {
    New-Item -ItemType Directory -Path $hapiDir -Force | Out-Null
}
Set-Location $hapiDir
Write-Host "✅ Directorio preparado: $hapiDir" -ForegroundColor Green

# Verificar si el archivo ya existe en Downloads
Write-Host "[5/8] Verificando archivo de distribucion..." -ForegroundColor Green
$downloadFile = "$env:USERPROFILE\Downloads\hapi-fhir-8.4.0-standard-distribution.zip"
Write-Host "Buscando archivo en: $downloadFile" -ForegroundColor Gray

if (Test-Path $downloadFile) {
    Write-Host "✅ Archivo encontrado en Downloads, copiando..." -ForegroundColor Green
    Copy-Item $downloadFile "$hapiDir\" -Force
} else {
    Write-Host "⚠️  Archivo no encontrado en Downloads" -ForegroundColor Yellow
    Write-Host "Por favor descargue manualmente desde:" -ForegroundColor Yellow
    Write-Host "https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip" -ForegroundColor Cyan
    Write-Host "Y ejecute este script nuevamente" -ForegroundColor Yellow
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Extraer el archivo ZIP
Write-Host "[6/8] Extrayendo distribucion..." -ForegroundColor Green
try {
    Expand-Archive -Path "hapi-fhir-8.4.0-standard-distribution.zip" -DestinationPath "." -Force
    Write-Host "✅ Distribucion extraida" -ForegroundColor Green
} catch {
    Write-Host "ERROR: No se pudo extraer el archivo ZIP" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar que se extrajo correctamente
$extractedDirs = Get-ChildItem -Directory -Name "hapi-fhir-8.4.0*"
if ($extractedDirs.Count -eq 0) {
    # Si no hay subdirectorio, verificar si se extrajo directamente
    if (Test-Path "pom.xml") {
        Write-Host "✅ Distribucion extraida directamente al directorio actual" -ForegroundColor Green
        $hapiExtractedDir = "."
    } else {
        Write-Host "ERROR: No se encontro el directorio extraido ni archivos del proyecto" -ForegroundColor Red
        Read-Host "Presione Enter para continuar"
        exit 1
    }
} else {
    $hapiExtractedDir = $extractedDirs[0]
    Set-Location $hapiExtractedDir
}
Write-Host "✅ Directorio de trabajo: $(Get-Location)" -ForegroundColor Green

# Configurar base de datos MySQL
Write-Host "[7/8] Configurando base de datos MySQL..." -ForegroundColor Green
try {
    & $mysqlPath -u root -e "CREATE DATABASE IF NOT EXISTS hapifhir CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw "Error creando base de datos"
    }
    Write-Host "✅ Base de datos 'hapifhir' creada" -ForegroundColor Green
} catch {
    Write-Host "ERROR: No se pudo crear la base de datos" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar archivo de configuracion
Write-Host "[8/8] Verificando configuracion..." -ForegroundColor Green
$configFile = "src\main\resources\application.yaml"
if (Test-Path $configFile) {
    Write-Host "✅ Archivo de configuracion encontrado" -ForegroundColor Green
} else {
    Write-Host "⚠️  Archivo de configuracion no encontrado, usando configuracion por defecto" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  INSTALACION COMPLETADA" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "✅ HAPI FHIR 8.4.0 instalado correctamente" -ForegroundColor Green
Write-Host "✅ MySQL configurado" -ForegroundColor Green
Write-Host "✅ Base de datos 'hapifhir' creada" -ForegroundColor Green
Write-Host ""
Write-Host "Para iniciar el servidor:" -ForegroundColor Yellow
Write-Host "1. cd '$hapiExtractedDir'" -ForegroundColor Gray
Write-Host "2. mvn spring-boot:run" -ForegroundColor Gray
Write-Host ""
Write-Host "O ejecutar el JAR compilado:" -ForegroundColor Yellow
Write-Host "1. mvn clean package -DskipTests" -ForegroundColor Gray
Write-Host "2. java -jar target\hapi-fhir-8.4.0-standard-distribution.jar" -ForegroundColor Gray
Write-Host ""
Write-Host "URLs del servidor:" -ForegroundColor Yellow
Write-Host "- Servidor FHIR: http://localhost:8080/fhir/" -ForegroundColor Cyan
Write-Host "- Metadatos: http://localhost:8080/fhir/metadata" -ForegroundColor Cyan
Write-Host "- Console H2: http://localhost:8080/h2-console" -ForegroundColor Cyan
Write-Host ""
Read-Host "Presione Enter para continuar"
