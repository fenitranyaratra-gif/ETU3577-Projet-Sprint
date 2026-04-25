package sprint.forage.controller;

import sprint.forage.entity.Demande;
import sprint.forage.entity.DemandeStatus;
import sprint.forage.entity.DetailsDevis;
import sprint.forage.entity.Devis;
import sprint.forage.entity.Status;
import sprint.forage.entity.TypeDevis;
import sprint.forage.service.DemandeService;
import sprint.forage.service.DemandeStatusService;
import sprint.forage.service.DetailsDevisService;
import sprint.forage.service.DevisService;
import sprint.forage.service.StatusService;
import sprint.forage.service.TypeDevisService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/devis")
public class DevisController {

    private static final Logger logger = LoggerFactory.getLogger(DevisController.class);

    @Autowired
    private DevisService devisService;

    @Autowired
    private DemandeService demandeService;

    @Autowired
    private TypeDevisService typeDevisService;

    @Autowired
    private DetailsDevisService detailsDevisService;

    @Autowired
    private StatusService statusService;

    @Autowired
    private DemandeStatusService demandeStatusService;

    private final Long idDevisEtude = 2L;
    private final Long idDevisForage = 3L;

    @GetMapping("/liste")
    public ModelAndView listeDevis() {
        List<Devis> devis = devisService.getAllDevis();
        
        ModelAndView modelAndView = new ModelAndView("devis/liste");
        modelAndView.addObject("devis", devis);
        modelAndView.addObject("titre", "Liste des Devis");
        modelAndView.addObject("sousTitre", "Gestion des devis");
        
        return modelAndView;
    }
    @GetMapping("/affera")
    public ModelAndView afferaChiffre() {
        BigDecimal montantTotal = detailsDevisService.getChiffreAffarireTotalAnSociete();
        
        ModelAndView modelAndView = new ModelAndView("devis/affera");
        modelAndView.addObject("affera", montantTotal);
        
        return modelAndView;
    }
    // Afficher les devis d'une demande
    @GetMapping("/demande/{demandeId}")
    public ModelAndView showDevisByDemande(@PathVariable Long demandeId) {
        Demande demande = demandeService.getDemandeById(demandeId).orElse(null);
        
        if (demande == null) {
            ModelAndView modelAndView = new ModelAndView("redirect:/demandes/liste");
            modelAndView.addObject("errorMessage", "Demande non trouvée");
            return modelAndView;
        }
        
        List<Devis> devis = devisService.getDevisByDemande(demandeId);
        
        ModelAndView modelAndView = new ModelAndView("devis/liste-par-demande");
        modelAndView.addObject("demande", demande);
        modelAndView.addObject("devis", devis);
        modelAndView.addObject("titre", "Devis de la demande");
        
        return modelAndView;
    }
    
    // Voir les détails d'un devis
    @GetMapping("/details/{devisId}")
    public ModelAndView showDevisDetails(@PathVariable Long devisId) {
        Devis devis = devisService.getDevisById(devisId).orElse(null);
        
        if (devis == null) {
            ModelAndView modelAndView = new ModelAndView("redirect:/devis/liste");
            modelAndView.addObject("errorMessage", "Devis non trouvé");
            return modelAndView;
        }
        
        List<DetailsDevis> details = detailsDevisService.getDetailsByDevis(devisId);
        
        // Calculer le total
        java.math.BigDecimal total = java.math.BigDecimal.ZERO;
        for (DetailsDevis detail : details) {
            total = total.add(detail.getPrixUnitaire().multiply(new java.math.BigDecimal(detail.getQuantite())));
        }
        
        ModelAndView modelAndView = new ModelAndView("devis/details");
        modelAndView.addObject("devis", devis);
        modelAndView.addObject("details", details);
        modelAndView.addObject("total", total);
        modelAndView.addObject("titre", "Détails du Devis");
        
        return modelAndView;
    }

    @GetMapping("/ajouter")
    public ModelAndView showAddForm() {
        List<Demande> demandes = demandeService.getAllDemandes();
        List<TypeDevis> typesDevis = typeDevisService.getAllTypeDevis();

        ModelAndView modelAndView = new ModelAndView("devis/ajouter");
        modelAndView.addObject("demandes", demandes);
        modelAndView.addObject("typesDevis", typesDevis);
        modelAndView.addObject("titre", "Ajouter un Devis");

        return modelAndView;
    }

    @Transactional
    @PostMapping("/ajouter-avec-details")
    public ModelAndView addDevisWithDetails(@RequestParam Map<String, String> allParams,
                                            RedirectAttributes redirectAttributes) {


        String typeDevisIdStr     = allParams.get("typeDevisId");
        String demandeIdStr       = allParams.get("demandeId");

        Long demandeId = null;
        try {
            if (demandeIdStr != null && !demandeIdStr.trim().isEmpty()) {
                demandeId = Long.parseLong(demandeIdStr.trim());
            }
        } catch (NumberFormatException e) {
            logger.error("Erreur", e.getMessage());
        }

        Long typeDevisId = null;
        try {
            if (typeDevisIdStr != null && !typeDevisIdStr.trim().isEmpty()) {
                typeDevisId = Long.parseLong(typeDevisIdStr.trim());
            }
        } catch (NumberFormatException e) {
        }

        if (demandeId == null || demandeId <= 0) {
            redirectAttributes.addFlashAttribute("errorMessage",
                "Demande tsy mety");
            return new ModelAndView("redirect:/devis/ajouter");
        }

        if (typeDevisId == null || typeDevisId <= 0) {
            redirectAttributes.addFlashAttribute("errorMessage",
                "type de devis tsy mety");
            return new ModelAndView("redirect:/devis/ajouter");
        }

        try {
            Demande demande = demandeService.getDemandeById(demandeId).orElse(null);
            if (demande == null) {
                throw new RuntimeException("Demande tsy mety: " + demandeId);
            }

            TypeDevis typeDevis = typeDevisService.getTypeDevisById(typeDevisId).orElse(null);
            if (typeDevis == null) {
                throw new RuntimeException("Type de devis tsy mety: " + typeDevisId);
            }

            Devis devis = new Devis();
            devis.setDemande(demande);
            devis.setTypeDevis(typeDevis);
            devis.setDate(LocalDate.now());

            Devis savedDevis = devisService.saveDevis(devis);
            Status devisEnvoyeStatus;
            if (typeDevis.getIdTypeDevis()==1) {
                devisEnvoyeStatus = statusService.getStatusById(this.idDevisEtude).orElse(null);
            } else {
                devisEnvoyeStatus = statusService.getStatusById(this.idDevisForage).orElse(null);
            }
            if (devisEnvoyeStatus == null) {
                throw new RuntimeException("non trouvé en base");
            }

            DemandeStatus demandeStatus = new DemandeStatus();
            demandeStatus.setDemande(demande);
            demandeStatus.setStatus(devisEnvoyeStatus);
            demandeStatus.setDate(LocalDateTime.now());

            demandeStatusService.saveDemandeStatus(demandeStatus);

            List<DetailsDevis> detailsList = new ArrayList<>();
            int detailsCount = 0;

            for (Map.Entry<String, String> entry : allParams.entrySet()) {
                String key   = entry.getKey();
                String value = entry.getValue();

                if (key.startsWith("details[") && key.endsWith("].libelle")) {
                    String indexStr = key.substring(8, key.indexOf("].libelle"));
                    int index = Integer.parseInt(indexStr);

                    String libelle         = value;
                    String prixUnitaireStr = allParams.get("details[" + index + "].prixUnitaire");
                    String quantiteStr     = allParams.get("details[" + index + "].quantite");

                    if (libelle != null && !libelle.trim().isEmpty()
                            && prixUnitaireStr != null && !prixUnitaireStr.isEmpty()
                            && quantiteStr     != null && !quantiteStr.isEmpty()) {

                        try {
                            BigDecimal prixUnitaire = new BigDecimal(prixUnitaireStr);
                            BigDecimal prixInitial = new BigDecimal(prixUnitaireStr);

                            if (prixInitial.compareTo(new BigDecimal("1000000")) >= 0) {
                                
                                BigDecimal reduction = prixInitial.multiply(new BigDecimal("10"))
                                                                .divide(new BigDecimal("100"));
                                
                                prixUnitaire = prixInitial.subtract(reduction);
                                
                            } else {
                                prixUnitaire = prixInitial;
                            }

                            Integer    quantite     = Integer.parseInt(quantiteStr);

                            if (quantite > 0 && prixUnitaire.compareTo(BigDecimal.ZERO) >= 0) {
                                DetailsDevis detail = new DetailsDevis();
                                detail.setDevis(savedDevis);
                                detail.setLibelle(libelle);
                                detail.setPrixUnitaire(prixUnitaire);
                                detail.setQuantite(quantite);
                                detailsList.add(detail);
                                detailsCount++;
                            }
                        } catch (NumberFormatException e) {
                        }
                    }
                }
            }

            if (!detailsList.isEmpty()) {
                detailsDevisService.saveAllDetailsDevis(detailsList);
            } else {
            }

            String message = String.format("Mety :",
                savedDevis.getIdDevis(), detailsCount);
            redirectAttributes.addFlashAttribute("successMessage", message);

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Erreur : " + e.getMessage());
            return new ModelAndView("redirect:/devis/ajouter");
        }

        return new ModelAndView("redirect:/devis/liste");
    }
    @GetMapping("/accepter/{id}")
    public ModelAndView updateClient(@PathVariable Long id,
                                    RedirectAttributes redirectAttributes) {
        
        if (id == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Client non trouvé !");
            return new ModelAndView("redirect:/clients/liste");
        }
        try {
            devisService.accepter(id);
            redirectAttributes.addFlashAttribute("successMessage", "Client modifié avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Erreur lors de la modification : " + e.getMessage());
        }
        
        return new ModelAndView("redirect:/devis/liste");
    }
}