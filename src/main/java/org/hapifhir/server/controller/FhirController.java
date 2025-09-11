package org.hapifhir.server.controller;

import org.hapifhir.server.entity.Patient;
import org.hapifhir.server.repository.PatientRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.Instant;
import java.util.*;

/**
 * Controlador FHIR con persistencia en MySQL
 */
@RestController
@RequestMapping("/fhir")
@CrossOrigin(origins = "*")
public class FhirController {

    @Autowired
    private PatientRepository patientRepository;

    @GetMapping("/metadata")
    public Map<String, Object> getMetadata() {
        Map<String, Object> metadata = new HashMap<>();
        metadata.put("resourceType", "CapabilityStatement");
        metadata.put("id", "hapi-fhir-server");
        metadata.put("status", "active");
        metadata.put("kind", "instance");
        metadata.put("date", Instant.now().toString());
        metadata.put("publisher", "HAPI FHIR Server");
        metadata.put("software", Map.of(
            "name", "HAPI FHIR Server",
            "version", "1.0.0"
        ));
        metadata.put("fhirVersion", "4.0.1");
        metadata.put("format", Arrays.asList("json", "xml"));
        metadata.put("rest", Arrays.asList(
            Map.of(
                "mode", "server",
                "resource", Arrays.asList(
                    Map.of(
                        "type", "Patient",
                        "interaction", Arrays.asList(
                            Map.of("code", "read"),
                            Map.of("code", "search-type"),
                            Map.of("code", "create"),
                            Map.of("code", "update"),
                            Map.of("code", "delete")
                        )
                    )
                )
            )
        ));
        return metadata;
    }

    @GetMapping("/")
    public Map<String, Object> getRoot() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "HAPI FHIR Server está funcionando");
        response.put("version", "1.0.0");
        response.put("fhir_version", "R4");
        response.put("metadata_url", "/fhir/metadata");
        response.put("timestamp", Instant.now().toString());
        response.put("database", "MySQL");
        return response;
    }

    @GetMapping("/Patient")
    public Map<String, Object> getPatients() {
        List<Patient> patients = patientRepository.findAll();
        
        Map<String, Object> bundle = new HashMap<>();
        bundle.put("resourceType", "Bundle");
        bundle.put("type", "searchset");
        bundle.put("total", patients.size());
        bundle.put("entry", patients.stream()
            .map(patient -> Map.of("resource", patient.toFhirResource()))
            .toArray());
        return bundle;
    }

    @GetMapping("/Patient/{id}")
    public ResponseEntity<Map<String, Object>> getPatient(@PathVariable String id) {
        try {
            Optional<Patient> patientOpt = patientRepository.findById(id);
            if (patientOpt.isEmpty()) {
                Map<String, Object> error = new HashMap<>();
                error.put("resourceType", "OperationOutcome");
                error.put("issue", Arrays.asList(Map.of(
                    "severity", "error",
                    "code", "not-found",
                    "diagnostics", "Patient with ID " + id + " not found"
                )));
                return ResponseEntity.status(404).body(error);
            }
            
            Patient patient = patientOpt.get();
            return ResponseEntity.ok(patient.toFhirResource());
        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("resourceType", "OperationOutcome");
            error.put("issue", Arrays.asList(Map.of(
                "severity", "error",
                "code", "exception",
                "diagnostics", e.getMessage()
            )));
            return ResponseEntity.status(500).body(error);
        }
    }

    @PostMapping("/Patient")
    public ResponseEntity<Map<String, Object>> createPatient(@RequestBody Map<String, Object> patientData) {
        try {
            String id = UUID.randomUUID().toString();
            Patient patient = Patient.fromFhirResource(id, patientData);
            
            Patient savedPatient = patientRepository.save(patient);
            
            return ResponseEntity.status(201).body(savedPatient.toFhirResource());
        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("resourceType", "OperationOutcome");
            error.put("issue", Arrays.asList(Map.of(
                "severity", "error",
                "code", "exception",
                "diagnostics", "Error creating patient: " + e.getMessage()
            )));
            return ResponseEntity.status(500).body(error);
        }
    }

    @PutMapping("/Patient/{id}")
    public ResponseEntity<Map<String, Object>> updatePatient(@PathVariable String id, @RequestBody Map<String, Object> patientData) {
        try {
            Optional<Patient> existingPatientOpt = patientRepository.findById(id);
            if (existingPatientOpt.isEmpty()) {
                Map<String, Object> error = new HashMap<>();
                error.put("resourceType", "OperationOutcome");
                error.put("issue", Arrays.asList(Map.of(
                    "severity", "error",
                    "code", "not-found",
                    "diagnostics", "Patient with ID " + id + " not found"
                )));
                return ResponseEntity.status(404).body(error);
            }
            
            Patient existingPatient = existingPatientOpt.get();
            Patient updatedPatient = Patient.fromFhirResource(id, patientData);
            updatedPatient.setVersionId(String.valueOf(Integer.parseInt(existingPatient.getVersionId()) + 1));
            
            Patient savedPatient = patientRepository.save(updatedPatient);
            
            return ResponseEntity.ok(savedPatient.toFhirResource());
        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("resourceType", "OperationOutcome");
            error.put("issue", Arrays.asList(Map.of(
                "severity", "error",
                "code", "exception",
                "diagnostics", "Error updating patient: " + e.getMessage()
            )));
            return ResponseEntity.status(500).body(error);
        }
    }

    @DeleteMapping("/Patient/{id}")
    public ResponseEntity<Map<String, Object>> deletePatient(@PathVariable String id) {
        try {
            Optional<Patient> patientOpt = patientRepository.findById(id);
            if (patientOpt.isEmpty()) {
                Map<String, Object> error = new HashMap<>();
                error.put("resourceType", "OperationOutcome");
                error.put("issue", Arrays.asList(Map.of(
                    "severity", "error",
                    "code", "not-found",
                    "diagnostics", "Patient with ID " + id + " not found"
                )));
                return ResponseEntity.status(404).body(error);
            }
            
            patientRepository.deleteById(id);
            
            Map<String, Object> response = new HashMap<>();
            response.put("resourceType", "OperationOutcome");
            response.put("issue", Arrays.asList(Map.of(
                "severity", "information",
                "code", "informational",
                "diagnostics", "Patient " + id + " deleted successfully"
            )));
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, Object> error = new HashMap<>();
            error.put("resourceType", "OperationOutcome");
            error.put("issue", Arrays.asList(Map.of(
                "severity", "error",
                "code", "exception",
                "diagnostics", "Error deleting patient: " + e.getMessage()
            )));
            return ResponseEntity.status(500).body(error);
        }
    }

    @GetMapping("/actuator/health")
    public Map<String, Object> health() {
        Map<String, Object> health = new HashMap<>();
        health.put("status", "UP");
        health.put("timestamp", Instant.now().toString());
        health.put("details", Map.of(
            "server", "HAPI FHIR Server",
            "version", "1.0.0",
            "fhir_version", "R4",
            "database", "MySQL",
            "total_patients", patientRepository.count()
        ));
        return health;
    }
}