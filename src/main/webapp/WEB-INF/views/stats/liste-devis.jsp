<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List, sprint.forage.entity.Devis" %>

<%
    List<Devis> devis = (List<Devis>) request.getAttribute("devis");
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
                        <th class="ps-4">ID Devis</th>
                        <th>Type</th>
                        <th>Date</th>
                        <th>Demande associée</th>
                        <th>Client</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (devis != null && !devis.isEmpty()) { 
                        for (Devis d : devis) { 
                    %>
                        <tr>
                            <td class="ps-4"><%= d.getIdDevis() %></td>
                            <td><%= d.getTypeDevis().getLibelle() %></td>
                            <td><%= d.getDate() %></td>
                            <td><%= d.getDemande() != null ? d.getDemande().getLieu() : "-" %></td>
                            <td><%= d.getDemande() != null ? d.getDemande().getClient().getNom() : "-" %></td>
                            <td class="text-center">
                                <a href="/devis/details/<%= d.getIdDevis() %>" class="btn btn-sm btn-outline-info">
                                    Voir détails
                                </a>
                            </td>
                        </tr>
                    <% } 
                    } else { %>
                        <tr>
                            <td colspan="6" class="text-center py-4">Aucun devis trouvé</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

