package org.hapifhir.server;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Aplicación principal del servidor HAPI FHIR
 * 
 * Esta aplicación proporciona un servidor FHIR con las siguientes características:
 * - API REST para recursos FHIR
 * - Autenticación OAuth2
 * - Persistencia con MySQL
 * - Endpoints personalizados para gestión de recursos
 */
@SpringBootApplication
public class HapiFhirServerApplication {

    public static void main(String[] args) {
        SpringApplication.run(HapiFhirServerApplication.class, args);
    }
}
