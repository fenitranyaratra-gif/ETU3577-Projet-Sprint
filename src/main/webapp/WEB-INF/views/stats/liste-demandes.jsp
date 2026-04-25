<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List, sprint.forage.entity.Demande, sprint.forage.entity.DemandeStatus" %>

<%
    List<Demande> demandes = (List<Demande>) request.getAttribute("demandes");
    String titre = (String) request.getAttribute("titre");
%>

<div class="container-fluid py-4">
    <div class="mb-4 d-flex justify-content-between align-items-center">
        <div>
            <h2 class="fw-bold text-dark"><%= titre %></h2>
            <hr class="w-25 text-primary" style="height: 3px;">
        </div>
        <a href="/stats/affera" class="btn btn-outline-secondary">← Retour aux stats</a>
    </div>

    <div class="card border-0 shadow-sm" style="border-radius: 15px;">
        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">ID</th>
                        <th>Client</th>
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
                            <td class="ps-4"><%= demande.getIdDemande() %></td>
                            <td><%= demande.getClient().getNom() %></td>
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
                                    Voir détails
                                </a>
                            </td>
                        </tr>
                    <% } 
                    } else { %>
                        <tr>
                            <td colspan="7" class="text-center py-4">Aucune demande trouvée</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

