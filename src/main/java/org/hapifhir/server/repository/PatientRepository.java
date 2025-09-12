package org.hapifhir.server.repository;

import org.hapifhir.server.entity.Patient;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Repositorio para la entidad Patient
 */
@Repository
public interface PatientRepository extends JpaRepository<Patient, Long> {
    
    /**
     * Buscar paciente por FHIR ID
     */
    Optional<Patient> findByFhirId(String fhirId);
    
    /**
     * Buscar pacientes activos
     */
    List<Patient> findByActiveTrue();
    
    /**
     * Buscar pacientes por nombre
     */
    @Query("SELECT p FROM Patient p WHERE p.familyName LIKE %:name% OR p.givenName LIKE %:name%")
    List<Patient> findByNameContaining(@Param("name") String name);
    
    /**
     * Buscar pacientes por género
     */
    List<Patient> findByGender(String gender);
    
    /**
     * Verificar si existe un paciente con FHIR ID
     */
    boolean existsByFhirId(String fhirId);
}
