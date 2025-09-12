package org.hapifhir.server.repository;

import org.hapifhir.server.entity.Organization;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Repositorio para la entidad Organization
 */
@Repository
public interface OrganizationRepository extends JpaRepository<Organization, Long> {
    
    /**
     * Buscar organización por FHIR ID
     */
    Optional<Organization> findByFhirId(String fhirId);
    
    /**
     * Buscar organizaciones activas
     */
    List<Organization> findByActiveTrue();
    
    /**
     * Buscar organizaciones por nombre
     */
    @Query("SELECT o FROM Organization o WHERE o.name LIKE %:name%")
    List<Organization> findByNameContaining(@Param("name") String name);
    
    /**
     * Buscar organizaciones por tipo
     */
    List<Organization> findByType(String type);
    
    /**
     * Verificar si existe una organización con FHIR ID
     */
    boolean existsByFhirId(String fhirId);
}
