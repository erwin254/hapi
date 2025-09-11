# ========================================
#   Verificacion de Instalacion HAPI FHIR
# ========================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Verificacion de Instalacion HAPI FHIR" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar Java
Write-Host "[1/5] Verificando Java..." -ForegroundColor Green
try {
    $javaVersion = java -version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Java encontrado" -ForegroundColor Green
        Write-Host $javaVersion[0] -ForegroundColor Gray
    } else {
        throw "Java no encontrado"
    }
} catch {
    Write-Host "❌ ERROR: Java no esta instalado o no esta en el PATH" -ForegroundColor Red
    Write-Host "Por favor instale Java 17 o superior" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar Maven
Write-Host "[2/5] Verificando Maven..." -ForegroundColor Green
try {
    $mavenVersion = mvn -version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Maven encontrado" -ForegroundColor Green
        Write-Host $mavenVersion[0] -ForegroundColor Gray
    } else {
        throw "Maven no encontrado"
    }
} catch {
    Write-Host "❌ ERROR: Maven no esta instalado o no esta en el PATH" -ForegroundColor Red
    Write-Host "Por favor instale Apache Maven" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar MySQL (WAMP64)
Write-Host "[3/5] Verificando MySQL (WAMP64)..." -ForegroundColor Green
try {
    $mysqlPath = "C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe"
    if (Test-Path $mysqlPath) {
        $mysqlResult = & $mysqlPath -u root -e "SELECT VERSION();" 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ MySQL funcionando" -ForegroundColor Green
        } else {
            throw "MySQL no responde"
        }
    } else {
        throw "MySQL no encontrado"
    }
} catch {
    Write-Host "❌ ERROR: MySQL no esta ejecutandose" -ForegroundColor Red
    Write-Host "Por favor inicie WAMP64 y asegurese de que MySQL este funcionando" -ForegroundColor Red
    Write-Host "Icono verde en la bandeja del sistema" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar distribucion oficial de HAPI FHIR
Write-Host "[4/5] Verificando distribucion oficial de HAPI FHIR..." -ForegroundColor Green
$missingDirs = @()
if (-not (Test-Path "lib\")) {
    $missingDirs += "lib"
}
if (-not (Test-Path "javadoc\")) {
    $missingDirs += "javadoc"
}
if (-not (Test-Path "src\")) {
    $missingDirs += "src"
}

if ($missingDirs.Count -gt 0) {
    Write-Host "❌ ERROR: Directorios faltantes: $($missingDirs -join ', ')" -ForegroundColor Red
    Write-Host "La distribucion oficial de HAPI FHIR no se extrajo correctamente" -ForegroundColor Red
    Write-Host ""
    Write-Host "SOLUCION:" -ForegroundColor Yellow
    Write-Host "1. Descargue desde: https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip" -ForegroundColor White
    Write-Host "2. Extraiga el contenido del ZIP a: C:\wamp64\www\hapi\" -ForegroundColor White
    Write-Host "3. Vuelva a ejecutar este script" -ForegroundColor White
    Write-Host ""
    Read-Host "Presione Enter para continuar"
    exit 1
} else {
    Write-Host "✅ Distribucion oficial de HAPI FHIR encontrada" -ForegroundColor Green
}

# Verificar archivos de configuracion
Write-Host "[5/6] Verificando archivos de configuracion..." -ForegroundColor Green
if (-not (Test-Path "pom.xml")) {
    Write-Host "⚠️  ADVERTENCIA: Archivo pom.xml no encontrado" -ForegroundColor Yellow
    Write-Host "Esto es normal - se agrega en el paso de fusionar mejoras del sistema" -ForegroundColor Yellow
    Write-Host "✅ Verificacion de distribucion oficial completada" -ForegroundColor Green
} else {
    Write-Host "✅ Archivo pom.xml encontrado (mejoras del sistema ya aplicadas)" -ForegroundColor Green
}

# Verificar JAR compilado
Write-Host "[6/6] Verificando JAR compilado..." -ForegroundColor Green
if (-not (Test-Path "target\hapi-fhir-server-1.0.0.jar")) {
    Write-Host "⚠️  ADVERTENCIA: JAR no compilado aun" -ForegroundColor Yellow
    Write-Host "Para compilar ejecute: mvn clean package -DskipTests" -ForegroundColor White
    Write-Host "O use el script: .\setup-hapi-fhir.ps1" -ForegroundColor White
    Write-Host "✅ Verificacion de requisitos completada" -ForegroundColor Green
} else {
    Write-Host "✅ JAR compilado encontrado: target\hapi-fhir-server-1.0.0.jar" -ForegroundColor Green
    Write-Host "✅ Sistema completamente listo para ejecutar" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   VERIFICACION COMPLETADA" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "✅ Todos los requisitos cumplidos" -ForegroundColor Green
Write-Host "✅ HAPI FHIR listo para configurar y compilar" -ForegroundColor Green
Write-Host ""
Write-Host "SIGUIENTE PASO:" -ForegroundColor Yellow
Write-Host "Ejecute: .\setup-hapi-fhir.ps1" -ForegroundColor White
Write-Host ""
Write-Host "O si ya esta compilado:" -ForegroundColor Yellow
Write-Host "Ejecute: java -jar target\hapi-fhir-server-1.0.0.jar" -ForegroundColor White
Write-Host ""
Read-Host "Presione Enter para continuar"
