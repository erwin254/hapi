# 🏥 Servidor HAPI FHIR - Instalación Rápida

## 🚀 Instalación en 7 Pasos

### Paso 1: Descargar Distribución Oficial de HAPI FHIR ⚠️ OBLIGATORIO
```bash
# 1. DESCARGAR desde GitHub releases (567 MB):
# https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip
# 
# ⚠️ IMPORTANTE: Este archivo es OBLIGATORIO para que funcione el servidor
# El repositorio actual solo contiene scripts y documentación
# La distribución oficial contiene todo el código fuente de HAPI FHIR

# 2. EXTRAER manualmente el archivo ZIP a:
# C:\wamp64\www\hapi\
# 
# ⚠️ NOTA: Esto reemplazará algunos archivos del proyecto actual
# pero es necesario para tener el servidor FHIR completo

# 3. VERIFICAR que la estructura final sea:
# C:\wamp64\www\hapi\
# ├── javadoc\          (documentación JAR - ~278 MB)
# ├── lib\              (librerías JAR - ~283 MB)
# ├── src\              (source JAR files - ~2.6 MB)
# │   ├── hapi-fhir-base-8.4.0-sources.jar
# │   ├── hapi-fhir-server-8.4.0-sources.jar
# │   └── otros sources JAR...
# └── otros archivos...
# 
# NOTA: pom.xml se agrega en el paso 3 (mejoras del sistema)

# 4. VERIFICAR que existen estos archivos críticos:
# ✅ lib/ (directorio con librerías JAR)
# ✅ javadoc/ (directorio con documentación JAR)
# ✅ src/ (directorio con source JAR files)
# ✅ pom.xml (configuración Maven personalizada - se agrega en paso 3)
```

### Paso 2: Verificar Instalación
```powershell
# ⚠️ IMPORTANTE: En Windows 11, PowerShell es el shell predeterminado
# Usa SIEMPRE los scripts .ps1 para mejor compatibilidad

# Opción A: Script PowerShell (RECOMENDADO para Windows 11)
.\verify-installation.ps1

# Opción B: Script Batch (solo si usas CMD tradicional)
.\verify-installation.bat

# Opción C: Verificación manual (solo distribución oficial)
Test-Path "lib\"
Test-Path "javadoc\"
Test-Path "src\"
# Todos deben retornar: True

# NOTA: pom.xml se agrega en el paso 3 (mejoras del sistema)
# Si alguno de los directorios retorna False, no se extrajo correctamente
```

### Paso 3: Fusionar Mejoras del Sistema
```bash
# IMPORTANTE: Después de extraer la distribución oficial,
# este repositorio contiene mejoras adicionales que se deben aplicar:

# 1. Archivos de configuración CRÍTICOS (OBLIGATORIOS):
# - src/main/resources/application.yml (configuración H2/MySQL)
# - src/main/java/org/hapifhir/server/config/SecurityConfig.java (Spring Security)
# - src/main/java/org/hapifhir/server/controller/HealthController.java (endpoints básicos)
# - src/main/java/org/hapifhir/server/HapiFhirServerApplication.java (clase principal)

# 2. Scripts de instalación y configuración:
# - setup-hapi-fhir.bat
# - verify-installation.bat
# - test-mysql.bat

# 3. Documentación completa:
# - README.md
# - GUIA_INSTALACION.md

# ⚠️ NOTA: Sin estos archivos, el servidor NO funcionará
# La distribución oficial solo contiene JARs, no código fuente
```

### Paso 4: Configurar y Compilar
```powershell
# ⚠️ IMPORTANTE: En Windows 11, usa SIEMPRE los scripts .ps1

# Opción A: Script PowerShell (RECOMENDADO para Windows 11)
.\setup-hapi-fhir.ps1

# Opción B: Script Batch (solo si usas CMD tradicional)
.\setup-hapi-fhir.bat
```

### Paso 5: Verificar Compilación
```powershell
# Verificar que el JAR se compiló correctamente
Test-Path "target\hapi-fhir-server-1.0.0.jar"
# Debe retornar: True

# Si no existe, compilar manualmente:
mvn clean package -DskipTests
```

### Paso 6: Ejecutar Servidor
```powershell
# Opción A: Ejecutar JAR compilado (Recomendado para producción)
cd C:\wamp64\www\hapi
java -jar target\hapi-fhir-server-1.0.0.jar

# Opción B: Ejecutar directamente con Maven (más rápido para desarrollo)
cd C:\wamp64\www\hapi
mvn spring-boot:run
```

### Paso 7: Verificar Servidor
```powershell
# Verificar que el servidor esté funcionando
# Abrir navegador en: http://localhost:8080/health
# Debe mostrar: {"status":"UP","service":"HAPI FHIR Server"}

# O verificar desde PowerShell:
curl http://localhost:8080/health
```

## 🔧 Mejoras del Sistema Incluidas

Este repositorio contiene **mejoras adicionales** sobre la distribución oficial de HAPI FHIR:

### 📁 **Archivos Críticos Faltantes (OBLIGATORIOS)**

La distribución oficial de HAPI FHIR **NO incluye** estos archivos esenciales:

| Archivo | Propósito | Estado |
|---------|-----------|--------|
| `src/main/resources/application.yml` | **Configuración de servidor y base de datos** | ✅ **Incluido** |
| `src/main/java/org/hapifhir/server/config/SecurityConfig.java` | **Configuración Spring Security** | ✅ **Incluido** |
| `src/main/java/org/hapifhir/server/controller/HealthController.java` | **Endpoints básicos (/health, /)** | ✅ **Incluido** |
| `src/main/java/org/hapifhir/server/HapiFhirServerApplication.java` | **Clase principal de la aplicación** | ✅ **Incluido** |
| `pom.xml` | **Configuración Maven con dependencias** | ✅ **Incluido** |

**⚠️ CRÍTICO**: Sin estos archivos, el servidor **NO funcionará** porque:
- La distribución oficial solo contiene JARs compilados
- No incluye código fuente Java descomprimido
- No incluye archivos de configuración
- No incluye configuración de Spring Security

### 🗄️ **Base de Datos MySQL**
- ✅ Configuración automática de MySQL (WAMP64)
- ✅ Entity JPA para persistencia de datos
- ✅ Repository pattern para acceso a datos
- ✅ Scripts de configuración automática

### 🔐 **Seguridad OAuth2**
- ✅ Configuración Spring Security
- ✅ Autenticación OAuth2 para APIs
- ✅ Endpoints protegidos y públicos
- ✅ Scripts de prueba de seguridad

### 📊 **API REST Personalizada**
- ✅ Controladores FHIR personalizados
- ✅ Endpoints adicionales para gestión
- ✅ Manejo de errores mejorado
- ✅ Respuestas en formato FHIR estándar

### 🛠️ **Scripts de Automatización**
- ✅ Verificación automática de requisitos
- ✅ Configuración automática de MySQL
- ✅ Compilación y ejecución automatizada
- ✅ Pruebas de conectividad

## ✅ Requisitos Previos

- **Windows 11** (PowerShell 5.1+ como shell predeterminado)
- **Java 17+** (verificado con Java 21.0.8)
- **Apache Maven** (verificado con Maven 3.9.11)
- **WAMP64** con MySQL (opcional, para persistencia)

## ⚠️ **IMPORTANTE: Windows 11 y PowerShell**

**En Windows 11, PowerShell es el shell predeterminado.** Para evitar problemas:

### ✅ **USA SIEMPRE los scripts `.ps1`:**
- `.\verify-installation.ps1` (NO el `.bat`)
- `.\setup-hapi-fhir.ps1` (NO el `.bat`)

### ❌ **Evita los scripts `.bat` en PowerShell:**
- Se pueden detener o fallar
- No manejan bien la redirección de salida
- Sintaxis de CMD, no PowerShell

### 💡 **Si prefieres CMD:**
```cmd
# Abre CMD tradicional y ejecuta:
cmd /c verify-installation.bat
cmd /c setup-hapi-fhir.bat
```

## 🌐 URLs del Servidor

Una vez iniciado el servidor:

- **Servidor FHIR**: http://localhost:8080/fhir/
- **Metadatos**: http://localhost:8080/fhir/metadata
- **Console H2**: http://localhost:8080/h2-console
- **Health Check**: http://localhost:8080/actuator/health

## 📋 Scripts Incluidos

| Script | Descripción | Recomendado para Windows 11 |
|--------|-------------|------------------------------|
| `verify-installation.ps1` | **Verificación completa** | ✅ **SÍ** (PowerShell) |
| `setup-hapi-fhir.ps1` | **Configuración y compilación** | ✅ **SÍ** (PowerShell) |
| `verify-installation.bat` | **Verificación completa** | ❌ NO (solo CMD tradicional) |
| `setup-hapi-fhir.bat` | **Configuración y compilación** | ❌ NO (solo CMD tradicional) |
| `setup-mysql-config.bat` | Configuración automática de MySQL | ⚠️ Cualquiera |
| `start-hapi-fhir.bat` | Inicio del servidor HAPI FHIR | ⚠️ Cualquiera |
| `test-mysql.bat` | Prueba de conexión a MySQL | ⚠️ Cualquiera |

## 🔧 Configuración

### Base de Datos H2 (Por Defecto)
- **Ubicación**: Archivo local `hapi_fhir_db.mv.db`
- **Console**: http://localhost:8080/h2-console
- **Credenciales**: Usuario: `sa`, Password: (vacío)

### Base de Datos MySQL (Opcional)
- **Puerto**: 3306
- **Base de datos**: `hapifhir`
- **Usuario**: `root`
- **Password**: (vacío en WAMP64)

## 🛠️ Comandos Útiles

```bash
# Compilar el proyecto (desde C:\wamp64\www\hapi)
mvn clean package -DskipTests

# Iniciar en modo desarrollo
mvn spring-boot:run

# Verificar conexión MySQL
.\test-mysql.bat

# Acceder a MySQL directamente
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root
```

## 📚 Documentación

- **Guía Completa**: `GUIA_INSTALACION.md`
- **HAPI FHIR Oficial**: https://hapifhir.io/
- **GitHub Releases**: https://github.com/hapifhir/hapi-fhir/releases

## 🆘 Solución de Problemas

### Error: Java no encontrado
```bash
# Verificar instalación de Java
java -version
# Debe mostrar versión 17 o superior
```

### Error: Maven no encontrado
```bash
# Verificar instalación de Maven
mvn -version
# Debe mostrar Apache Maven
```

### Error: MySQL no conecta
```bash
# Verificar que WAMP64 esté ejecutándose
# Icono verde en la bandeja del sistema
.\test-mysql.bat
```

### Error: Puerto 8080 ocupado
```bash
# Cambiar puerto en application.yaml
server:
  port: 8081
```

---

**Versión**: 1.0.0  
**HAPI FHIR**: 8.4.0  
**Última actualización**: 11 de Septiembre 2025