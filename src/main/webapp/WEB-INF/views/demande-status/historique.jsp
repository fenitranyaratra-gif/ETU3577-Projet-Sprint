<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, sprint.forage.entity.Demande, sprint.forage.entity.DemandeStatus" %>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>

<%
    Demande demande = (Demande) request.getAttribute("demande");
    String titre = (String) request.getAttribute("titre");
%>

<div class="container-fluid py-4">
    <div class="mb-4 d-flex justify-content-between align-items-center">
        <h2 class="fw-bold text-dark m-0"><%= titre %></h2>
        <a href="<%= request.getContextPath() %>/demandes/liste" class="btn btn-outline-secondary btn-sm">← Retour</a>
    </div>

    <div class="card border-0 shadow-sm mb-4" style="border-radius: 12px;">
        <div class="card-body row g-3">
            <% if (demande != null) { %>
                <div class="col-6 col-md-3">
                    <small class="text-muted d-block">Client</small>
                    <span class="fw-bold"><%= demande.getClient().getNom() %></span>
                </div>
                <div class="col-6 col-md-3">
                    <small class="text-muted d-block">Lieu</small>
                    <span class="fw-bold text-primary"><%= demande.getLieu() %></span>
                </div>
                <div class="col-6 col-md-3">
                    <small class="text-muted d-block">District</small>
                    <span class="fw-bold"><%= (demande.getDistrict() != null) ? demande.getDistrict() : "-" %></span>
                </div>
                <div class="col-6 col-md-3">
                    <small class="text-muted d-block">Date</small>
                    <span class="fw-bold"><%= demande.getDate() %></span>
                </div>
                <div class="col-6 col-md-3">
                    <small class="text-muted d-block">Status</small>
                    <span class="fw-bold"><%= demande.getStatusesZao().getNomStatus() %></span>
                </div>
            <% } %>
        </div>
    </div>

    <div class="card border-0 shadow-sm" style="border-radius: 12px;">
        <div class="table-responsive">
            <table class="table align-middle m-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">Date</th>
                        <th>Statut</th>
                        <th>Observation</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (demande != null && demande.getDemandeStatuses() != null) { 
                        for (DemandeStatus ds : demande.getDemandeStatuses()) { %>
                        <tr>
                            <td class="ps-4 small"><%= ds.getDate() %></td>
                            <td><%= ds.getStatus().getLibelle() %></td>
                            <td class="small text-muted">
                                <%= (ds.getObservation() != null && !ds.getObservation().isEmpty()) ? ds.getObservation() : "<i>Aucune note</i>" %>
                            </td>
                            <td class="text-center">
                                    <!-- <button class="btn btn-sm btn-outline-primary" 
                                            onclick="openObsModal(<%= ds.getIdDemandeStatus() %>, <%= ds.getStatus().getIdStatus() %>, '<%= demande.getIdDemande() %>')">
                                        + Note
                                    </button> -->
                                <a href="<%= request.getContextPath() %>/demande-status/modifier/<%= ds.getIdDemandeStatus() %>" 
           class="btn btn-sm btn-outline-primary">
            Modifier statut
        </a>
                            </td>
                        </tr>
                    <% } } else { %>
                        <tr><td colspan="4" class="text-center py-4 text-muted">Aucun historique disponible.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<div id="obsModal" onclick="checkClose(event)" style="display: none; position: fixed; z-index: 2000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.6); backdrop-filter: blur(2px);">
    <div style="background: white; margin: 10vh auto; width: 90%; max-width: 450px; border-radius: 15px; overflow: hidden; animation: slideDown 0.3s ease-out;">
        <form action="<%= request.getContextPath() %>/demande-status/ajouter-observation-rapide" method="post">
            <div class="p-3 bg-light border-bottom d-flex justify-content-between align-items-center">
                <h5 class="m-0 fw-bold">Ajouter une note</h5>
                <button type="button" class="btn-close" onclick="closeObsModal()"></button>
            </div>
            <div class="p-4">
                <input type="hidden" name="demandeStatusId" id="modalIdDS">
                <input type="hidden" name="statusId" id="modalIdStatus">
                <input type="hidden" name="demandeId" id="modalDemandeId">
                
                <textarea name="observation" id="modalObservation" class="form-control" rows="4" 
                          placeholder="Écrivez votre observation ici..." required style="border-radius: 10px;"></textarea>
            </div>
            <div class="p-3 bg-light border-top d-flex gap-2 justify-content-end">
                <button type="button" class="btn btn-secondary" onclick="closeObsModal()">Annuler</button>
                <button type="submit" class="btn btn-primary px-4 fw-bold">Enregistrer</button>
            </div>
        </form>
    </div>
</div>

<style>
    @keyframes slideDown {
        from { transform: translateY(-20px); opacity: 0; }
        to { transform: translateY(0); opacity: 1; }
    }
</style>

<script>
    const modal = document.getElementById('obsModal');

    function openObsModal(idDS, idStatus, demandeId) {
        document.getElementById('modalIdDS').value = idDS;
        document.getElementById('modalIdStatus').value = idStatus;
        document.getElementById('modalDemandeId').value = demandeId;
        document.getElementById('modalObservation').value = '';
        modal.style.display = 'block';
    }

    function closeObsModal() {
        modal.style.display = 'none';
    }

    function checkClose(e) {
        if (e.target === modal) closeObsModal();
    }
</script>