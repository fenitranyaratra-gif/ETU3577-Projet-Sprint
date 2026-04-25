<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- Import des classes nécessaires --%>
<%@ page import="java.util.List, sprint.forage.entity.Demande, sprint.forage.entity.Status" %>

<%@ include file="/WEB-INF/views/layout/header.jsp" %>

<%
    // On récupère les listes envoyées par le contrôleur (Java)
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
    List<Status> statuses = (List<Status>) request.getAttribute("statuses");
    String successMessage = (String) request.getAttribute("successMessage");
%>

<div class="container-fluid py-4">
    <div class="mb-4">
        <h2 class="fw-bold text-dark">Ajouter un Statut</h2>
        <hr class="w-25 text-primary" style="height: 3px;">
    </div>

    <div class="row justify-content-center">
        <div class="col-md-8">
            
            <%-- Message de succès si l'opération a réussi --%>
            <% if (successMessage != null) { %>
                <div class="alert alert-success border-0 shadow-sm mb-4">
                    <strong>✓ Mety !</strong> <%= successMessage %>
                </div>
            <% } %>

            <div class="card border-0 shadow-sm" style="border-radius: 15px;">
                <div class="card-body p-4">
                    <form action="<%= request.getContextPath() %>/demande-status/ajouter" method="post">
                        
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Demande </label>
                            <select name="demandeId" class="form-control" required>
                                <option value="">Choisir une demande</option>
                                <% for(Demande d : demandes) { %>
                                    <option value="<%= d.getIdDemande() %>">
                                        Demande #<%= d.getIdDemande() %> - <%= d.getLieu() %>
                                    </option>
                                <% } %>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Statut </label>
                            <div class="input-group">
                                <select id="statusId" name="statusId" class="form-control" required>
                                    <option value="">-- Choisir un statut --</option>
                                    <% for(Status s : statuses) { %>
                                        <option value="<%= s.getIdStatus() %>"><%= s.getLibelle() %></option>
                                    <% } %>
                                </select>
                                <button class="btn btn-outline-success" type="button" onclick="openModal()">
                                    + Nouveau
                                </button>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Date </label>
                            <input type="datetime-local" name="date" class="form-control" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Observation</label>
                            <textarea name="observation" class="form-control" rows="3" placeholder="Notes..."></textarea>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="<%= request.getContextPath() %>/demandes/liste" class="btn btn-secondary">Annuler</a>
                            <button type="submit" class="btn btn-primary px-4">Enregistrer</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="statusModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">Nouveau Statut</h5>
                <button type="button" class="btn-close btn-close-white" onclick="closeModal()"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label for="newStatusLibelle" class="form-label">Libellé du Statut</label>
                    <input type="text" id="newStatusLibelle" class="form-control" placeholder="Ex: En cours...">
                </div>
                <div id="modalMessage" class="alert d-none small"></div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-light" onclick="closeModal()">Fermer</button>
                <button type="button" class="btn btn-primary" onclick="addNewStatus()">Ajouter</button>
            </div>
        </div>
    </div>
</div>

<script>
    function openModal() {
        const modalEl = document.getElementById('statusModal');
        modalEl.classList.add('show', 'd-block');
        modalEl.style.backgroundColor = 'rgba(0,0,0,0.5)';
    }

    function closeModal() {
        const modalEl = document.getElementById('statusModal');
        modalEl.classList.remove('show', 'd-block');
    }

    function addNewStatus() {
        const libelle = document.getElementById('newStatusLibelle').value.trim();
        const msg = document.getElementById('modalMessage');
        
        if (!libelle) {
            msg.className = "alert alert-danger";
            msg.innerText = "Le libellé est requis.";
            msg.classList.remove('d-none');
            return;
        }

        fetch('<%= request.getContextPath() %>/status/ajouter-ajax', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'libelle=' + encodeURIComponent(libelle)
        })
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                const select = document.getElementById('statusId');
                const opt = new Option(data.libelle, data.idStatus);
                select.add(opt);
                select.value = data.idStatus;
                closeModal();
            } else {
                msg.className = "alert alert-danger d-block";
                msg.innerText = data.message;
            }
        });
    }
</script>