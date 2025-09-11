package org.hapifhir.server.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.transaction.annotation.EnableTransactionManagement;

/**
 * Configuración de la base de datos MySQL
 */
@Configuration
@EnableJpaRepositories(basePackages = "org.hapifhir.server.repository")
@EnableTransactionManagement
public class DatabaseConfig {
    
    // Configuración de JPA habilitada
    // Las configuraciones específicas están en application.yml
    
}