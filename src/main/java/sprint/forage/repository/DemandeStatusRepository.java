package sprint.forage.repository;

import sprint.forage.entity.DemandeStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface DemandeStatusRepository extends JpaRepository<DemandeStatus, Long> {
    
    Optional<DemandeStatus> findById(Long id);
    
    @Modifying
    @Transactional
    @Query("UPDATE DemandeStatus ds SET ds.date = :date, ds.observation = :observation WHERE ds.idDemandeStatus = :id")
    int updateDemandeStatus(@Param("id") Long id, 
                            @Param("date") LocalDateTime date, 
                            @Param("observation") String observation);
    
    @Query("SELECT COUNT(ds) FROM DemandeStatus ds WHERE ds.status.idStatus = :statusId")
Long countByStatus(@Param("statusId") Long statusId);

List<DemandeStatus> findByStatusIdStatus(Long statusId);
Long countByStatusIdStatus(Long statusId);
}