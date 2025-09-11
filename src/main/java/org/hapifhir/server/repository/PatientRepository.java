package org.hapifhir.server.repository;

import org.hapifhir.server.entity.Patient;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PatientRepository extends JpaRepository<Patient, String> {
    
    // Métodos básicos ya incluidos en JpaRepository:
    // - save(Patient patient)
    // - findById(String id)
    // - findAll()
    // - deleteById(String id)
    // - count()
}
