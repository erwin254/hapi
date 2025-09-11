# Guía de Instalación - Servidor HAPI FHIR con MySQL y OAuth2

## Tabla de Contenidos
1. [🚀 Instalación Rápida (Recomendada)](#-instalación-rápida-recomendada)
2. [Requisitos del Sistema](#requisitos-del-sistema)
3. [Verificación de Requisitos](#verificación-de-requisitos)
4. [Instalación de Java 21](#instalación-de-java-21)
5. [Instalación de Apache Maven](#instalación-de-apache-maven)
6. [Instalación de MySQL (WAMP64)](#instalación-de-mysql-wamp64)
7. [Configuración del Proyecto](#configuración-del-proyecto)
8. [Configuración de Base de Datos](#configuración-de-base-de-datos)
9. [Configuración de Seguridad OAuth2](#configuración-de-seguridad-oauth2)
10. [Uso del Servidor](#uso-del-servidor)
11. [Troubleshooting](#troubleshooting)

## 🚀 Instalación Rápida (Recomendada)

### Método 1: Instalación Automática con Distribución Oficial ✅ RECOMENDADO

**Este método descarga e instala automáticamente HAPI FHIR 8.4.0 desde la distribución oficial de GitHub.**

#### Paso 1: Descargar Distribución Oficial de HAPI FHIR ⚠️ OBLIGATORIO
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

#### Paso 2: Fusionar Mejoras del Sistema
```bash
# IMPORTANTE: Después de extraer la distribución oficial,
# este repositorio contiene mejoras adicionales que se aplican automáticamente:

# 1. Archivos de configuración mejorados:
# - src/main/resources/application.yml (configuración MySQL)
# - src/main/java/org/hapifhir/server/ (código fuente mejorado)

# 2. Scripts de instalación y configuración:
# - setup-hapi-fhir.bat
# - verify-installation.bat
# - test-mysql.bat

# 3. Documentación completa:
# - README.md
# - GUIA_INSTALACION.md
```

#### Paso 3: Configurar MySQL (Opcional)
```bash
# Si quieres usar MySQL en lugar de H2
.\setup-mysql-config.bat
```

#### Paso 4: Compilar y Ejecutar
```bash
# Opción A: Compilar y ejecutar JAR
cd C:\wamp64\www\hapi
mvn clean package -DskipTests
java -jar target\hapi-fhir-server-1.0.0.jar

# Opción B: Ejecutar directamente con Maven (recomendado para desarrollo)
cd C:\wamp64\www\hapi
mvn spring-boot:run
```

#### Paso 5: Verificar Servidor
```bash
# Abrir navegador en: http://localhost:8080/fhir/
# Verificar metadatos: http://localhost:8080/fhir/metadata
```

### Método 2: Instalación Manual (Para Desarrolladores)

Si prefieres configurar manualmente o necesitas personalizaciones específicas, sigue la guía completa a continuación.

**URLs del Servidor (Una vez iniciado):**
- **Servidor FHIR**: http://localhost:8080/fhir/
- **Metadatos**: http://localhost:8080/fhir/metadata
- **Console H2**: http://localhost:8080/h2-console (si usas H2)
- **Health Check**: http://localhost:8080/actuator/health

## Requisitos del Sistema

### Software Requerido
- **Java 21 o superior** (✅ Verificado: Java 21.0.8 instalado)
- **Apache Maven 3.6 o superior** (✅ Verificado: Maven 3.9.11 instalado)
- **MySQL 8.0 o superior** (✅ Verificado: MySQL 9.1.0 con WAMP64)
- **WAMP64** (✅ Verificado: WAMP64 con MySQL funcionando)
- **Sistema operativo**: Windows, Linux, o macOS

### Memoria Recomendada
- **RAM**: Mínimo 4GB, recomendado 8GB
- **Espacio en disco**: 1GB para la aplicación + espacio para la base de datos MySQL

## ✅ Verificación de Requisitos

Antes de continuar, verifica que tengas instalado:

```bash
# Verificar Java (debe ser 21 o superior)
java -version
# Resultado esperado: openjdk version "21.0.8" 2025-07-15 LTS

# Verificar Maven (debe ser 3.6 o superior)
mvn -version
# Resultado esperado: Apache Maven 3.9.11

# Verificar MySQL (si tienes WAMP64)
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root -e "SELECT VERSION();"
# Resultado esperado: MySQL 9.1.0
```

**Estado actual verificado:**
- ✅ **Java 21.0.8** - Eclipse Adoptium (instalado y funcionando)
- ✅ **Maven 3.9.11** - Apache Maven (instalado y funcionando)
- ✅ **MySQL 9.1.0** - WAMP64 (instalado y funcionando)
- ✅ **Windows 11** - Sistema operativo compatible
- ✅ **Servidor FHIR** - Compilado exitosamente con MySQL (171MB JAR generado)

## Instalación de Java 21

### Windows

#### Opción 1: Instalación Manual (Recomendado) ✅ VERIFICADO

1. **Descargar Java 21:**
   - Ve a: https://adoptium.net/temurin/releases/
   - Selecciona: **Java 21 (LTS)**
   - Descarga: **Windows x64** (.msi)

2. **Instalar Java:**
   - Ejecuta el archivo .msi descargado
   - Sigue el asistente de instalación
   - **IMPORTANTE**: Marca la opción "Set JAVA_HOME variable"
   - **IMPORTANTE**: Marca la opción "Add to PATH"

3. **Verificar instalación:**
   - Abre un **nuevo** PowerShell o Command Prompt
   - Ejecuta: `java -version`
   - **Resultado verificado**:
     ```
     openjdk version "21.0.8" 2025-07-15 LTS
     OpenJDK Runtime Environment Eclipse Adoptium (build 21.0.8+9-LTS)
     OpenJDK 64-Bit Server VM Eclipse Adoptium (build 21.0.8+9-LTS, mixed mode, sharing)
     ```

#### Opción 2: Instalación con Chocolatey

Si tienes Chocolatey instalado:
```powershell
# Instalar Java 21
choco install openjdk21
```

#### Opción 3: Instalación Automática con Script

Ejecuta el script incluido:
```bash
.\install-java.bat
```

### Linux (Ubuntu/Debian)

```bash
# Actualizar paquetes
sudo apt update

# Instalar OpenJDK 21
sudo apt install openjdk-21-jdk

# Verificar instalación
java -version
```

### macOS

```bash
# Con Homebrew
brew install openjdk@21

# Configurar JAVA_HOME
echo 'export JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home' >> ~/.zshrc
echo 'export PATH=$JAVA_HOME/bin:$PATH' >> ~/.zshrc
source ~/.zshrc

# Verificar instalación
java -version
```

## Instalación de Apache Maven

### Windows

#### Opción 1: Descarga Manual ✅ VERIFICADO

1. **Descargar Maven:**
   - Ve a: https://maven.apache.org/download.cgi
   - Descarga: **Binary zip archive** (apache-maven-3.9.x-bin.zip)

2. **Instalar Maven:**
   - Extrae el archivo ZIP en `C:\Program Files\Apache\maven`
   - Configura variables de entorno:
     - `MAVEN_HOME` = `C:\Program Files\Apache\maven\apache-maven-3.9.x`
     - Agrega `%MAVEN_HOME%\bin` al `PATH`

3. **Verificar instalación:**
   ```bash
   mvn -version
   ```
   - **Resultado verificado**:
     ```
     Apache Maven 3.9.11 (3e54c93a704957b63ee3494413a2b544fd3d825b)
     Maven home: C:\wamp64\bin\apache-maven-3.9.11
     Java version: 21.0.8, vendor: Eclipse Adoptium
     ```

#### Opción 2: Con Chocolatey

```powershell
choco install maven
```

### Linux (Ubuntu/Debian)

```bash
# Instalar Maven
sudo apt install maven

# Verificar instalación
mvn -version
```

### macOS

```bash
# Con Homebrew
brew install maven

# Verificar instalación
mvn -version
```

## Instalación de MySQL (WAMP64)

### Opción 1: Usando WAMP64 (Recomendado para Windows) ✅ VERIFICADO

1. **Descargar WAMP64:**
   - Ve a: https://www.wampserver.com/en/
   - Descarga la última versión de WAMP64
   - Ejecuta como administrador

2. **Configurar WAMP64:**
   - Instala con configuración por defecto
   - Inicia WAMP64 desde el escritorio
   - Verifica que el icono esté verde (todos los servicios ejecutándose)

3. **Verificar MySQL:**
   ```bash
   # Probar conexión
   .\test-mysql.bat
   ```

### Opción 2: MySQL Standalone

1. **Descargar MySQL:**
   - Ve a: https://dev.mysql.com/downloads/mysql/
   - Selecciona: **MySQL Community Server**
   - Descarga: **Windows x86, 64-bit** (.msi)

2. **Instalar MySQL:**
   - Ejecuta como administrador
   - Configuración recomendada:
     - **Config Type**: Development Computer
     - **Authentication Method**: Use Strong Password Encryption
     - **Root Password**: (configura una contraseña segura)
   - Puerto: 3306 (por defecto)

3. **Verificar instalación:**
   ```bash
   mysql -u root -p
   ```

### Opción 3: Instalación con Chocolatey

```powershell
choco install mysql --version=8.0.35 -y
```

## Configuración del Proyecto

### 1. Descargar/Clonar el Proyecto

```bash
# Si tienes el proyecto en una carpeta
cd C:\wamp64\www\hapi

# Si necesitas descargarlo desde Git
git clone <repository-url> hapi
cd hapi
```

### 2. Descargar Archivos JAR Adicionales

**⚠️ IMPORTANTE**: Los archivos JAR son demasiado grandes para Git (~563 MB total) y deben descargarse manualmente:

#### 📊 **Archivos JAR Excluidos del Repositorio:**

| Tipo | Cantidad | Tamaño Total | Descripción |
|------|----------|--------------|-------------|
| **Javadoc** | 9 archivos | ~278 MB | Documentación API HAPI FHIR |
| **Librerías** | 257 archivos | ~283 MB | Dependencias Maven |
| **Sources** | 9 archivos | ~2.6 MB | Código fuente HAPI FHIR |
| **TOTAL** | **275 archivos** | **~563 MB** | |

#### Descargar Javadoc de HAPI FHIR (Opcional - Solo para Documentación):
```bash
# ⚠️ IMPORTANTE: Los archivos javadoc NO son necesarios para ejecutar el servidor
# Solo descárgalos si necesitas consultar la documentación API localmente

# Crear directorio javadoc si no existe
mkdir javadoc

# Descargar todos los javadoc de HAPI FHIR v8.4.0 desde:
# https://github.com/hapifhir/hapi-fhir/releases/tag/v8.4.0

# Lista completa de archivos javadoc disponibles:
# - hapi-fhir-base-8.4.0-javadoc.jar (6 MB)
# - hapi-fhir-client-8.4.0-javadoc.jar (0.8 MB)
# - hapi-fhir-repositories-8.4.0-javadoc.jar (0.2 MB)
# - hapi-fhir-server-8.4.0-javadoc.jar (2.6 MB)
# - hapi-fhir-structures-dstu2-8.4.0-javadoc.jar (16 MB)
# - hapi-fhir-structures-dstu2.1-8.4.0-javadoc.jar (0.1 MB)
# - hapi-fhir-structures-dstu3-8.4.0-javadoc.jar (86 MB) ⚠️ MÁS GRANDE
# - hapi-fhir-structures-hl7org-dstu2-8.4.0-javadoc.jar (35 MB)
# - hapi-fhir-structures-r4-8.4.0-javadoc.jar (131 MB) ⚠️ MÁS GRANDE

# 💡 Alternativa: Usar documentación online en:
# https://hapifhir.io/hapi-fhir/docs/server_jpa/introduction.html
```

#### Descargar Sources de HAPI FHIR (Opcional):
```bash
# Crear directorio src si no existe
mkdir src

# Descargar sources de HAPI FHIR v8.4.0 (opcional, para desarrollo)
# Archivos disponibles en: https://github.com/hapifhir/hapi-fhir/releases/tag/v8.4.0
# - hapi-fhir-base-8.4.0-sources.jar
# - hapi-fhir-client-8.4.0-sources.jar
# - hapi-fhir-repositories-8.4.0-sources.jar
# - hapi-fhir-server-8.4.0-sources.jar
# - hapi-fhir-structures-dstu2-8.4.0-sources.jar
# - hapi-fhir-structures-dstu2.1-8.4.0-sources.jar
# - hapi-fhir-structures-dstu3-8.4.0-sources.jar
# - hapi-fhir-structures-hl7org-dstu2-8.4.0-sources.jar
# - hapi-fhir-structures-r4-8.4.0-sources.jar
```

#### Librerías (Descarga Automática):
```bash
# Las 257 librerías se descargan automáticamente con Maven
# No necesitas descargarlas manualmente
mvn clean package -DskipTests
```

**💡 Nota**: Los archivos JAR grandes no se incluyen en el repositorio Git para mantener el tamaño del repositorio manejable. Maven descargará automáticamente las dependencias necesarias durante la compilación.

### 3. Instalación Automática

```bash
# Ejecutar script de instalación completa
.\install.bat
```

### 4. Instalación Manual

```bash
# 1. Compilar el proyecto
mvn clean compile

# 2. Empaquetar la aplicación
mvn package -DskipTests

# 3. Verificar que se generó el JAR
ls target/hapi-fhir-server-1.0.0.jar
```

## Configuración de Base de Datos

### MySQL con WAMP64 (Configuración Actual) ✅ VERIFICADO

La aplicación está configurada para usar MySQL con WAMP64:

**Configuración en `application.yml`:**
```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/hapifhir?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
    username: root
    password: 
    driver-class-name: com.mysql.cj.jdbc.Driver
  jpa:
    hibernate:
      ddl-auto: update
    show-sql: true
    properties:
      hibernate:
        dialect: org.hibernate.dialect.MySQLDialect
        format_sql: true
```

**Verificar conexión:**
```bash
# Probar conexión a MySQL
.\test-mysql.bat

# Acceder directamente a MySQL
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root

# Ver base de datos creada
mysql> USE hapifhir;
mysql> SHOW TABLES;
mysql> SELECT * FROM patients;
```

### Estructura de Base de Datos

**Tabla `patients` (creada automáticamente):**
```sql
CREATE TABLE patients (
    id VARCHAR(64) NOT NULL PRIMARY KEY,
    birth_date VARCHAR(255),
    gender VARCHAR(255),
    last_updated DATETIME(6),
    name_family VARCHAR(255),
    name_given VARCHAR(255),
    resource_type VARCHAR(255) NOT NULL,
    version_id VARCHAR(255)
) ENGINE=InnoDB;
```

### Configuración para PostgreSQL (Alternativa)

#### 1. Instalar PostgreSQL
```bash
# Ubuntu/Debian
sudo apt-get install postgresql postgresql-contrib

# Windows: Descargar desde https://www.postgresql.org/download/windows/
```

#### 2. Crear Base de Datos y Usuario
```sql
-- Conectar como usuario postgres
sudo -u postgres psql

-- Crear usuario
CREATE USER hapi_user WITH PASSWORD 'hapi_password';

-- Crear base de datos
CREATE DATABASE hapi_fhir OWNER hapi_user;

-- Dar permisos
GRANT ALL PRIVILEGES ON DATABASE hapi_fhir TO hapi_user;
```

#### 3. Configurar aplicación
Editar `src/main/resources/application.yml`:
```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/hapi_fhir
    username: hapi_user
    password: hapi_password
    driver-class-name: org.postgresql.Driver
  jpa:
    hibernate:
      dialect: org.hibernate.dialect.PostgreSQLDialect
```

### Configuración para H2 (Desarrollo - No Recomendado)

**Solo para desarrollo rápido:**
```yaml
spring:
  datasource:
    url: jdbc:h2:file:./data/hapi_fhir_db
    username: sa
    password: 
    driver-class-name: org.h2.Driver
  jpa:
    hibernate:
      dialect: org.hibernate.dialect.H2Dialect
```

## Configuración de Seguridad OAuth2

### Configuración por Defecto

La aplicación viene preconfigurada con OAuth2 habilitado:

**Cliente OAuth2 por defecto:**
- **Client ID**: `hapi-client`
- **Client Secret**: `hapi-secret`
- **Grant Types**: `authorization_code`, `client_credentials`, `refresh_token`
- **Scopes**: `fhir-user`, `launch/patient`, `offline_access`

### Endpoints de Autorización

- **Authorization**: http://localhost:8080/hapi-fhir-jpaserver/oauth2/authorize
- **Token**: http://localhost:8080/hapi-fhir-jpaserver/oauth2/token
- **JWKS**: http://localhost:8080/hapi-fhir-jpaserver/oauth2/jwks

### Configurar Cliente OAuth2 Personalizado

#### 1. Editar configuración
Modificar `src/main/resources/application.yml`:
```yaml
spring:
  security:
    oauth2:
      authorization-server:
        client:
          mi-cliente:
            client-id: mi-cliente-id
            client-secret: mi-cliente-secret
            authorization-grant-types: authorization_code,client_credentials
            scopes: fhir-user,launch/patient
            redirect-uris: http://localhost:3000/callback
```

#### 2. Recompilar y reiniciar
```bash
mvn package -DskipTests
.\start.bat
```

### Ejemplo de Autenticación

#### 1. Obtener Token (Client Credentials)
```bash
curl -X POST http://localhost:8080/hapi-fhir-jpaserver/oauth2/token \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "grant_type=client_credentials&client_id=hapi-client&client_secret=hapi-secret&scope=fhir-user"
```

#### 2. Usar Token para Acceder a Recursos FHIR
```bash
curl -X GET http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

## Uso del Servidor

### URLs Importantes

- **Servidor FHIR**: http://localhost:8080/hapi-fhir-jpaserver/fhir/
- **Metadatos**: http://localhost:8080/hapi-fhir-jpaserver/fhir/metadata
- **Health Check**: http://localhost:8080/hapi-fhir-jpaserver/actuator/health
- **Base de datos MySQL**: Puerto 3306 (WAMP64)

### Operaciones FHIR Básicas

#### 1. Crear un Paciente
```bash
# PowerShell
$headers = @{"Content-Type"="application/json; charset=utf-8"}
$body = '{"name":[{"family":"Garcia","given":["Juan"]}],"gender":"male","birthDate":"1990-01-01"}'
Invoke-WebRequest -Uri "http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient" -Method POST -Headers $headers -Body $body -UseBasicParsing

# cURL
curl -X POST http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient \
  -H "Content-Type: application/fhir+json" \
  -d '{
    "resourceType": "Patient",
    "name": [{"family": "Garcia", "given": ["Juan"]}],
    "gender": "male",
    "birthDate": "1990-01-01"
  }'
```

#### 2. Buscar Pacientes
```bash
# PowerShell
Invoke-WebRequest -Uri "http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient" -UseBasicParsing

# cURL
curl -X GET "http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient?name=Garcia"
```

#### 3. Obtener Paciente por ID
```bash
# PowerShell
Invoke-WebRequest -Uri "http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient/{id}" -UseBasicParsing

# cURL
curl -X GET http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient/2b2ef90e-0f4e-4be8-8470-2b2bb286e1a7
```

#### 4. Actualizar Paciente
```bash
# PowerShell
$headers = @{"Content-Type"="application/json; charset=utf-8"}
$body = '{"name":[{"family":"Garcia","given":["Juan Carlos"]}],"gender":"male","birthDate":"1990-01-01"}'
Invoke-WebRequest -Uri "http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient/{id}" -Method PUT -Headers $headers -Body $body -UseBasicParsing

# cURL
curl -X PUT http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient/{id} \
  -H "Content-Type: application/fhir+json" \
  -d '{"name":[{"family":"Garcia","given":["Juan Carlos"]}],"gender":"male","birthDate":"1990-01-01"}'
```

#### 5. Eliminar Paciente
```bash
# PowerShell
Invoke-WebRequest -Uri "http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient/{id}" -Method DELETE -UseBasicParsing

# cURL
curl -X DELETE http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient/{id}
```

### Verificar Datos en MySQL

```bash
# Acceder a MySQL
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root

# Ver datos guardados
mysql> USE hapifhir;
mysql> SELECT * FROM patients;
mysql> DESCRIBE patients;
```

### Estructura de Archivos del Proyecto

```
C:\wamp64\www\hapi\
├── src/main/java/org/hapifhir/server/
│   ├── HapiFhirServerApplication.java    # Aplicación principal
│   ├── controller/
│   │   └── FhirController.java           # Controlador FHIR con MySQL
│   ├── entity/
│   │   └── Patient.java                  # Entidad JPA para pacientes
│   ├── repository/
│   │   └── PatientRepository.java        # Repositorio JPA
│   └── config/
│       ├── DatabaseConfig.java           # Configuración JPA/MySQL
│       ├── SecurityConfig.java           # Configuración OAuth2
│       └── FhirConfig.java               # Configuración FHIR
├── src/main/resources/
│   └── application.yml                   # Configuración principal (MySQL)
├── target/
│   └── hapi-fhir-server-1.0.0.jar       # JAR ejecutable
├── pom.xml                               # Dependencias Maven (MySQL + JPA)
├── .gitignore                            # Archivos ignorados por Git
├── install.bat                           # Script instalación completa
├── start.bat                             # Script inicio servidor
├── test-mysql.bat                        # Script prueba conexión MySQL
├── GUIA_INSTALACION.md                   # Esta guía actualizada
└── README.md                             # Documentación del proyecto

# Archivos NO incluidos en Git (se descargan automáticamente):
├── lib/                                  # Librerías JAR (descargadas por Maven)
├── javadoc/                              # Documentación JAR (descargar manualmente)
│   └── hapi-fhir-structures-dstu3-8.4.0-javadoc.jar
└── data/                                 # Base de datos (creada automáticamente)
```

### 📁 Archivos que NO están en Git

**Por qué no están incluidos:**
- **Archivos JAR grandes**: ~563 MB de archivos JAR (275 archivos)
- **Archivos generados**: Los archivos en `target/` y `data/` se generan automáticamente
- **Archivos temporales**: Logs y archivos de configuración local

**Cómo obtenerlos:**
1. **Librerías (257 archivos, ~283 MB)**: ✅ Maven las descarga automáticamente con `mvn clean package`
2. **Javadoc (9 archivos, ~278 MB)**: 📥 Descargar manualmente desde GitHub releases (OPCIONAL - solo para documentación local)
3. **Sources (9 archivos, ~2.6 MB)**: 📥 Descargar manualmente si necesitas el código fuente (OPCIONAL)
4. **Base de datos**: ✅ Se crea automáticamente al iniciar el servidor

**💡 Nota importante**: Los archivos javadoc y sources NO son necesarios para ejecutar el servidor FHIR. Solo descárgalos si necesitas consultar la documentación o código fuente localmente.

**⚠️ Archivos más grandes que requieren descarga manual:**
- `hapi-fhir-structures-r4-8.4.0-javadoc.jar` (131 MB)
- `hapi-fhir-structures-dstu3-8.4.0-javadoc.jar` (86 MB)
- `hapi-fhir-structures-hl7org-dstu2-8.4.0-javadoc.jar` (35 MB)

## Troubleshooting

### Problemas Comunes

#### 1. Java no reconocido
**Síntoma**: `'java' no se reconoce como nombre de un cmdlet`

**Soluciones**:
```bash
# Verificar si Java está instalado
Get-ChildItem "C:\Program Files\Java" -ErrorAction SilentlyContinue

# Si está instalado pero no en PATH, agregar manualmente
# Abrir Variables de entorno del sistema y agregar:
# JAVA_HOME = C:\Program Files\Java\jdk-21.0.8
# PATH = %PATH%;%JAVA_HOME%\bin

# Reiniciar PowerShell después de cambiar variables de entorno
```

#### 2. Versión incorrecta de Java
**Síntoma**: Error de compilación o ejecución

**Verificar versión**:
```bash
java -version
# Debe mostrar versión 21 o superior
```

**Soluciones**:
- Instalar Java 21 LTS desde https://adoptium.net/
- Desinstalar versiones anteriores si causan conflictos
- Verificar que JAVA_HOME apunte a la versión correcta

#### 3. Maven no reconocido
**Síntoma**: `'mvn' no se reconoce como nombre de un cmdlet`

**Soluciones**:
```bash
# Instalar Maven manualmente
# 1. Descargar desde https://maven.apache.org/download.cgi
# 2. Extraer a C:\Program Files\Apache\maven
# 3. Configurar variables de entorno:
#    MAVEN_HOME = C:\Program Files\Apache\maven\apache-maven-3.9.x
#    PATH = %PATH%;%MAVEN_HOME%\bin
```

#### 4. MySQL no conecta
**Síntoma**: `ERROR 2003 (HY000): Can't connect to MySQL server on 'localhost:3306'`

**Soluciones**:
```bash
# 1. Verificar que WAMP64 esté ejecutándose (icono verde)
# 2. Iniciar WAMP64 desde el escritorio
# 3. Verificar que MySQL esté iniciado en WAMP64
# 4. Probar conexión:
.\test-mysql.bat
```

#### 5. Puerto 8080 ocupado
**Síntoma**: `Port 8080 was already in use`

**Soluciones**:
```bash
# Cambiar puerto en application.yml
server:
  port: 8081

# O matar proceso que usa el puerto
netstat -ano | findstr :8080
taskkill /PID <PID_NUMBER> /F
```

#### 6. Error de memoria insuficiente
**Síntoma**: `OutOfMemoryError`

**Soluciones**:
```bash
# Aumentar memoria JVM en start.bat
java -Xmx2g -Xms1g -jar target/hapi-fhir-server-1.0.0.jar
```

#### 7. Error de conexión a base de datos
**Síntoma**: `Connection refused` o `Access denied`

**Soluciones**:
- Verificar que MySQL esté ejecutándose en WAMP64
- Revisar credenciales en `application.yml`
- Verificar que la base de datos `hapifhir` exista
- Probar conexión manual: `.\test-mysql.bat`

#### 8. Error de permisos en Windows
**Síntoma**: Error al crear directorios o escribir archivos

**Soluciones**:
```bash
# Ejecutar PowerShell como Administrador
# O cambiar permisos de la carpeta
icacls "C:\wamp64\www\hapi" /grant Everyone:F /T
```

#### 9. Error de dependencias Maven
**Síntoma**: `Could not resolve dependencies`

**Soluciones**:
```bash
# Limpiar cache de Maven
mvn clean
mvn dependency:purge-local-repository

# Recompilar
mvn clean package -DskipTests
```

#### 10. Error de JPA/Hibernate
**Síntoma**: `EntityManagerFactory` o errores de dialecto

**Soluciones**:
- Verificar configuración en `application.yml`
- Revisar que las entidades estén anotadas correctamente
- Verificar que el repositorio extienda `JpaRepository`

### Logs de la Aplicación

Los logs se muestran en la consola durante la ejecución:
- **Hibernate SQL**: Consultas SQL ejecutadas
- **Spring Boot**: Logs de la aplicación
- **MySQL**: Conexiones y transacciones

### Reiniciar el Servidor

```bash
# Detener: Ctrl+C en la consola del servidor
# Reiniciar:
.\start.bat

# O manualmente:
java -jar target/hapi-fhir-server-1.0.0.jar
```

### Backup de Base de Datos MySQL

#### Backup Manual
```bash
# Backup completo
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysqldump.exe" -u root hapifhir > backup_hapifhir.sql

# Backup solo estructura
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysqldump.exe" -u root --no-data hapifhir > structure_hapifhir.sql

# Backup solo datos
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysqldump.exe" -u root --no-create-info hapifhir > data_hapifhir.sql
```

#### Restore
```bash
# Restore completo
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root hapifhir < backup_hapifhir.sql

# Restore solo datos
"C:\wamp64\bin\mysql\mysql9.1.0\bin\mysql.exe" -u root hapifhir < data_hapifhir.sql
```

## ✅ Instalación Completada

**¡Felicidades! El servidor HAPI FHIR con MySQL se ha instalado exitosamente.**

### Estado de la Instalación:
- ✅ **Java 21.0.8** instalado y configurado
- ✅ **Maven 3.9.11** instalado y configurado  
- ✅ **MySQL 9.1.0** funcionando con WAMP64
- ✅ **Base de datos `hapifhir`** creada automáticamente
- ✅ **Tabla `patients`** creada por JPA/Hibernate
- ✅ **Proyecto compilado** exitosamente
- ✅ **JAR ejecutable** generado: `target/hapi-fhir-server-1.0.0.jar` (171MB)
- ✅ **Persistencia MySQL** configurada y funcionando
- ✅ **OAuth2** configurado para autenticación
- ✅ **Archivos críticos** incluidos (application.yml, SecurityConfig.java, HealthController.java)

### Próximo Paso: Iniciar el Servidor
```bash
# Iniciar el servidor FHIR con MySQL
.\start.bat

# Verificar que esté funcionando
Invoke-WebRequest -Uri "http://localhost:8080/hapi-fhir-jpaserver/fhir/" -UseBasicParsing
```

### URLs del Servidor:
- **Servidor FHIR**: http://localhost:8080/hapi-fhir-jpaserver/fhir/
- **Metadatos**: http://localhost:8080/hapi-fhir-jpaserver/fhir/metadata
- **Health Check**: http://localhost:8080/hapi-fhir-jpaserver/actuator/health
- **MySQL**: Puerto 3306 (WAMP64)

## Soporte

Para problemas adicionales:
1. Revisar los logs en la consola del servidor
2. Verificar la configuración en `application.yml`
3. Probar conexión MySQL: `.\test-mysql.bat`
4. Consultar la documentación de HAPI FHIR: https://hapifhir.io/
5. Revisar la documentación de Spring Security OAuth2
6. Verificar documentación de MySQL: https://dev.mysql.com/doc/

---

**Versión**: 1.0.0  
**Última actualización**: 11 de Septiembre 2025  
**Compatibilidad**: HAPI FHIR 8.4.0, Spring Boot 3.3.0, MySQL 9.1.0  
**Base de datos**: MySQL con WAMP64 (Persistencia real)