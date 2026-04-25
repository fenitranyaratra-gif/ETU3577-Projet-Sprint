<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.util.List, java.util.Map, sprint.forage.entity.Status" %>

<%
    BigDecimal montantTotal = (BigDecimal) request.getAttribute("affera");
    Long isa = (Long) request.getAttribute("clientsIsa");
    Long isaDevis = (Long) request.getAttribute("isaDevis");
    List<Status> allStatuses = (List<Status>) request.getAttribute("allStatuses");
    Map<Long, Long> statusCounts = (Map<Long, Long>) request.getAttribute("statusCounts");
%>

<div class="container-fluid py-4">
    <h2 class="fw-bold mb-4">Tableau de Bord</h2>

    <!-- 3 cartes principales -->
    <div class="row mb-4">
        <div class="col-md-4">
            <a href="/devis/liste" class="text-decoration-none">
                <div class="card bg-primary text-white">
                    <div class="card-body">
                        <h6>Chiffre d'Affaires</h6>
                        <h3><%= montantTotal != null ? String.format("%,.0f", montantTotal) : "0" %> AR</h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="/clients/liste" class="text-decoration-none">
                <div class="card bg-success text-white">
                    <div class="card-body">
                        <h6>Total Clients</h6>
                        <h3><%= isa != null ? isa : "0" %></h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="/stats/liste-devis" class="text-decoration-none">
                <div class="card bg-info text-white">
                    <div class="card-body">
                        <h6>Total Devis</h6>
                        <h3><%= isaDevis != null ? isaDevis : "0" %></h3>
                    </div>
                </div>
            </a>
        </div>
    </div>

    <!-- 3 cartes demandes -->
    <div class="row mb-4">
        <div class="col-md-4">
            <a href="/stats/demandes-filtre?type=toutes" class="text-decoration-none">
                <div class="card border">
                    <div class="card-body">
                        <h6>Total Demandes</h6>
                        <h3 class="text-primary"><%= request.getAttribute("totalDemandes") != null ? request.getAttribute("totalDemandes") : "0" %></h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="/stats/demandes-filtre?type=avec-devis" class="text-decoration-none">
                <div class="card border">
                    <div class="card-body">
                        <h6>Avec Devis</h6>
                        <h3 class="text-success"><%= request.getAttribute("demandesAvecDevis") != null ? request.getAttribute("demandesAvecDevis") : "0" %></h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="/stats/demandes-filtre?type=sans-devis" class="text-decoration-none">
                <div class="card border">
                    <div class="card-body">
                        <h6>Sans Devis</h6>
                        <h3 class="text-warning"><%= request.getAttribute("demandesSansDevis") != null ? request.getAttribute("demandesSansDevis") : "0" %></h3>
                    </div>
                </div>
            </a>
        </div>
    </div>

    <!-- Statistiques par statut (HISTORIQUE) -->
    <div class="card">
        <div class="card-header">
            <h5>Répartition par Statut (Historique complet)</h5>
            <small class="text-muted">Nombre total de fois où chaque statut a été attribué</small>
        </div>
        <div class="card-body">
            <div class="row">
                <% if (allStatuses != null && !allStatuses.isEmpty()) { 
                    for (Status status : allStatuses) { 
                        Long count = statusCounts != null ? statusCounts.get(status.getIdStatus()) : null;
                        if (count != null && count > 0) {  // Afficher seulement si > 0
                %>
                    <div class="col-md-3 mb-2">
                        <a href="/stats/demandes-par-statut/<%= status.getIdStatus() %>" class="text-decoration-none">
                            <div class="alert alert-secondary">
                                <strong><%= status.getLibelle() %> :</strong> <%= count %>
                            </div>
                        </a>
                    </div>
                <%      }
                    }
                } else { %>
                    <div class="col-12">Aucune donnée</div>
                <% } %>
            </div>
        </div>
    </div>
</div>

<style>
    .card {
        transition: transform 0.2s;
    }
    .card:hover {
        transform: translateY(-5px);
    }
    .alert {
        transition: transform 0.2s;
    }
    .alert:hover {
        transform: translateX(5px);
        background-color: #e9ecef;
    }
</style>
