package sprint.forage.repository;

import sprint.forage.entity.Demande;
import sprint.forage.entity.DemandeStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface DemandeRepository extends JpaRepository<Demande, Long> {
    
    List<Demande> findByClientIdClient(Long clientId);
    
    @Query("SELECT ds FROM DemandeStatus ds WHERE ds.demande.idDemande = :id ORDER BY ds.idDemandeStatus DESC LIMIT 1")
    Optional<DemandeStatus> findCurrentStatusByDemande(@Param("id") Long id);
    
    @Query("""
        SELECT d FROM Demande d
        LEFT JOIN FETCH d.demandeStatuses ds
        WHERE d.idDemande = :id
        ORDER BY ds.idDemandeStatus ASC
    """)
    Optional<Demande> findByIdWithStatuses(@Param("id") Long id);

    @Query("SELECT COUNT(d) FROM Demande d WHERE d.devis IS EMPTY")
Long countDemandesSansDevis();

@Query("SELECT DISTINCT d FROM Demande d JOIN d.demandeStatuses ds JOIN ds.status s WHERE s.libelle = :statutLibelle")
List<Demande> findDemandesByStatut(@Param("statutLibelle") String statutLibelle);

@Query("SELECT DISTINCT d FROM Demande d WHERE d.devis IS NOT EMPTY")
List<Demande> findDemandesAvecDevis();

@Query("SELECT DISTINCT d FROM Demande d WHERE d.devis IS EMPTY")
List<Demande> findDemandesSansDevis();

@Query("SELECT COUNT(DISTINCT d) FROM Demande d WHERE d.devis IS NOT EMPTY")
Long countDemandesAvecDevis();
}