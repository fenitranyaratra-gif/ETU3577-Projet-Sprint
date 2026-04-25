package sprint.forage.entity;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnore;

@Entity
@Table(name = "demandestatus")
public class DemandeStatus {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "iddemandestatus")
    private Long idDemandeStatus;
    
    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iddemande", nullable = false)
    private Demande demande;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idstatus", nullable = false)
    private Status status;
    
    @Column(name = "date", nullable = false)
    private LocalDateTime date;
    
    @Column(name = "observation", columnDefinition = "TEXT")
    private String observation;

    // Ajoutez getter et setter
    public String getObservation() {
        return observation;
    }

    public void setObservation(String observation) {
        this.observation = observation;
    }
    public DemandeStatus() {
        this.date = LocalDateTime.now();
    }
    
    public DemandeStatus(Demande demande, Status status) {
        this.demande = demande;
        this.status = status;
        this.date = LocalDateTime.now();
    }
    
    public Long getIdDemandeStatus() {
        return idDemandeStatus;
    }
    
    public void setIdDemandeStatus(Long idDemandeStatus) {
        this.idDemandeStatus = idDemandeStatus;
    }
    
    public Demande getDemande() {
        return demande;
    }
    
    public void setDemande(Demande demande) {
        this.demande = demande;
    }
    
    public Status getStatus() {
        return status;
    }
    public String getNomStatus() {
        return status.getLibelle();
    }
    public void setStatus(Status status) {
        this.status = status;
    }
    
    public LocalDateTime getDate() {
        return date;
    }
    
    public void setDate(LocalDateTime date) {
        this.date = date;
    }
}