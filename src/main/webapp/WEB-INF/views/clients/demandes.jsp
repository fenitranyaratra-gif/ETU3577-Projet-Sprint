<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List, sprint.forage.entity.Demande, sprint.forage.entity.Client, sprint.forage.entity.DemandeStatus" %>

<%
    Client client = (Client) request.getAttribute("client");
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
%>

<div class="container-fluid py-4">
    <div class="mb-4 d-flex justify-content-between align-items-center">
        <div>
            <h2 class="fw-bold text-dark">Demandes de <%= client.getNom() %></h2>
            <p class="text-muted">Contact: <%= client.getContact() %></p>
            <hr class="w-25 text-primary" style="height: 3px;">
        </div>
        <a href="/clients/liste" class="btn btn-outline-secondary">← Retour à la liste</a>
    </div>

    <div class="card border-0 shadow-sm" style="border-radius: 15px;">
        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">ID Demande</th>
                        <th>Lieu</th>
                        <th>District</th>
                        <th>Date</th>
                        <th>Statut actuel</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (demandes != null && !demandes.isEmpty()) { 
                        for (Demande demande : demandes) { 
                            DemandeStatus currentStatus = demande.getStatusesZao();
                    %>
                        <tr>
                            <td class="ps-4">
                                <a href="/devis/demande/<%= demande.getIdDemande() %>" class="fw-bold text-decoration-none">
                                    #<%= demande.getIdDemande() %>
                                </a>
                            </td>
                            <td><%= demande.getLieu() %></td>
                            <td><%= demande.getDistrict() != null ? demande.getDistrict() : "-" %></td>
                            <td><%= demande.getDate() %></td>
                            <td>
                                <% if (currentStatus != null) { %>
                                    <span class="badge bg-info"><%= currentStatus.getStatus().getLibelle() %></span>
                                <% } else { %>
                                    <span class="badge bg-secondary">Aucun</span>
                                <% } %>
                            </td>
                            <td class="text-center">
                                <a href="/demande-status/historique/<%= demande.getIdDemande() %>" class="btn btn-sm btn-outline-info">
                                    Voir historique
                                </a>
                             </td>
                         </tr>
                    <% } 
                    } else { %>
                        <tr>
                            <td colspan="6" class="text-center py-4">
                                Aucune demande trouvée pour ce client.
                             </td>
                         </tr>
                    <% } %>
                </tbody>
             </table>
        </div>
    </div>
    
    <div class="mt-3">
        <a href="/demandes/ajouter?clientId=<%= client.getIdClient() %>" class="btn btn-primary">
            + Ajouter une demande pour ce client
        </a>
    </div>
</div>

<style>
    .table a {
        color: #2c3e50;
        transition: color 0.2s;
    }
    .table a:hover {
        color: #667eea;
        text-decoration: underline !important;
    }
</style>

