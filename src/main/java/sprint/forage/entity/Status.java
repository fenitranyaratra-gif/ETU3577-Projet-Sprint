package sprint.forage.entity;

import jakarta.persistence.*;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
@Entity
@Table(name = "status")
public class Status {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idstatus")
    private Long idStatus;
    
    @Column(name = "libelle", nullable = false, length = 100, unique = true)
    private String libelle;
    

    public Status() {}
    
    public Status(String libelle) {
        this.libelle = libelle;
    }
    
    // Getters et Setters
    public Long getIdStatus() {
        return idStatus;
    }
    
    public void setIdStatus(Long idStatus) {
        this.idStatus = idStatus;
    }
    
    public String getLibelle() {
        return libelle;
    }
    
    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }

}