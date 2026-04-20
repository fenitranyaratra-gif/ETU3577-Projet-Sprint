package sprint.forage.service;

import sprint.forage.entity.DetailsDevis;
import sprint.forage.entity.Devis;
import sprint.forage.repository.DetailsDevisRepository;
import sprint.forage.repository.DevisRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class DetailsDevisService {
        
    @Autowired
    private DetailsDevisRepository detailsDevisRepository;
    
    @Autowired
    private DevisRepository devisRepository;
    public List<DetailsDevis> getDetailsByDevis(Long devisId) {
    return detailsDevisRepository.findByDevisIdDevis(devisId);
}
    public DetailsDevis createDetailsDevis(DetailsDevis detailsDevis, Long devisId) {
        Devis devis = devisRepository.findById(devisId)
            .orElseThrow(() -> new RuntimeException("Devis non trouvé avec l'id: " + devisId));
        
        if (detailsDevis.getPrixUnitaire().compareTo(BigDecimal.ZERO) < 0) {
            throw new RuntimeException("Le prix unitaire ne peut pas être négatif");
        }
        
        if (detailsDevis.getQuantite() <= 0) {
            throw new RuntimeException("La quantité doit être supérieure à 0");
        }
        
        detailsDevis.setDevis(devis);
        return detailsDevisRepository.save(detailsDevis);
    }
    

    public List<DetailsDevis> saveAllDetailsDevis(List<DetailsDevis> detailsList) {
        return detailsDevisRepository.saveAll(detailsList);
    }
    public BigDecimal getChiffreAffarireTotalAnSociete(){
        return detailsDevisRepository.getChiffreAffarireTotal();
    }
    
    public List<DetailsDevis> getAllDetailsDevis() {
        return detailsDevisRepository.findAll();
    }
    
    public Optional<DetailsDevis> getDetailsDevisById(Long id) {
        return detailsDevisRepository.findById(id);
    }
    
    public List<DetailsDevis> getDetailsDevisByDevisId(Long devisId) {
        return detailsDevisRepository.findByDevisIdDevis(devisId);
    }
    
    
    public BigDecimal getTotalMontantByDevisId(Long devisId) {
        List<DetailsDevis> details = detailsDevisRepository.findByDevisIdDevis(devisId);
        return details.stream()
            .map(DetailsDevis::getMontant)
            .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
}