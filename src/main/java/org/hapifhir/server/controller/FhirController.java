package org.hapifhir.server.controller;

import org.hapifhir.server.entity.*;
import org.hapifhir.server.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

/**
 * Controlador principal para endpoints FHIR R4
 */
@RestController
@RequestMapping("/fhir")
public class FhirController {
    
    @Autowired
    private PatientRepository patientRepository;
    
    @Autowired
    private ObservationRepository observationRepository;
    
    @Autowired
    private OrganizationRepository organizationRepository;
    
    /**
     * Endpoint de metadatos FHIR
     */
    @GetMapping("/metadata")
    public ResponseEntity<Map<String, Object>> getMetadata() {
        Map<String, Object> metadata = new HashMap<>();
        metadata.put("resourceType", "CapabilityStatement");
        metadata.put("status", "active");
        metadata.put("date", LocalDateTime.now().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME));
        metadata.put("kind", "instance");
        metadata.put("software", Map.of(
            "name", "HAPI FHIR Server",
            "version", "1.0.0"
        ));
        metadata.put("fhirVersion", "4.0.1");
        metadata.put("format", Arrays.asList("application/fhir+json", "application/fhir+xml"));
        metadata.put("rest", Arrays.asList(Map.of(
            "mode", "server",
            "resource", Arrays.asList(
                Map.of("type", "Patient", "interaction", Arrays.asList(
                    Map.of("code", "read"),
                    Map.of("code", "search-type"),
                    Map.of("code", "create"),
                    Map.of("code", "update"),
                    Map.of("code", "delete")
                )),
                Map.of("type", "Observation", "interaction", Arrays.asList(
                    Map.of("code", "read"),
                    Map.of("code", "search-type"),
                    Map.of("code", "create"),
                    Map.of("code", "update"),
                    Map.of("code", "delete")
                )),
                Map.of("type", "Organization", "interaction", Arrays.asList(
                    Map.of("code", "read"),
                    Map.of("code", "search-type"),
                    Map.of("code", "create"),
                    Map.of("code", "update"),
                    Map.of("code", "delete")
                ))
            )
        )));
        
        return ResponseEntity.ok(metadata);
    }
    
    // ==================== PATIENT ENDPOINTS ====================
    
    /**
     * Crear un nuevo paciente
     */
    @PostMapping("/Patient")
    public ResponseEntity<Map<String, Object>> createPatient(@RequestBody Map<String, Object> patientData) {
        try {
            Patient patient = new Patient();
            patient.setFhirId("patient-" + System.currentTimeMillis());
            patient.setActive(true);
            
            if (patientData.containsKey("name")) {
                List<Map<String, Object>> names = (List<Map<String, Object>>) patientData.get("name");
                if (!names.isEmpty()) {
                    Map<String, Object> name = names.get(0);
                    if (name.containsKey("family")) {
                        patient.setFamilyName((String) name.get("family"));
                    }
                    if (name.containsKey("given")) {
                        List<String> given = (List<String>) name.get("given");
                        if (!given.isEmpty()) {
                            patient.setGivenName(given.get(0));
                        }
                    }
                }
            }
            
            if (patientData.containsKey("gender")) {
                patient.setGender((String) patientData.get("gender"));
            }
            
            if (patientData.containsKey("birthDate")) {
                patient.setBirthDate((String) patientData.get("birthDate"));
            }
            
            if (patientData.containsKey("telecom")) {
                List<Map<String, Object>> telecom = (List<Map<String, Object>>) patientData.get("telecom");
                for (Map<String, Object> contact : telecom) {
                    String system = (String) contact.get("system");
                    if ("phone".equals(system)) {
                        patient.setPhone((String) contact.get("value"));
                    } else if ("email".equals(system)) {
                        patient.setEmail((String) contact.get("value"));
                    }
                }
            }
            
            patientRepository.save(patient);
            
            Map<String, Object> response = createPatientResponse(patient);
            return ResponseEntity.status(HttpStatus.CREATED).body(response);
            
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(Map.of("error", e.getMessage()));
        }
    }
    
    /**
     * Obtener un paciente por ID
     */
    @GetMapping("/Patient/{id}")
    public ResponseEntity<Map<String, Object>> getPatient(@PathVariable String id) {
        Optional<Patient> patient = patientRepository.findByFhirId(id);
        if (patient.isPresent()) {
            return ResponseEntity.ok(createPatientResponse(patient.get()));
        } else {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Patient not found"));
        }
    }
    
    /**
     * Buscar pacientes
     */
    @GetMapping("/Patient")
    public ResponseEntity<Map<String, Object>> searchPatients(
            @RequestParam(required = false) String name,
            @RequestParam(required = false) String gender) {
        
        List<Patient> patients;
        
        if (name != null && !name.isEmpty()) {
            patients = patientRepository.findByNameContaining(name);
        } else if (gender != null && !gender.isEmpty()) {
            patients = patientRepository.findByGender(gender);
        } else {
            patients = patientRepository.findAll();
        }
        
        Map<String, Object> response = new HashMap<>();
        response.put("resourceType", "Bundle");
        response.put("type", "searchset");
        response.put("total", patients.size());
        
        List<Map<String, Object>> entries = new ArrayList<>();
        for (Patient patient : patients) {
            Map<String, Object> entry = new HashMap<>();
            entry.put("resource", createPatientResponse(patient));
            entries.add(entry);
        }
        response.put("entry", entries);
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * Actualizar un paciente
     */
    @PutMapping("/Patient/{id}")
    public ResponseEntity<Map<String, Object>> updatePatient(@PathVariable String id, @RequestBody Map<String, Object> patientData) {
        Optional<Patient> existingPatient = patientRepository.findByFhirId(id);
        if (!existingPatient.isPresent()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Patient not found"));
        }
        
        try {
            Patient patient = existingPatient.get();
            
            if (patientData.containsKey("name")) {
                List<Map<String, Object>> names = (List<Map<String, Object>>) patientData.get("name");
                if (!names.isEmpty()) {
                    Map<String, Object> name = names.get(0);
                    if (name.containsKey("family")) {
                        patient.setFamilyName((String) name.get("family"));
                    }
                    if (name.containsKey("given")) {
                        List<String> given = (List<String>) name.get("given");
                        if (!given.isEmpty()) {
                            patient.setGivenName(given.get(0));
                        }
                    }
                }
            }
            
            if (patientData.containsKey("gender")) {
                patient.setGender((String) patientData.get("gender"));
            }
            
            if (patientData.containsKey("birthDate")) {
                patient.setBirthDate((String) patientData.get("birthDate"));
            }
            
            patientRepository.save(patient);
            
            Map<String, Object> response = createPatientResponse(patient);
            return ResponseEntity.ok(response);
            
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(Map.of("error", e.getMessage()));
        }
    }
    
    /**
     * Eliminar un paciente
     */
    @DeleteMapping("/Patient/{id}")
    public ResponseEntity<Map<String, Object>> deletePatient(@PathVariable String id) {
        Optional<Patient> patient = patientRepository.findByFhirId(id);
        if (patient.isPresent()) {
            patientRepository.delete(patient.get());
            return ResponseEntity.noContent().build();
        } else {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Patient not found"));
        }
    }
    
    // ==================== OBSERVATION ENDPOINTS ====================
    
    /**
     * Crear una nueva observación
     */
    @PostMapping("/Observation")
    public ResponseEntity<Map<String, Object>> createObservation(@RequestBody Map<String, Object> observationData) {
        try {
            Observation observation = new Observation();
            observation.setFhirId("observation-" + System.currentTimeMillis());
            observation.setStatus("final");
            
            if (observationData.containsKey("status")) {
                observation.setStatus((String) observationData.get("status"));
            }
            
            if (observationData.containsKey("category")) {
                List<Map<String, Object>> categories = (List<Map<String, Object>>) observationData.get("category");
                if (!categories.isEmpty()) {
                    Map<String, Object> category = categories.get(0);
                    if (category.containsKey("coding")) {
                        List<Map<String, Object>> codings = (List<Map<String, Object>>) category.get("coding");
                        if (!codings.isEmpty()) {
                            observation.setCategory((String) codings.get(0).get("code"));
                        }
                    }
                }
            }
            
            if (observationData.containsKey("code")) {
                Map<String, Object> code = (Map<String, Object>) observationData.get("code");
                if (code.containsKey("coding")) {
                    List<Map<String, Object>> codings = (List<Map<String, Object>>) code.get("coding");
                    if (!codings.isEmpty()) {
                        Map<String, Object> coding = codings.get(0);
                        observation.setCode((String) coding.get("code"));
                        observation.setDisplay((String) coding.get("display"));
                    }
                }
            }
            
            if (observationData.containsKey("subject")) {
                Map<String, Object> subject = (Map<String, Object>) observationData.get("subject");
                observation.setPatientReference((String) subject.get("reference"));
            }
            
            if (observationData.containsKey("valueQuantity")) {
                Map<String, Object> valueQuantity = (Map<String, Object>) observationData.get("valueQuantity");
                observation.setValueQuantity((String) valueQuantity.get("value"));
                observation.setValueUnit((String) valueQuantity.get("unit"));
            }
            
            observationRepository.save(observation);
            
            Map<String, Object> response = createObservationResponse(observation);
            return ResponseEntity.status(HttpStatus.CREATED).body(response);
            
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(Map.of("error", e.getMessage()));
        }
    }
    
    /**
     * Obtener una observación por ID
     */
    @GetMapping("/Observation/{id}")
    public ResponseEntity<Map<String, Object>> getObservation(@PathVariable String id) {
        Optional<Observation> observation = observationRepository.findByFhirId(id);
        if (observation.isPresent()) {
            return ResponseEntity.ok(createObservationResponse(observation.get()));
        } else {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Observation not found"));
        }
    }
    
    /**
     * Buscar observaciones
     */
    @GetMapping("/Observation")
    public ResponseEntity<Map<String, Object>> searchObservations(
            @RequestParam(required = false) String patient,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String code) {
        
        List<Observation> observations;
        
        if (patient != null && !patient.isEmpty()) {
            observations = observationRepository.findByPatientReference(patient);
        } else if (category != null && !category.isEmpty()) {
            observations = observationRepository.findByCategory(category);
        } else if (code != null && !code.isEmpty()) {
            observations = observationRepository.findByCode(code);
        } else {
            observations = observationRepository.findAll();
        }
        
        Map<String, Object> response = new HashMap<>();
        response.put("resourceType", "Bundle");
        response.put("type", "searchset");
        response.put("total", observations.size());
        
        List<Map<String, Object>> entries = new ArrayList<>();
        for (Observation observation : observations) {
            Map<String, Object> entry = new HashMap<>();
            entry.put("resource", createObservationResponse(observation));
            entries.add(entry);
        }
        response.put("entry", entries);
        
        return ResponseEntity.ok(response);
    }
    
    // ==================== ORGANIZATION ENDPOINTS ====================
    
    /**
     * Crear una nueva organización
     */
    @PostMapping("/Organization")
    public ResponseEntity<Map<String, Object>> createOrganization(@RequestBody Map<String, Object> organizationData) {
        try {
            Organization organization = new Organization();
            organization.setFhirId("organization-" + System.currentTimeMillis());
            organization.setActive(true);
            
            if (organizationData.containsKey("name")) {
                organization.setName((String) organizationData.get("name"));
            }
            
            if (organizationData.containsKey("type")) {
                List<Map<String, Object>> types = (List<Map<String, Object>>) organizationData.get("type");
                if (!types.isEmpty()) {
                    Map<String, Object> type = types.get(0);
                    if (type.containsKey("coding")) {
                        List<Map<String, Object>> codings = (List<Map<String, Object>>) type.get("coding");
                        if (!codings.isEmpty()) {
                            organization.setType((String) codings.get(0).get("code"));
                        }
                    }
                }
            }
            
            organizationRepository.save(organization);
            
            Map<String, Object> response = createOrganizationResponse(organization);
            return ResponseEntity.status(HttpStatus.CREATED).body(response);
            
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(Map.of("error", e.getMessage()));
        }
    }
    
    /**
     * Obtener una organización por ID
     */
    @GetMapping("/Organization/{id}")
    public ResponseEntity<Map<String, Object>> getOrganization(@PathVariable String id) {
        Optional<Organization> organization = organizationRepository.findByFhirId(id);
        if (organization.isPresent()) {
            return ResponseEntity.ok(createOrganizationResponse(organization.get()));
        } else {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("error", "Organization not found"));
        }
    }
    
    /**
     * Buscar organizaciones
     */
    @GetMapping("/Organization")
    public ResponseEntity<Map<String, Object>> searchOrganizations(
            @RequestParam(required = false) String name,
            @RequestParam(required = false) String type) {
        
        List<Organization> organizations;
        
        if (name != null && !name.isEmpty()) {
            organizations = organizationRepository.findByNameContaining(name);
        } else if (type != null && !type.isEmpty()) {
            organizations = organizationRepository.findByType(type);
        } else {
            organizations = organizationRepository.findAll();
        }
        
        Map<String, Object> response = new HashMap<>();
        response.put("resourceType", "Bundle");
        response.put("type", "searchset");
        response.put("total", organizations.size());
        
        List<Map<String, Object>> entries = new ArrayList<>();
        for (Organization organization : organizations) {
            Map<String, Object> entry = new HashMap<>();
            entry.put("resource", createOrganizationResponse(organization));
            entries.add(entry);
        }
        response.put("entry", entries);
        
        return ResponseEntity.ok(response);
    }
    
    // ==================== HELPER METHODS ====================
    
    private Map<String, Object> createPatientResponse(Patient patient) {
        Map<String, Object> response = new HashMap<>();
        response.put("resourceType", "Patient");
        response.put("id", patient.getFhirId());
        response.put("active", patient.getActive());
        
        if (patient.getFamilyName() != null || patient.getGivenName() != null) {
            List<Map<String, Object>> names = new ArrayList<>();
            Map<String, Object> name = new HashMap<>();
            
            if (patient.getFamilyName() != null) {
                name.put("family", patient.getFamilyName());
            }
            
            if (patient.getGivenName() != null) {
                name.put("given", Arrays.asList(patient.getGivenName()));
            }
            
            names.add(name);
            response.put("name", names);
        }
        
        if (patient.getGender() != null) {
            response.put("gender", patient.getGender());
        }
        
        if (patient.getBirthDate() != null) {
            response.put("birthDate", patient.getBirthDate());
        }
        
        if (patient.getPhone() != null || patient.getEmail() != null) {
            List<Map<String, Object>> telecom = new ArrayList<>();
            
            if (patient.getPhone() != null) {
                Map<String, Object> phone = new HashMap<>();
                phone.put("system", "phone");
                phone.put("value", patient.getPhone());
                telecom.add(phone);
            }
            
            if (patient.getEmail() != null) {
                Map<String, Object> email = new HashMap<>();
                email.put("system", "email");
                email.put("value", patient.getEmail());
                telecom.add(email);
            }
            
            response.put("telecom", telecom);
        }
        
        return response;
    }
    
    private Map<String, Object> createObservationResponse(Observation observation) {
        Map<String, Object> response = new HashMap<>();
        response.put("resourceType", "Observation");
        response.put("id", observation.getFhirId());
        response.put("status", observation.getStatus());
        
        if (observation.getCategory() != null) {
            List<Map<String, Object>> categories = new ArrayList<>();
            Map<String, Object> category = new HashMap<>();
            category.put("coding", Arrays.asList(Map.of("code", observation.getCategory())));
            categories.add(category);
            response.put("category", categories);
        }
        
        if (observation.getCode() != null) {
            Map<String, Object> code = new HashMap<>();
            Map<String, Object> coding = new HashMap<>();
            coding.put("code", observation.getCode());
            if (observation.getDisplay() != null) {
                coding.put("display", observation.getDisplay());
            }
            code.put("coding", Arrays.asList(coding));
            response.put("code", code);
        }
        
        if (observation.getPatientReference() != null) {
            Map<String, Object> subject = new HashMap<>();
            subject.put("reference", observation.getPatientReference());
            response.put("subject", subject);
        }
        
        if (observation.getValueQuantity() != null) {
            Map<String, Object> valueQuantity = new HashMap<>();
            valueQuantity.put("value", observation.getValueQuantity());
            if (observation.getValueUnit() != null) {
                valueQuantity.put("unit", observation.getValueUnit());
            }
            response.put("valueQuantity", valueQuantity);
        }
        
        return response;
    }
    
    private Map<String, Object> createOrganizationResponse(Organization organization) {
        Map<String, Object> response = new HashMap<>();
        response.put("resourceType", "Organization");
        response.put("id", organization.getFhirId());
        response.put("active", organization.getActive());
        
        if (organization.getName() != null) {
            response.put("name", organization.getName());
        }
        
        if (organization.getType() != null) {
            List<Map<String, Object>> types = new ArrayList<>();
            Map<String, Object> type = new HashMap<>();
            type.put("coding", Arrays.asList(Map.of("code", organization.getType())));
            types.add(type);
            response.put("type", types);
        }
        
        return response;
    }
}
