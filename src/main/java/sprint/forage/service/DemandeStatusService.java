package sprint.forage.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import sprint.forage.entity.DemandeStatus;
import sprint.forage.repository.DemandeStatusRepository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class DemandeStatusService {
    
    @Autowired
    private DemandeStatusRepository demandeStatusRepository; 

    public DemandeStatus saveDemandeStatus(DemandeStatus demandeStatus) {
        return demandeStatusRepository.save(demandeStatus);
    }
    
    public Optional<DemandeStatus> getById(Long id) {
        return demandeStatusRepository.findById(id);
    }
    public List<DemandeStatus> findByStatusId(Long statusId) {
    return demandeStatusRepository.findByStatusIdStatus(statusId);
}

    public Optional<DemandeStatus> findById(Long id) {
        return demandeStatusRepository.findById(id);
    }
    public int updateDemandeStatus(Long id, LocalDateTime date, String observation) {
        return demandeStatusRepository.updateDemandeStatus(id, date, observation);
    }
    public Long countByStatus(Long statusId) {
    return demandeStatusRepository.countByStatus(statusId);
    }

    public Long countByStatusId(Long statusId) {
        return demandeStatusRepository.countByStatusIdStatus(statusId);
    }
}
