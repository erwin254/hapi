package org.hapifhir.server;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Aplicación principal del servidor HAPI FHIR
 */
@SpringBootApplication
public class HapiFhirServerApplication {

    public static void main(String[] args) {
        SpringApplication.run(HapiFhirServerApplication.class, args);
    }
}