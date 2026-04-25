package sprint.forage.controller;

import sprint.forage.entity.Status;
import sprint.forage.service.StatusService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.HashMap;
import java.util.Map;

@Controller
@RequestMapping("/status")
public class StatusController {
    
    @Autowired
    private StatusService statusService;
    
    @PostMapping("/ajouter-ajax")
    @ResponseBody
    public Map<String, Object> addStatusAjax(@RequestParam("libelle") String libelle) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            if (statusService.existsByLibelle(libelle)) {
                response.put("success", false);
                response.put("message", "Ce statut existe déjà !");
                return response;
            }
            
            Status newStatus = new Status();
            newStatus.setLibelle(libelle);
            Status savedStatus = statusService.saveStatus(newStatus);
            
            response.put("success", true);
            response.put("idStatus", savedStatus.getIdStatus());
            response.put("libelle", savedStatus.getLibelle());
            response.put("message", "Statut ajouté avec succès");
            
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "Erreur : " + e.getMessage());
        }
        
        return response;
    }
}