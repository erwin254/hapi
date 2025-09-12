package org.hapifhir.server.repository;

import org.hapifhir.server.entity.Observation;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Repositorio para la entidad Observation
 */
@Repository
public interface ObservationRepository extends JpaRepository<Observation, Long> {
    
    /**
     * Buscar observación por FHIR ID
     */
    Optional<Observation> findByFhirId(String fhirId);
    
    /**
     * Buscar observaciones por estado
     */
    List<Observation> findByStatus(String status);
    
    /**
     * Buscar observaciones por categoría
     */
    List<Observation> findByCategory(String category);
    
    /**
     * Buscar observaciones por código
     */
    List<Observation> findByCode(String code);
    
    /**
     * Buscar observaciones por paciente
     */
    List<Observation> findByPatientReference(String patientReference);
    
    /**
     * Buscar observaciones por código y paciente
     */
    List<Observation> findByCodeAndPatientReference(String code, String patientReference);
    
    /**
     * Verificar si existe una observación con FHIR ID
     */
    boolean existsByFhirId(String fhirId);
}
