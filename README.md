# Servidor HAPI FHIR con Autenticación OAuth2

Este proyecto implementa un servidor FHIR completo usando HAPI FHIR con autenticación OAuth2 para garantizar la seguridad en el acceso a los recursos médicos.

## 🚀 Características

- ✅ **Servidor FHIR R4** completo con HAPI FHIR 8.4.0
- ✅ **Autenticación OAuth2** con JWT
- ✅ **Base de datos configurable** (H2, PostgreSQL, MySQL)
- ✅ **Interceptores de seguridad** para control de acceso
- ✅ **API REST** estándar FHIR
- ✅ **Documentación completa** incluida

## 📋 Requisitos

- Java 17 o superior
- Apache Maven 3.6 o superior
- 2GB RAM mínimo (4GB recomendado)

## ⚡ Instalación Rápida

### Windows
```bash
# 1. Ejecutar instalación automática
install.bat

# 2. Iniciar servidor
start.bat
```

### Linux/macOS
```bash
# 1. Compilar proyecto
mvn clean package -DskipTests

# 2. Crear directorio de datos
mkdir data

# 3. Iniciar servidor
java -jar target/hapi-fhir-server-1.0.0.jar
```

## 🌐 Acceso al Servidor

Una vez iniciado, el servidor estará disponible en:

- **Servidor FHIR**: http://localhost:8080/hapi-fhir-jpaserver/fhir/
- **Metadatos**: http://localhost:8080/hapi-fhir-jpaserver/fhir/metadata
- **Console H2**: http://localhost:8080/hapi-fhir-jpaserver/h2-console
- **OAuth2 Token**: http://localhost:8080/hapi-fhir-jpaserver/oauth2/token

## 🔐 Autenticación OAuth2

### Cliente por defecto
- **Client ID**: `hapi-client`
- **Client Secret**: `hapi-secret`
- **Scopes**: `fhir-user`, `launch/patient`, `offline_access`

### Obtener token de acceso
```bash
curl -X POST http://localhost:8080/hapi-fhir-jpaserver/oauth2/token \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "grant_type=client_credentials&client_id=hapi-client&client_secret=hapi-secret&scope=fhir-user"
```

### Usar token para acceder a recursos
```bash
curl -X GET http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

## 🗄️ Configuración de Base de Datos

### H2 (Desarrollo - Por defecto)
- **Ubicación**: `./data/hapi_fhir_db.mv.db`
- **Console**: http://localhost:8080/hapi-fhir-jpaserver/h2-console
- **Credenciales**: usuario `sa`, sin contraseña

### PostgreSQL (Producción)
```yaml
# En application.yml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/hapi_fhir
    username: hapi_user
    password: hapi_password
    driver-class-name: org.postgresql.Driver
```

### MySQL (Producción)
```yaml
# En application.yml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/hapi_fhir?useSSL=false&serverTimezone=UTC
    username: hapi_user
    password: hapi_password
    driver-class-name: com.mysql.cj.jdbc.Driver
```

## 📁 Estructura del Proyecto

```
hapi/
├── src/main/java/org/hapifhir/server/
│   ├── HapiFhirServerApplication.java    # Aplicación principal
│   └── config/
│       ├── DatabaseConfig.java           # Configuración BD
│       ├── SecurityConfig.java           # Configuración OAuth2
│       └── FhirConfig.java               # Configuración FHIR
├── src/main/resources/
│   └── application.yml                   # Configuración principal
├── scripts/
│   ├── setup-database.sql                # Scripts de BD
│   └── test-oauth2.bat                   # Pruebas OAuth2
├── data/                                 # Base de datos H2
├── logs/                                 # Logs de aplicación
├── pom.xml                               # Dependencias Maven
├── install.bat                           # Script instalación
├── start.bat                             # Script inicio
├── GUIA_INSTALACION.md                   # Guía detallada
└── README.md                             # Este archivo
```

## 🧪 Pruebas

### Probar autenticación OAuth2
```bash
# Windows
scripts\test-oauth2.bat

# Linux/macOS
./scripts/test-oauth2.sh
```

### Ejemplos de uso FHIR

#### Crear un paciente
```bash
curl -X POST http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient \
  -H "Content-Type: application/fhir+json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{
    "resourceType": "Patient",
    "name": [{"family": "Garcia", "given": ["Juan"]}],
    "gender": "male",
    "birthDate": "1990-01-01"
  }'
```

#### Buscar pacientes
```bash
curl -X GET "http://localhost:8080/hapi-fhir-jpaserver/fhir/Patient?name=Garcia" \
  -H "Authorization: Bearer YOUR_TOKEN"
```

## 🔧 Configuración Avanzada

### Cambiar puerto del servidor
```yaml
# En application.yml
server:
  port: 8081
```

### Configurar cliente OAuth2 personalizado
```yaml
# En application.yml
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

### Ejecutar con perfiles específicos
```bash
# Desarrollo (H2)
java -jar target/hapi-fhir-server-1.0.0.jar --spring.profiles.active=dev

# Producción (PostgreSQL)
java -jar target/hapi-fhir-server-1.0.0.jar --spring.profiles.active=prod

# MySQL
java -jar target/hapi-fhir-server-1.0.0.jar --spring.profiles.active=mysql
```

## 📚 Documentación

- **[Guía de Instalación Completa](GUIA_INSTALACION.md)** - Instrucciones detalladas
- **[HAPI FHIR Documentation](https://hapifhir.io/)** - Documentación oficial
- **[FHIR R4 Specification](https://hl7.org/fhir/R4/)** - Especificación FHIR

## 🆘 Troubleshooting

### Problemas comunes

1. **Puerto 8080 ocupado**: Cambiar puerto en `application.yml`
2. **Error de memoria**: Aumentar memoria JVM con `-Xmx2g`
3. **Error de BD**: Verificar conexión y credenciales
4. **Error OAuth2**: Verificar configuración del cliente

### Logs
Los logs se guardan en `logs/hapi-fhir-server.log`

## 📄 Licencia

Este proyecto está bajo la licencia MIT. Ver el archivo LICENSE para más detalles.

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature
3. Commit tus cambios
4. Push a la rama
5. Abre un Pull Request

## 📞 Soporte

Para soporte técnico:
- Revisar la [guía de instalación](GUIA_INSTALACION.md)
- Consultar los logs en `logs/hapi-fhir-server.log`
- Verificar la documentación de HAPI FHIR

---

**Versión**: 1.0.0  
**HAPI FHIR**: 8.4.0  
**Spring Boot**: 3.3.0



