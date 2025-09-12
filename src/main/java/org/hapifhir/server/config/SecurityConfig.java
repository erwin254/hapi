package org.hapifhir.server.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;

/**
 * Configuración de seguridad para el servidor HAPI FHIR
 */
@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .authorizeHttpRequests(authz -> authz
                // Permitir acceso público a endpoints de salud y raíz
                .requestMatchers("/", "/health", "/actuator/health").permitAll()
                // Permitir acceso a H2 Console para desarrollo
                .requestMatchers("/h2-console/**").permitAll()
                // Permitir acceso público a endpoints FHIR
                .requestMatchers("/fhir/**").permitAll()
                // Todas las demás rutas requieren autenticación
                .anyRequest().authenticated()
            )
            .httpBasic(httpBasic -> {}) // Sintaxis moderna de Spring Security 6.x
            .csrf(csrf -> csrf.disable()) // Sintaxis moderna
            .headers(headers -> headers.frameOptions(frameOptions -> frameOptions.disable())); // Sintaxis moderna para H2 Console

        return http.build();
    }
}
