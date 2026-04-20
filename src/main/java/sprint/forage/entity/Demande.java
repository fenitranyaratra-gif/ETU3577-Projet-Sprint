package sprint.forage.entity;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;

@Entity
@Table(name = "demande")
public class Demande {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "iddemande")
    private Long idDemande;
    
    @JsonBackReference
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idclient", nullable = false)
    private Client client;
    
    @Column(name = "lieu", length = 255)
    private String lieu;
    
    @Column(name = "adresse", columnDefinition = "TEXT")
    private String adresse;
    
    @Column(name = "district", length = 100)
    private String district;
    
    @Column(name = "date", nullable = false)
    private LocalDate date;
    
    @OneToMany(mappedBy = "demande", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Devis> devis = new ArrayList<>();  
    
    @JsonManagedReference
    @OneToMany(mappedBy = "demande")
    private List<DemandeStatus> demandeStatuses;
        
    public Demande() {
        this.date = LocalDate.now();
        this.devis = new ArrayList<>();
        this.demandeStatuses = new ArrayList<>();
    }
    public List<DemandeStatus> getDemandeStatusesSorted() {
        if (this.demandeStatuses == null) {
            return new ArrayList<>();
        }
        return this.demandeStatuses.stream()
            .sorted((a, b) -> b.getDate().compareTo(a.getDate()))
            .collect(Collectors.toList());
    }
    public Demande(Client client, String lieu, String adresse, String district) {
        this.client = client;
        this.lieu = lieu;
        this.adresse = adresse;
        this.district = district;
        this.date = LocalDate.now();
        this.devis = new ArrayList<>();
        this.demandeStatuses = new ArrayList<>();
    }
    
    public Long getIdDemande() {
        return idDemande;
    }
    
    public void setIdDemande(Long idDemande) {
        this.idDemande = idDemande;
    }
    
    public Client getClient() {
        return client;
    }
    
    public void setClient(Client client) {
        this.client = client;
    }
    
    public String getLieu() {
        return lieu;
    }
    
    public void setLieu(String lieu) {
        this.lieu = lieu;
    }
    
    public String getAdresse() {
        return adresse;
    }
    
    public void setAdresse(String adresse) {
        this.adresse = adresse;
    }
    
    public String getDistrict() {
        return district;
    }
    
    public void setDistrict(String district) {
        this.district = district;
    }
    
    public LocalDate getDate() {
        return date;
    }
    
    public void setDate(LocalDate date) {
        this.date = date;
    }
    
    public List<Devis> getDevis() {
        return devis;
    }
    
    public void setDevis(List<Devis> devis) {
        this.devis = devis;
    }
    
    public List<DemandeStatus> getDemandeStatuses() {
        return demandeStatuses;
    }
    
    public void setDemandeStatuses(List<DemandeStatus> demandeStatuses) {
        this.demandeStatuses = demandeStatuses;
    }
    public DemandeStatus getStatusesZao() {
        if (demandeStatuses == null || demandeStatuses.size() == 0) {
            return null;
        }

        DemandeStatus max = demandeStatuses.get(0);

        for (DemandeStatus ds : demandeStatuses) {
            if (ds.getIdDemandeStatus() > max.getIdDemandeStatus()) {
                max = ds;
            }
        }

        return max;
    }
    public void addDemandeStatus(DemandeStatus status) {
    if (status != null) {
        this.demandeStatuses.add(status);
        status.setDemande(this);
    }
    
    
}
}