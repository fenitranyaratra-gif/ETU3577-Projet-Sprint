package sprint.forage.repository;

import sprint.forage.entity.Devis;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface DevisRepository extends JpaRepository<Devis, Long> {

    @Query("SELECT COUNT(d) FROM Devis d")
    long isaDevis();
    List<Devis> findByDemandeIdDemande(Long demandeId);
}