<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List, sprint.forage.entity.Demande, sprint.forage.entity.TypeDevis" %>
<%
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
    List<TypeDevis> typesDevis = (List<TypeDevis>) request.getAttribute("typesDevis");
%>

<div class="container-fluid py-4">
    <div class="mb-4">
        <h2 class="fw-bold text-dark">${titre}</h2>
        <hr class="w-25 text-primary" style="height: 3px;">
    </div>

    <div class="row justify-content-center">
        <div class="col-md-10">
            <div class="card border-0 shadow-sm" style="border-radius: 15px;">
                <div class="card-body p-4">
                    <form id="devisForm" action="/devis/ajouter-avec-details" method="post">
                        
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <label for="searchDemandeId" class="form-label">ID Demande *</label>
                                <input type="number"
                                       class="form-control"
                                       id="searchDemandeId"
                                       name="searchDemandeId"
                                       placeholder="Entrer l'ID de la demande"
                                       onblur="chargerDemande()"
                                       required>
                                <small class="text-muted">Saisissez l'ID et cliquez en dehors pour charger</small>
                            </div>
                            
                            <div class="col-md-6">
                                <label for="typeDevisId" class="form-label">Type de Devis *</label>
                                <select class="form-control" id="typeDevisId" name="typeDevisId" required>
                                    <option value="">Sélectionner un type de devis</option>
                                    <% for(TypeDevis type : typesDevis) { %>
                                        <option value="<%= type.getIdTypeDevis() %>"><%= type.getLibelle() %></option>
                                    <% } %>
                                </select>
                            </div>
                        </div>
                        
                        <div id="demandeInfo" class="alert d-none mt-2 mb-4"></div>
                        
                        <input type="hidden" id="demandeId" name="demandeId" value="">

                        <div class="mt-4">
                            <h5 class="fw-bold mb-3">Détails an'ilay devis</h5>
                            
                            <div class="table-responsive">
                                <table class="table table-bordered align-middle" id="detailsTable">
                                    <thead class="table-light">
                                        <tr>
                                            <th style="width:40%">Libellé *</th>
                                            <th style="width:20%">Prix Unitaire *</th>
                                            <th style="width:15%">Quantité *</th>
                                            <th style="width:20%">Montant</th>
                                            <th style="width:5%">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody id="tableBody">
                                    </tbody>
                                    <tfoot class="table-light">
                                        <tr>
                                            <td colspan="3" class="text-end fw-bold fs-5">TOTAL :</td>
                                            <td class="fw-bold text-primary fs-5" id="totalMontant"> AR</td>
                                            <td></td>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>

                            <div class="mt-2 mb-4">
                                <button type="button" class="btn btn-outline-success" onclick="ajouterLigne()">
                                    + Ajouter une ligne
                                </button>
                            </div>
                        </div>

                        <div class="d-flex justify-content-between mt-4">
                            <a href="/devis/liste" class="btn btn-secondary">Annuler</a>
                            <button type="submit" class="btn btn-primary" id="submitBtn" disabled>
                                Créerna
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    let ligneCount = 0;
    let demandeValidee = false;

    function chargerDemande() {
        let id = document.getElementById('searchDemandeId').value.trim();
        let infoDiv = document.getElementById('demandeInfo');
        let demandeIdHidden = document.getElementById('demandeId');
        let submitBtn = document.getElementById('submitBtn');
        
        if (!id || isNaN(id) || parseInt(id) <= 0) {
            infoDiv.className = 'alert alert-warning mt-2 mb-4';
            infoDiv.innerHTML = 'Veuillez saisir un ID valide (nombre positif)';
            infoDiv.classList.remove('d-none');
            demandeIdHidden.value = '';
            demandeValidee = false;
            submitBtn.disabled = true;
            return;
        }

        let url = '/api/demandes/' + id;
        
        infoDiv.className = 'alert alert-info mt-2 mb-4';
        infoDiv.classList.remove('d-none');
        infoDiv.innerHTML = 'Recherche de la demande... <i class="bi bi-hourglass-split"></i>';

        fetch(url)
            .then(function(response) {
                if (!response.ok) {
                    throw new Error('Demande tsy hita (HTTP ' + response.status + ')');
                }
                return response.json();
            })
            .then(function(data) {
                infoDiv.className = 'alert alert-success mt-2 mb-4';
                infoDiv.innerHTML = 
                    '<strong>Mety</strong><br>' +
                    'ID: ' + data.idDemande + '<br>' +
                    'Client: ' + (data.nomClient || 'N/A') + '<br>' +
                    'Lieu: ' + (data.lieu || 'N/A') + '<br>' +
                    'Adresse: ' + (data.adresse || 'N/A') + '<br>' +
                    'District: ' + (data.district || 'N/A');
                
                demandeIdHidden.value = data.idDemande;
                demandeValidee = true;
                submitBtn.disabled = false;
            })
            .catch(function(error) {
                infoDiv.className = 'alert alert-danger mt-2 mb-4';
                infoDiv.innerHTML = 'Erreur : ' + error.message;
                demandeIdHidden.value = '';
                demandeValidee = false;
                submitBtn.disabled = true;
            });
    }
function ajouterLigne() {
    ligneCount++;
    const tbody = document.getElementById('tableBody');

    const newRow = document.createElement('tr');
    newRow.setAttribute('data-ligne-id', ligneCount);

    newRow.innerHTML =
        '<td>' +
            '<input type="text" class="form-control" name="details[' + ligneCount + '].libelle" required>' +
        '</td>' +
        '<td>' +
            '<input type="number" class="form-control prix-unitaire" ' +
                   'name="details[' + ligneCount + '].prixUnitaire" ' +
                   'step="0.01" min="0" required>' +
        '</td>' +
        '<td>' +
            '<input type="number" class="form-control quantite" ' +
                   'name="details[' + ligneCount + '].quantite" ' +
                   'value="1" min="1" required>' +
        '</td>' +
        '<td>' +
            '<input type="text" class="form-control montant-ligne" readonly value="0 AR">' +
        '</td>' +
        '<td>' +
            '<button type="button" class="btn btn-danger btn-sm btn-supprimer">Sup</button>' +
        '</td>';

    tbody.appendChild(newRow);

    const prixInput   = newRow.querySelector('.prix-unitaire');
    const quantiteInput = newRow.querySelector('.quantite');
    const btnSupprimer  = newRow.querySelector('.btn-supprimer');

    prixInput.addEventListener('input', calculerLigne);
    quantiteInput.addEventListener('input', calculerLigne);

    btnSupprimer.addEventListener('click', function() {
        newRow.remove();
        calculerTotal();
    });
}

    function calculerLigne(event) {
    const row = event.target.closest('tr');

    const prixInput = row.querySelector('.prix-unitaire');
    const quantiteInput = row.querySelector('.quantite');
    const montantInput = row.querySelector('.montant-ligne');

    let prixUnitaire = parseFloat(prixInput.value) || 0;
    const quantite = parseInt(quantiteInput.value) || 0;
    let prixTenaIzy = prixUnitaire;
    
    let pourcentageRemise = 10;
    if (prixUnitaire >= 1000000) {
        let montantReduction = (prixUnitaire * pourcentageRemise) / 100;
        prixTenaIzy = prixUnitaire - montantReduction;

        prixInput.classList.add('text-success', 'fw-bold'); 
    } else {
        prixInput.classList.remove('text-success', 'fw-bold');
    }

    const montant = prixTenaIzy * quantite;

    montantInput.setAttribute('data-valeur', montant);
    montantInput.value = montant.toLocaleString('fr-FR') + ' AR';

    calculerTotal();
}

    function calculerTotal() {
    let total = 0;
    document.querySelectorAll('.montant-ligne').forEach(function(input) {
        const val = parseFloat(input.getAttribute('data-valeur')) || 0;
        total += val;
    });
    
    const totalAffichage = document.getElementById('totalMontant');
    totalAffichage.textContent = total.toLocaleString('fr-FR') + ' AR';
}

    window.onload = function() {
        ajouterLigne();
    };
</script>

<style>
    .prix-unitaire, .quantite {
        text-align: right;
    }
    .montant-ligne {
        text-align: right;
        font-weight: bold;
        color: #0d6efd;
    }
    #demandeInfo {
        border-left: 4px solid;
    }
    .alert-success {
        border-left-color: #198754;
    }
    .alert-danger {
        border-left-color: #dc3545;
    }
    .alert-info {
        border-left-color: #0dcaf0;
    }
    .alert-warning {
        border-left-color: #ffc107;
    }
    .btn-danger {
        padding: 0.25rem 0.5rem;
        font-size: 0.875rem;
    }
</style>