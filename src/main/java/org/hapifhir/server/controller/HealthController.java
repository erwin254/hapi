package org.hapifhir.server.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.Instant;
import java.util.HashMap;
import java.util.Map;

/**
 * Controlador para endpoints de salud y estado del servidor
 */
@RestController
public class HealthController {

    @GetMapping("/health")
    public Map<String, Object> health() {
        Map<String, Object> response = new HashMap<>();
        response.put("status", "UP");
        response.put("timestamp", Instant.now().toString());
        response.put("service", "HAPI FHIR Server");
        response.put("version", "1.0.0");
        return response;
    }

    @GetMapping("/")
    public Map<String, Object> root() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "HAPI FHIR Server está funcionando");
        response.put("version", "1.0.0");
        response.put("timestamp", Instant.now().toString());
        response.put("health_url", "/health");
        response.put("h2_console", "/h2-console");
        return response;
    }
}
