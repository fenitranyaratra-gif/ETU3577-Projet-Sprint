package sprint.forage.controller;

import sprint.forage.entity.Demande;
import sprint.forage.entity.DemandeStatus;
import sprint.forage.entity.Devis;
import sprint.forage.entity.Status;
import sprint.forage.service.ClientService;
import sprint.forage.service.DemandeService;
import sprint.forage.service.DemandeStatusService;
import sprint.forage.service.DetailsDevisService;
import sprint.forage.service.DevisService;
import sprint.forage.service.StatusService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/stats")
public class StatistiqueController {
        
    @Autowired
    private DevisService devisService;

    @Autowired
    private DemandeService demandeService;

    @Autowired
    private DetailsDevisService detailsDevisService;

    @Autowired
    private StatusService statusService;

    @Autowired
    private ClientService clientService;

    @Autowired
    private DemandeStatusService demandeStatusService;

   @GetMapping("/affera")
    public ModelAndView statutChiffre() {
        BigDecimal montantTotal = detailsDevisService.getChiffreAffarireTotalAnSociete();
        Long isa = clientService.isaClients();
        Long isaDevis = devisService.isaDevis();
        
        // Récupérer tous les statuts
        List<Status> allStatuses = statusService.getAllStatuses();
        
        // Créer une Map pour stocker les compteurs
        Map<Long, Long> statusCounts = new HashMap<>();
        for (Status status : allStatuses) {
            Long count = demandeStatusService.countByStatusId(status.getIdStatus());
            if (count > 0) {
                statusCounts.put(status.getIdStatus(), count);
            }
        }
        
        ModelAndView modelAndView = new ModelAndView("stats/index");
        modelAndView.addObject("affera", montantTotal);
        modelAndView.addObject("clientsIsa", isa);
        modelAndView.addObject("isaDevis", isaDevis);
        modelAndView.addObject("statusCounts", statusCounts);
        modelAndView.addObject("allStatuses", allStatuses);
        
        return modelAndView;
    }
    
    // Afficher toutes les demandes qui ont EU un certain statut (historique)
    @GetMapping("/demandes-par-statut/{statutId}")
    public ModelAndView listDemandesByStatut(@PathVariable Long statutId) {
        Status status = statusService.getStatusById(statutId).orElse(null);
        
        // Récupérer tous les DemandeStatus avec ce statut (historique complet)
        List<DemandeStatus> demandeStatusList = demandeStatusService.findByStatusId(statutId);
        
        ModelAndView modelAndView = new ModelAndView("stats/liste-demandes-status");
        modelAndView.addObject("demandeStatusList", demandeStatusList);
        modelAndView.addObject("status", status);
        modelAndView.addObject("titre", "Historique des demandes avec statut: " + (status != null ? status.getLibelle() : ""));
        
        return modelAndView;
    }
    
    // Liste des demandes avec ou sans devis
    @GetMapping("/demandes-filtre")
    public ModelAndView listDemandesByFiltre(@RequestParam String type) {
        List<Demande> demandes;
        String titre;
        
        if ("avec-devis".equals(type)) {
            demandes = demandeService.getDemandesAvecDevis();
            titre = "Demandes avec Devis";
        } else if ("sans-devis".equals(type)) {
            demandes = demandeService.getDemandesSansDevis();
            titre = "Demandes sans Devis";
        } else {
            demandes = demandeService.getAllDemandes();
            titre = "Toutes les Demandes";
        }
        
        ModelAndView modelAndView = new ModelAndView("stats/liste-demandes");
        modelAndView.addObject("demandes", demandes);
        modelAndView.addObject("titre", titre);
        
        return modelAndView;
    }
    
    // Liste de tous les devis
    @GetMapping("/liste-devis")
    public ModelAndView listAllDevis() {
        List<Devis> devis = devisService.getAllDevis();
        
        ModelAndView modelAndView = new ModelAndView("stats/liste-devis");
        modelAndView.addObject("devis", devis);
        modelAndView.addObject("titre", "Liste de tous les Devis");
        
        return modelAndView;
    }
}