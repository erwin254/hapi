# 🏥 Servidor HAPI FHIR - Instalación Rápida

## 🚀 Instalación en 4 Pasos

### Paso 1: Descargar Distribución Oficial
```bash
# Descargar desde GitHub releases:
# https://github.com/hapifhir/hapi-fhir/releases/download/v8.4.0/hapi-fhir-8.4.0-standard-distribution.zip
# Colocar el archivo en la carpeta Downloads
```

### Paso 2: Ejecutar Instalación Automática
```bash
# Ejecutar el script de instalación
.\install-hapi-fhir.bat
```

### Paso 3: Configurar MySQL (Opcional)
```bash
# Si quieres usar MySQL en lugar de H2
.\setup-mysql-config.bat
```

### Paso 4: Iniciar Servidor
```bash
# Iniciar el servidor HAPI FHIR
.\start-hapi-fhir.bat
```

## ✅ Requisitos Previos

- **Java 17+** (verificado con Java 21.0.8)
- **Apache Maven** (verificado con Maven 3.9.11)
- **WAMP64** con MySQL (opcional, para persistencia)

## 🌐 URLs del Servidor

Una vez iniciado el servidor:

- **Servidor FHIR**: http://localhost:8080/fhir/
- **Metadatos**: http://localhost:8080/fhir/metadata
- **Console H2**: http://localhost:8080/h2-console
- **Health Check**: http://localhost:8080/actuator/health

## 📋 Scripts Incluidos

| Script | Descripción |
|--------|-------------|
| `install-hapi-fhir.bat` | Instalación automática desde distribución oficial |
| `setup-mysql-config.bat` | Configuración automática de MySQL |
| `start-hapi-fhir.bat` | Inicio del servidor HAPI FHIR |
| `test-mysql.bat` | Prueba de conexión a MySQL |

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
# Compilar el proyecto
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