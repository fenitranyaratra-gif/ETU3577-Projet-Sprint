package sprint.forage.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import sprint.forage.entity.Demande;
import sprint.forage.service.DemandeService;
import org.springframework.http.ResponseEntity;

@RestController 
@RequestMapping("/api/demandes")
public class DemandeRestController {

    @Autowired
    private DemandeService demandeService;

    @GetMapping("/{id}")
    public Object getDemande(@PathVariable Long id) {

        return demandeService.getDemandeById(id)
                .map(demande -> {
                    Map<String, Object> result = new HashMap<>();
                    result.put("idDemande", demande.getIdDemande());
                    result.put("lieu", demande.getLieu());
                    result.put("adresse", demande.getAdresse());
                    result.put("district", demande.getDistrict());
                    result.put("nomClient",
                            demande.getClient() != null ? demande.getClient().getNom() : null);
                    return result;
                });
    }
}