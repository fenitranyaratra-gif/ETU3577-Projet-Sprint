package sprint.forage.controller;

import sprint.forage.entity.Demande;
import sprint.forage.entity.DemandeStatus;
import sprint.forage.entity.Status;
import sprint.forage.service.DemandeService;
import sprint.forage.service.DemandeStatusService;
import sprint.forage.service.StatusService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Controller
@RequestMapping("/demande-status")
public class DemandeStatusController {

    @Autowired
    private DemandeService demandeService;
    
    @Autowired
    private StatusService statusService;
    
    @Autowired
    private DemandeStatusService demandeStatusService;

    @GetMapping("/ajouter")
    public ModelAndView showAddForm() {
        List<Demande> demandes = demandeService.getAllDemandes();
        List<Status> statuses = statusService.getAllStatuses();
        
        ModelAndView modelAndView = new ModelAndView("demande-status/ajouter");
        modelAndView.addObject("demandes", demandes);
        modelAndView.addObject("statuses", statuses);
        modelAndView.addObject("titre", "Ajouter un Statut à une Demande");
        modelAndView.addObject("sousTitre", "Gestion des statuts des demandes");
        
        return modelAndView;
    }
    
    @PostMapping("/ajouter")
    public ModelAndView addDemandeStatus(
            @RequestParam("demandeId") Long demandeId,
            @RequestParam("statusId") Long statusId,
            @RequestParam("date") String dateStr,
            @RequestParam(value = "observation", required = false) String observation,
            RedirectAttributes redirectAttributes) {
        
        try {

            Demande demande = demandeService.getDemandeById(demandeId)
                    .orElseThrow(() -> new RuntimeException("Demande non trouvée"));
            
            Status status = statusService.getStatusById(statusId)
                    .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
            
            DemandeStatus demandeStatus = new DemandeStatus();
            demandeStatus.setDemande(demande);
            demandeStatus.setStatus(status);
            
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
            LocalDateTime dateTime = LocalDateTime.parse(dateStr, formatter);
            demandeStatus.setDate(dateTime);
            
            if (observation != null && !observation.trim().isEmpty()) {
                demandeStatus.setObservation(observation);
            } else {
                demandeStatus.setObservation(""); 
            }
            
            DemandeStatus saved = demandeStatusService.saveDemandeStatus(demandeStatus);
            System.out.println("Ny DemandeStatus ID enregistrer: " + saved.getIdDemandeStatus());
            System.out.println("Observation tao: " + saved.getObservation());
            
            redirectAttributes.addFlashAttribute("successMessage", 
                "Mety ajoute ilay  demande !");
            
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Erreur : " + e.getMessage());
        }
        
        return new ModelAndView("redirect:/demande-status/ajouter");
    }
    
    @GetMapping("/liste/{demandeId}")
    public ModelAndView listByDemande(@PathVariable Long demandeId) {
        Demande demande = demandeService.getDemandeById(demandeId).orElse(null);
        
        ModelAndView modelAndView = new ModelAndView("demande-status/liste");
        modelAndView.addObject("demande", demande);
        modelAndView.addObject("titre", "Historique des Statuts");
        
        return modelAndView;
    }
    @GetMapping("/historique/{demandeId}")
    public ModelAndView showHistorique(@PathVariable Long demandeId) {
        Demande demande = demandeService.getDemandeWithStatuses(demandeId);
        
        if (demande == null) {
            ModelAndView modelAndView = new ModelAndView("redirect:/demandes/liste");
            modelAndView.addObject("errorMessage", "Demande non trouvée");
            return modelAndView;
        }
        
        if (demande.getDemandeStatuses() != null) {
            for (DemandeStatus ds : demande.getDemandeStatuses()) {
                System.out.println("Status: " + ds.getStatus().getLibelle() + 
                                   " | Date: " + ds.getDate() +
                                   " | Obs: " + ds.getObservation());
            }
        }
        
        List<Status> statuses = statusService.getAllStatuses();
        
        ModelAndView modelAndView = new ModelAndView("demande-status/historique");
        modelAndView.addObject("demande", demande);
        modelAndView.addObject("statuses", statuses);
        modelAndView.addObject("titre", "Historique des Statuts");
        modelAndView.addObject("sousTitre", "Demande #" + demande.getIdDemande() + " - " + demande.getLieu());
        
        return modelAndView;
    }
    
    @PostMapping("/ajouter-observation-rapide")
    public String addObservation(
            @RequestParam("demandeId") Long demandeId,
            @RequestParam("statusId") Long statusId,
            @RequestParam("observation") String observation,
            RedirectAttributes redirectAttributes) {
        
        try {
            Demande demande = demandeService.getDemandeById(demandeId)
                    .orElseThrow(() -> new RuntimeException("Demande non trouvée"));
            
            Status status = statusService.getStatusById(statusId)
                    .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
            
            DemandeStatus demandeStatus = new DemandeStatus();
            demandeStatus.setDemande(demande);
            demandeStatus.setStatus(status);
            demandeStatus.setDate(LocalDateTime.now());
            demandeStatus.setObservation(observation);
            
            demandeStatusService.saveDemandeStatus(demandeStatus);
            
            redirectAttributes.addFlashAttribute("successMessage", 
                "Nouvelle observation ajoutée avec succès !");
            
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Erreur : " + e.getMessage());
        }
        
        return "redirect:/demande-status/historique/" + demandeId;
    }
    @GetMapping("/modifier/{demandeStatusId}")
    public ModelAndView showEditForm(@PathVariable Long demandeStatusId) {
        DemandeStatus demandeStatus = demandeStatusService.getById(demandeStatusId)
                .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
        
        List<Status> statuses = statusService.getAllStatuses();
        
        ModelAndView modelAndView = new ModelAndView("demande-status/modifier");
        modelAndView.addObject("demandeStatus", demandeStatus);
        modelAndView.addObject("statuses", statuses);
        modelAndView.addObject("titre", "Modifier le Statut");
        modelAndView.addObject("sousTitre", "Modification du statut et de l'observation");
        
        return modelAndView;
    }
    @PostMapping("/modifier/{demandeStatusId}")
    public String updateDemandeStatus(
            @PathVariable Long demandeStatusId,
            @RequestParam("date") String dateStr,
            @RequestParam("observation") String observation,
            RedirectAttributes redirectAttributes) {
        
        try {

            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
            LocalDateTime newDate = LocalDateTime.parse(dateStr, formatter);
 
            int updatedRows = demandeStatusService.updateDemandeStatus(demandeStatusId, newDate, observation);
  
            if (updatedRows > 0) {
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Statut modifié avec succès ! (" + updatedRows + " ligne(s) mise(s) à jour)");
            } else {
                redirectAttributes.addFlashAttribute("errorMessage", 
                    "Aucune ligne modifiée. Vérifiez l'ID.");
            }
            
            DemandeStatus demandeStatus = demandeStatusService.getById(demandeStatusId)
                    .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
            
            return "redirect:/demande-status/historique/" + demandeStatus.getDemande().getIdDemande();
            
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", 
                "Erreur : " + e.getMessage());
            return "redirect:/demande-status/historique/";
        }
    }
    // raha apina reservation
}