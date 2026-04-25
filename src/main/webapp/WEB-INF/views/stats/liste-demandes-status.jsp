<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List, sprint.forage.entity.DemandeStatus, sprint.forage.entity.Status" %>

<%
    List<DemandeStatus> demandeStatusList = (List<DemandeStatus>) request.getAttribute("demandeStatusList");
    Status status = (Status) request.getAttribute("status");
%>

<div class="container-fluid py-4">
    <div class="mb-4 d-flex justify-content-between align-items-center">
        <div>
            <h2 class="fw-bold text-dark">Historique: <%= status != null ? status.getLibelle() : "" %></h2>
            <p class="text-muted">Toutes les demandes qui ont eu ce statut</p>
            <hr class="w-25 text-primary" style="height: 3px;">
        </div>
        <a href="/stats/affera" class="btn btn-outline-secondary">← Retour aux stats</a>
    </div>

    <div class="card border-0 shadow-sm" style="border-radius: 15px;">
        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">ID Demande</th>
                        <th>Client</th>
                        <th>Lieu</th>
                        <th>Date du statut</th>
                        <th>Observation</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (demandeStatusList != null && !demandeStatusList.isEmpty()) { 
                        for (DemandeStatus ds : demandeStatusList) { 
                    %>
                        <tr>
                            <td class="ps-4">
                                <a href="/devis/demande/<%= ds.getDemande().getIdDemande() %>" class="fw-bold">
                                    #<%= ds.getDemande().getIdDemande() %>
                                </a>
                            </td>
                            <td><%= ds.getDemande().getClient().getNom() %></td>
                            <td><%= ds.getDemande().getLieu() %></td>
                            <td><%= ds.getDate() %></td>
                            <td>
                                <%= ds.getObservation() != null && !ds.getObservation().isEmpty() ? ds.getObservation() : "-" %>
                             </td>
                            <td class="text-center">
                                <a href="/demande-status/historique/<%= ds.getDemande().getIdDemande() %>" class="btn btn-sm btn-outline-info">
                                    Voir historique
                                </a>
                             </td>
                        </tr>
                    <% } 
                    } else { %>
                        <tr>
                            <td colspan="6" class="text-center py-4">
                                Aucune demande n'a jamais eu ce statut.
                             </td>
                        </tr>
                    <% } %>
                </tbody>
             </table>
        </div>
    </div>
</div>
