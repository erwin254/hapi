package org.hapifhir.server.entity;

import jakarta.persistence.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.LocalDateTime;

/**
 * Entidad Observation para FHIR R4
 */
@Entity
@Table(name = "observations")
public class Observation {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "fhir_id", unique = true, nullable = false)
    private String fhirId;
    
    @Column(name = "status")
    private String status;
    
    @Column(name = "category")
    private String category;
    
    @Column(name = "code")
    private String code;
    
    @Column(name = "display")
    private String display;
    
    @Column(name = "value_quantity")
    private String valueQuantity;
    
    @Column(name = "value_unit")
    private String valueUnit;
    
    @Column(name = "patient_reference")
    private String patientReference;
    
    @Column(name = "effective_date")
    private String effectiveDate;
    
    @Column(name = "issued_date")
    private String issuedDate;
    
    @CreationTimestamp
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @UpdateTimestamp
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    // Constructors
    public Observation() {}
    
    public Observation(String fhirId, String status, String category, String code) {
        this.fhirId = fhirId;
        this.status = status;
        this.category = category;
        this.code = code;
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getFhirId() {
        return fhirId;
    }
    
    public void setFhirId(String fhirId) {
        this.fhirId = fhirId;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public String getCategory() {
        return category;
    }
    
    public void setCategory(String category) {
        this.category = category;
    }
    
    public String getCode() {
        return code;
    }
    
    public void setCode(String code) {
        this.code = code;
    }
    
    public String getDisplay() {
        return display;
    }
    
    public void setDisplay(String display) {
        this.display = display;
    }
    
    public String getValueQuantity() {
        return valueQuantity;
    }
    
    public void setValueQuantity(String valueQuantity) {
        this.valueQuantity = valueQuantity;
    }
    
    public String getValueUnit() {
        return valueUnit;
    }
    
    public void setValueUnit(String valueUnit) {
        this.valueUnit = valueUnit;
    }
    
    public String getPatientReference() {
        return patientReference;
    }
    
    public void setPatientReference(String patientReference) {
        this.patientReference = patientReference;
    }
    
    public String getEffectiveDate() {
        return effectiveDate;
    }
    
    public void setEffectiveDate(String effectiveDate) {
        this.effectiveDate = effectiveDate;
    }
    
    public String getIssuedDate() {
        return issuedDate;
    }
    
    public void setIssuedDate(String issuedDate) {
        this.issuedDate = issuedDate;
    }
    
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
    
    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }
}
