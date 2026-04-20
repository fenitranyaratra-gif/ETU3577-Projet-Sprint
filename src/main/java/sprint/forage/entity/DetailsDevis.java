package sprint.forage.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "detailsdevis")
public class DetailsDevis {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "iddetailsdevis")
    private Long idDetailsDevis;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "iddevis", nullable = false)
    private Devis devis;
    
    @Column(name = "libelle", nullable = false, length = 255)
    private String libelle;
    
    @Column(name = "prix_unitaire", nullable = false, precision = 15, scale = 2)
    private BigDecimal prixUnitaire;
    
    @Column(name = "quantite", nullable = false)
    private Integer quantite;
    
    @Transient
    private BigDecimal montant;
    
    public DetailsDevis() {}
    
    public DetailsDevis(String libelle, BigDecimal prixUnitaire, Integer quantite) {
        this.libelle = libelle;
        this.prixUnitaire = prixUnitaire;
        this.quantite = quantite;
    }
    
    public Long getIdDetailsDevis() {
        return idDetailsDevis;
    }
    
    public void setIdDetailsDevis(Long idDetailsDevis) {
        this.idDetailsDevis = idDetailsDevis;
    }
    
    public Devis getDevis() {
        return devis;
    }
    
    public void setDevis(Devis devis) {
        this.devis = devis;
    }
    
    public String getLibelle() {
        return libelle;
    }
    
    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }
    
    public BigDecimal getPrixUnitaire() {
        return prixUnitaire;
    }
    
    public void setPrixUnitaire(BigDecimal prixUnitaire) {
        this.prixUnitaire = prixUnitaire;
    }
    
    public Integer getQuantite() {
        return quantite;
    }
    
    public void setQuantite(Integer quantite) {
        this.quantite = quantite;
    }
    
    public BigDecimal getMontant() {
        if (prixUnitaire != null && quantite != null) {
            return prixUnitaire.multiply(BigDecimal.valueOf(quantite));
        }
        return BigDecimal.ZERO;
    }
    
    public void setMontant(BigDecimal montant) {
        this.montant = montant;
    }
}