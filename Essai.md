git branch
git checkout -b Sprint3-bis origin/[nom-branche]
git add .
git commit -m "[initialisation][modification4] amelioration4"
git push origin Sprint3-bis


>= 1.000.000AR
Chiffre d'Affaire previsionnel (Somme Devis)=> SQL 

(-10%)
- Affiche page ray
SELECT SUM(DetailsDevis.prix_unitaire * DetailsDevis.quantite) FROM DetailsDevis

// Ajouter observation pour une ligne spécifique
@PostMapping("/ajouter-observation-rapide")
public String addObservationRapide(
        @RequestParam("demandeId") Long demandeId,
        @RequestParam("demandeStatusId") Long demandeStatusId,
        @RequestParam("statusId") Long statusId,
        @RequestParam("observation") String observation,
        RedirectAttributes redirectAttributes) {
    
    try {
        DemandeStatus demandeStatus = demandeStatusService.getById(demandeStatusId)
            .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
        
        // Mettre à jour l'observation
        demandeStatus.setObservation(observation);
        demandeStatusService.saveDemandeStatus(demandeStatus);
        
        redirectAttributes.addFlashAttribute("successMessage", "Observation ajoutée !");
        
    } catch (Exception e) {
        redirectAttributes.addFlashAttribute("errorMessage", "Erreur : " + e.getMessage());
    }
    
    return "redirect:/demande-status/historique/" + demandeId;
}

//MAJ 
// Ajouter observation pour une ligne spécifique (UPDATE seulement)
@PostMapping("/ajouter-observation-rapide")
public String addObservationRapide(
        @RequestParam("demandeId") Long demandeId,
        @RequestParam("demandeStatusId") Long demandeStatusId,
        @RequestParam("observation") String observation,
        RedirectAttributes redirectAttributes) {
    
    try {
        // Récupérer le DemandeStatus existant
        DemandeStatus demandeStatus = demandeStatusService.getById(demandeStatusId)
            .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
        
        // Mettre à jour SEULEMENT l'observation
        demandeStatus.setObservation(observation);
        
        // Sauvegarder (UPDATE, pas un nouveau)
        demandeStatusService.saveDemandeStatus(demandeStatus);
        
        redirectAttributes.addFlashAttribute("successMessage", "Observation mise à jour avec succès !");
        
    } catch (Exception e) {
        redirectAttributes.addFlashAttribute("errorMessage", "Erreur : " + e.getMessage());
    }
    
    return "redirect:/demande-status/historique/" + demandeId;
}
//sans modif date 
@PostMapping("/ajouter-observation-rapide")
public String addObservationRapide(
        @RequestParam("demandeId") Long demandeId,
        @RequestParam("demandeStatusId") Long demandeStatusId,
        @RequestParam("observation") String observation,
        RedirectAttributes redirectAttributes) {
    
    try {
        // Récupérer le DemandeStatus existant (avec sa date d'origine)
        DemandeStatus demandeStatus = demandeStatusService.getById(demandeStatusId)
            .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
        
        // On modifie SEULEMENT l'observation
        demandeStatus.setObservation(observation);
        
        // La date reste celle d'origine car on n'appelle PAS setDate()
        // Donc la date ne change pas !
        
        demandeStatusService.saveDemandeStatus(demandeStatus);
        
        redirectAttributes.addFlashAttribute("successMessage", "Observation mise à jour avec succès !");
        
    } catch (Exception e) {
        redirectAttributes.addFlashAttribute("errorMessage", "Erreur : " + e.getMessage());
    }
    
    return "redirect:/demande-status/historique/" + demandeId;
}

@PostMapping("/ajouter-observation")
    // public String addObservation(
    //         @RequestParam("demandeId") Long demandeId,
    //         @RequestParam("statusId") Long statusId,
    //         @RequestParam("observation") String observation,
    //         RedirectAttributes redirectAttributes) {
        
    //     try {
    //         Demande demande = demandeService.getDemandeById(demandeId)
    //                 .orElseThrow(() -> new RuntimeException("Demande non trouvée"));
            
    //         Status status = statusService.getStatusById(statusId)
    //                 .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
            
    //         DemandeStatus demandeStatus = new DemandeStatus();
    //         demandeStatus.setDemande(demande);
    //         demandeStatus.setStatus(status);
    //         demandeStatus.setDate(LocalDateTime.now());
    //         demandeStatus.setObservation(observation);
            
    //         demandeStatusService.saveDemandeStatus(demandeStatus);
            
    //         redirectAttributes.addFlashAttribute("successMessage", 
    //             "Nouvelle observation ajoutée avec succès !");
            
    //     } catch (Exception e) {
    //         redirectAttributes.addFlashAttribute("errorMessage", 
    //             "Erreur : " + e.getMessage());
    //     }
        
    //     return "redirect:/demande-status/historique/" + demandeId;
    // }
    // Ajouter observation pour une ligne spécifique
@PostMapping("/ajouter-observation-rapide")
public String addObservationRapide(
        @RequestParam("demandeId") Long demandeId,
        @RequestParam("demandeStatusId") Long demandeStatusId,
        @RequestParam("observation") String observation,
        RedirectAttributes redirectAttributes) {
    
    try {
        // Récupérer le DemandeStatus existant (avec sa date d'origine)
        DemandeStatus demandeStatus = demandeStatusService.getById(demandeStatusId)
            .orElseThrow(() -> new RuntimeException("Statut non trouvé"));
        
        // On modifie SEULEMENT l'observation
        demandeStatus.setObservation(observation);
        
        // La date reste celle d'origine car on n'appelle PAS setDate()
        // Donc la date ne change pas !
        
        demandeStatusService.saveDemandeStatus(demandeStatus);
        
        redirectAttributes.addFlashAttribute("successMessage", "Observation mise à jour avec succès !");
        
    } catch (Exception e) {
        redirectAttributes.addFlashAttribute("errorMessage", "Erreur : " + e.getMessage());
    }
    
    return "redirect:/demande-status/historique/" + demandeId;
}


- CA
- Nbr client 
- Nbr devis
- Statistque pas statut (liste zao cree)