package org.hapifhir.server.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.Map;
import java.util.HashMap;

@Entity
@Table(name = "patients")
public class Patient {
    
    @Id
    @Column(name = "id", length = 64)
    private String id;
    
    @Column(name = "resource_type", nullable = false)
    private String resourceType = "Patient";
    
    @Column(name = "name_family")
    private String nameFamily;
    
    @Column(name = "name_given")
    private String nameGiven;
    
    @Column(name = "gender")
    private String gender;
    
    @Column(name = "birth_date")
    private String birthDate;
    
    @Column(name = "last_updated")
    private LocalDateTime lastUpdated;
    
    @Column(name = "version_id")
    private String versionId;
    
    // Constructores
    public Patient() {
        this.lastUpdated = LocalDateTime.now();
        this.versionId = "1";
    }
    
    public Patient(String id) {
        this();
        this.id = id;
    }
    
    // Métodos de conversión para FHIR
    public Map<String, Object> toFhirResource() {
        Map<String, Object> resource = new HashMap<>();
        resource.put("resourceType", resourceType);
        resource.put("id", id);
        
        // Nombre
        if (nameFamily != null || nameGiven != null) {
            Map<String, Object> name = new HashMap<>();
            if (nameFamily != null) name.put("family", nameFamily);
            if (nameGiven != null) name.put("given", new String[]{nameGiven});
            resource.put("name", new Object[]{name});
        }
        
        if (gender != null) resource.put("gender", gender);
        if (birthDate != null) resource.put("birthDate", birthDate);
        
        // Meta información
        Map<String, Object> meta = new HashMap<>();
        meta.put("lastUpdated", lastUpdated.toString());
        meta.put("versionId", versionId);
        resource.put("meta", meta);
        
        return resource;
    }
    
    public static Patient fromFhirResource(String id, Map<String, Object> resource) {
        Patient patient = new Patient(id);
        
        // Extraer nombre
        if (resource.containsKey("name")) {
            Object nameObj = resource.get("name");
            if (nameObj instanceof Object[]) {
                Object[] names = (Object[]) nameObj;
                if (names.length > 0 && names[0] instanceof Map) {
                    Map<String, Object> name = (Map<String, Object>) names[0];
                    if (name.containsKey("family")) {
                        patient.nameFamily = name.get("family").toString();
                    }
                    if (name.containsKey("given")) {
                        Object givenObj = name.get("given");
                        if (givenObj instanceof Object[]) {
                            Object[] givenArray = (Object[]) givenObj;
                            if (givenArray.length > 0) {
                                patient.nameGiven = givenArray[0].toString();
                            }
                        }
                    }
                }
            }
        }
        
        if (resource.containsKey("gender")) {
            patient.gender = resource.get("gender").toString();
        }
        
        if (resource.containsKey("birthDate")) {
            patient.birthDate = resource.get("birthDate").toString();
        }
        
        return patient;
    }
    
    // Getters y Setters
    public String getId() {
        return id;
    }
    
    public void setId(String id) {
        this.id = id;
    }
    
    public String getResourceType() {
        return resourceType;
    }
    
    public void setResourceType(String resourceType) {
        this.resourceType = resourceType;
    }
    
    public String getNameFamily() {
        return nameFamily;
    }
    
    public void setNameFamily(String nameFamily) {
        this.nameFamily = nameFamily;
    }
    
    public String getNameGiven() {
        return nameGiven;
    }
    
    public void setNameGiven(String nameGiven) {
        this.nameGiven = nameGiven;
    }
    
    public String getGender() {
        return gender;
    }
    
    public void setGender(String gender) {
        this.gender = gender;
    }
    
    public String getBirthDate() {
        return birthDate;
    }
    
    public void setBirthDate(String birthDate) {
        this.birthDate = birthDate;
    }
    
    public LocalDateTime getLastUpdated() {
        return lastUpdated;
    }
    
    public void setLastUpdated(LocalDateTime lastUpdated) {
        this.lastUpdated = lastUpdated;
    }
    
    public String getVersionId() {
        return versionId;
    }
    
    public void setVersionId(String versionId) {
        this.versionId = versionId;
    }
}
