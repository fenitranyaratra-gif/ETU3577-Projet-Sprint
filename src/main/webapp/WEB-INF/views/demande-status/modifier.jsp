<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sprint.forage.entity.DemandeStatus, sprint.forage.entity.Status, java.util.List" %>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>

<%
    DemandeStatus demandeStatus = (DemandeStatus) request.getAttribute("demandeStatus");
    List<Status> statuses = (List<Status>) request.getAttribute("statuses");
    String titre = (String) request.getAttribute("titre");
    String sousTitre = (String) request.getAttribute("sousTitre");
    
    // Formater la date pour l'input datetime-local
    java.time.format.DateTimeFormatter formatter = java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
    String formattedDate = "";
    if (demandeStatus.getDate() != null) {
        formattedDate = demandeStatus.getDate().format(formatter);
    }
%>

<div class="container-fluid py-4">
    <div class="mb-4 d-flex justify-content-between align-items-center">
        <div>
            <h2 class="fw-bold text-dark"><%= titre %></h2>
            <p class="text-muted"><%= sousTitre %></p>
            <hr class="w-25 text-primary" style="height: 3px;">
        </div>
        <a href="<%= request.getContextPath() %>/demande-status/historique/<%= demandeStatus.getDemande().getIdDemande() %>" 
           class="btn btn-outline-secondary btn-sm">← Retour</a>
    </div>

    <div class="card border-0 shadow-sm" style="border-radius: 12px; max-width: 650px; margin: 0 auto;">
        <div class="card-body p-4">
            <form action="<%= request.getContextPath() %>/demande-status/modifier/<%= demandeStatus.getIdDemandeStatus() %>" 
                  method="post">
                
                <!-- Informations de la demande (lecture seule) -->
                <div class="mb-4 p-3 bg-light rounded">
                    <h6 class="fw-bold mb-3">Informations de la demande</h6>
                    <div class="row">
                        <div class="col-6 mb-2">
                            <small class="text-muted d-block">Client</small>
                            <span class="fw-bold"><%= demandeStatus.getDemande().getClient().getNom() %></span>
                        </div>
                        <div class="col-6 mb-2">
                            <small class="text-muted d-block">Lieu</small>
                            <span class="fw-bold text-primary"><%= demandeStatus.getDemande().getLieu() %></span>
                        </div>
                        <div class="col-6 mb-2">
                            <small class="text-muted d-block">Date demande</small>
                            <span><%= demandeStatus.getDemande().getDate() %></span>
                        </div>
                    </div>
                </div>
                
                <!-- Formulaire de modification -->
                <div class="mb-3">
                    <label class="form-label fw-bold">Date et Heure du statut <span class="text-danger">*</span></label>
                    <input type="datetime-local" name="date" class="form-control" 
                           value="<%= formattedDate %>" required style="border-radius: 8px;">
                    <small class="text-muted">Modifier la date et l'heure si nécessaire</small>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">Statut <span class="text-danger">*</span></label>
                    <select name="statusId" class="form-select" required style="border-radius: 8px;" disabled style="border-radius: 8px;">
                        <option value="">-- Choisir un statut --</option>
                        <% for (Status status : statuses) { %>
                            <option value="<%= status.getIdStatus() %>" 
                                <%= (demandeStatus.getStatus().getIdStatus() == status.getIdStatus()) ? "selected" : "" %>>
                                <%= status.getLibelle() %>
                            </option>
                        <% } %>
                    </select>
                </div>
                
                <div class="mb-4">
                    <label class="form-label fw-bold">Observation</label>
                    <textarea name="observation" class="form-control" rows="4" 
                              style="border-radius: 8px;"><%= demandeStatus.getObservation() != null ? demandeStatus.getObservation() : "" %></textarea>
                </div>
                
                <div class="d-flex gap-2 justify-content-end">
                    <a href="<%= request.getContextPath() %>/demande-status/historique/<%= demandeStatus.getDemande().getIdDemande() %>" 
                       class="btn btn-secondary px-4">Annuler</a>
                    <button type="submit" class="btn btn-primary px-4">Enregistrer les modifications</button>
                </div>
            </form>
        </div>
    </div>
</div>

<style>
    .form-control:focus, .form-select:focus {
        border-color: #667eea;
        box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
    }
</style>

