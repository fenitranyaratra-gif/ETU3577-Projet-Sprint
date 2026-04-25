package sprint.forage.service;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import sprint.forage.entity.DemandeStatus;
import sprint.forage.entity.Devis;
import sprint.forage.entity.Status;
import sprint.forage.repository.DemandeStatusRepository;
import sprint.forage.repository.DevisRepository;
import sprint.forage.repository.StatusRepository;

@Service
@Transactional
public class DevisService {
@Autowired
    private final DevisRepository devisRepository;
    @Autowired
    private final StatusRepository statusRepository;
    @Autowired
    private DemandeStatusRepository demandeStatusRepository;

    public DevisService(DevisRepository devisRepository,StatusRepository statusRepository) {
        this.devisRepository = devisRepository;
        this.statusRepository = statusRepository;
    }
    public Optional<Devis> getDevisById(Long id) {
    return devisRepository.findById(id);
    }
    public Long isaDevis() {
    return devisRepository.isaDevis();
    }
    public List<Devis> getDevisByDemande(Long demandeId) {
    return devisRepository.findByDemandeIdDemande(demandeId);
}

    public Devis saveDevis(Devis devis) {
        return devisRepository.save(devis);
    }
    public List<Devis> getAllDevis() {
        return devisRepository.findAll();
    }
    public void accepter(Long id){
        Devis d = devisRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Devis introuvable : " + id));
        
        if (d.getTypeDevis().getIdTypeDevis() == 1L) {
            Status initialStatutVoalohan = statusRepository.findByLibelle("Devis Etude")
                .orElseThrow(() -> new RuntimeException("Inseerer any @ BAse"));

            DemandeStatus demandeStatus = new DemandeStatus();
            demandeStatus.setDemande(d.getDemande());
            demandeStatus.setStatus(initialStatutVoalohan);
            demandeStatus.setDate(LocalDateTime.now());

            demandeStatusRepository.save(demandeStatus);
        } else {
            Status initialStatutVoalohan = statusRepository.findByLibelle("Devis Forage Aprouve")
                .orElseThrow(() -> new RuntimeException("Inseerer any @ BAse"));

            DemandeStatus demandeStatus = new DemandeStatus();
            demandeStatus.setDemande(d.getDemande());
            demandeStatus.setStatus(initialStatutVoalohan);
            demandeStatus.setDate(LocalDateTime.now());

            demandeStatusRepository.save(demandeStatus);
        }

        
    }
}