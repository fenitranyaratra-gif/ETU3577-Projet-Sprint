package sprint.forage.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import sprint.forage.entity.Status;
import sprint.forage.repository.StatusRepository;

@Service
@Transactional
public class StatusService {
    @Autowired
    private StatusRepository statusRepository; 


    public Optional<Status> findByLibelle(String libelle) {
        return statusRepository.findByLibelle(libelle);
    }
    public List<Status> getAllStatuses() {
        return statusRepository.findAll();
    }
    
    public Optional<Status> getStatusById(Long id) {
        return statusRepository.findById(id);
    }
    
    public Status saveStatus(Status status) {
        return statusRepository.save(status);
    }
    
    public boolean existsByLibelle(String libelle) {
        return statusRepository.existsByLibelle(libelle);
    }
}