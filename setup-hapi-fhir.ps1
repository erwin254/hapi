# ========================================
#   Configuracion HAPI FHIR
# ========================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Configuracion HAPI FHIR" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Este script configura HAPI FHIR 8.4.0" -ForegroundColor Yellow
Write-Host "para usar MySQL y compila el proyecto" -ForegroundColor Yellow
Write-Host ""

# Verificar que Java este instalado
Write-Host "[1/7] Verificando Java..." -ForegroundColor Green
try {
    $javaVersion = java -version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Java encontrado" -ForegroundColor Green
        Write-Host $javaVersion[0] -ForegroundColor Gray
    } else {
        throw "Java no encontrado"
    }
} catch {
    Write-Host "ERROR: Java no esta instalado o no esta en el PATH" -ForegroundColor Red
    Write-Host "Por favor instale Java 17 o superior" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar que Maven este instalado
Write-Host "[2/7] Verificando Maven..." -ForegroundColor Green
try {
    $mavenVersion = mvn -version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Maven encontrado" -ForegroundColor Green
        Write-Host $mavenVersion[0] -ForegroundColor Gray
    } else {
        throw "Maven no encontrado"
    }
} catch {
    Write-Host "ERROR: Maven no esta instalado o no esta en el PATH" -ForegroundColor Red
    Write-Host "Por favor instale Apache Maven" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar que WAMP64 este ejecutandose
Write-Host "[3/7] Verificando MySQL (WAMP64)..." -ForegroundColor Green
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
    Write-Host "ERROR: MySQL no esta ejecutandose" -ForegroundColor Red
    Write-Host "Por favor inicie WAMP64 y asegurese de que MySQL este funcionando" -ForegroundColor Red
    Write-Host "Icono verde en la bandeja del sistema" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar que el directorio de HAPI FHIR existe
Write-Host "[4/7] Verificando instalacion de HAPI FHIR..." -ForegroundColor Green
$HAPI_DIR = "C:\wamp64\www\hapi"
if (-not (Test-Path $HAPI_DIR)) {
    Write-Host "ERROR: Directorio de HAPI FHIR no encontrado" -ForegroundColor Red
    Write-Host "Por favor extraiga manualmente la distribucion oficial a:" -ForegroundColor Red
    Write-Host $HAPI_DIR -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Descargue desde: https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip" -ForegroundColor Yellow
    Read-Host "Presione Enter para continuar"
    exit 1
}

if (-not (Test-Path "$HAPI_DIR\pom.xml")) {
    Write-Host "ERROR: Archivo pom.xml no encontrado" -ForegroundColor Red
    Write-Host "Asegurese de haber extraido correctamente la distribucion oficial" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}
Write-Host "✅ HAPI FHIR encontrado en: $HAPI_DIR" -ForegroundColor Green

# Configurar base de datos MySQL
Write-Host "[5/7] Configurando base de datos MySQL..." -ForegroundColor Green
try {
    $mysqlResult = & $mysqlPath -u root -e "CREATE DATABASE IF NOT EXISTS hapifhir CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Base de datos 'hapifhir' creada" -ForegroundColor Green
    } else {
        throw "Error al crear base de datos"
    }
} catch {
    Write-Host "ERROR: No se pudo crear la base de datos" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Cambiar al directorio de HAPI FHIR
Set-Location $HAPI_DIR

# Compilar el proyecto
Write-Host "[6/7] Compilando proyecto..." -ForegroundColor Green
try {
    $mvnResult = mvn clean package -DskipTests 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Proyecto compilado exitosamente" -ForegroundColor Green
    } else {
        throw "Error al compilar"
    }
} catch {
    Write-Host "ERROR: Error al compilar el proyecto" -ForegroundColor Red
    Write-Host "Verifique que todos los archivos esten presentes" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

# Verificar que el JAR se creo
Write-Host "[7/7] Verificando JAR generado..." -ForegroundColor Green
if (Test-Path "target\hapi-fhir-server-1.0.0.jar") {
    Write-Host "✅ JAR generado: target\hapi-fhir-server-1.0.0.jar" -ForegroundColor Green
} else {
    Write-Host "ERROR: JAR no se genero correctamente" -ForegroundColor Red
    Write-Host "Verifique la compilacion" -ForegroundColor Red
    Read-Host "Presione Enter para continuar"
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   CONFIGURACION COMPLETADA" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "✅ HAPI FHIR 8.4.0 configurado correctamente" -ForegroundColor Green
Write-Host "✅ MySQL configurado" -ForegroundColor Green
Write-Host "✅ Base de datos 'hapifhir' creada" -ForegroundColor Green
Write-Host "✅ Proyecto compilado" -ForegroundColor Green
Write-Host "✅ JAR generado: target\hapi-fhir-server-1.0.0.jar" -ForegroundColor Green
Write-Host ""
Write-Host "Para ejecutar el servidor:" -ForegroundColor Yellow
Write-Host "1. java -jar target\hapi-fhir-server-1.0.0.jar" -ForegroundColor White
Write-Host ""
Write-Host "O ejecutar directamente con Maven:" -ForegroundColor Yellow
Write-Host "1. mvn spring-boot:run" -ForegroundColor White
Write-Host ""
Write-Host "URLs del servidor:" -ForegroundColor Yellow
Write-Host "- Servidor: http://localhost:8080/" -ForegroundColor White
Write-Host "- Health: http://localhost:8080/health" -ForegroundColor White
Write-Host "- Console H2: http://localhost:8080/h2-console" -ForegroundColor White
Write-Host ""
Read-Host "Presione Enter para continuar"
