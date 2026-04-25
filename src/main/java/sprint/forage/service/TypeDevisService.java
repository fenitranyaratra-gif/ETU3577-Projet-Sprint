package sprint.forage.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import sprint.forage.entity.TypeDevis;
import sprint.forage.repository.TypeDevisRepository;

@Service
public class TypeDevisService {

    @Autowired
    private TypeDevisRepository typeDevisRepository;

    public List<TypeDevis> getAllTypeDevis() {
        return typeDevisRepository.findAll();
    }
    public Optional<TypeDevis> getTypeDevisById(Long typeDevisId) {
        return typeDevisRepository.findById(typeDevisId);
    }
}