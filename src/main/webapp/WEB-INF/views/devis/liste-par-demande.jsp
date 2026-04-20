<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List, sprint.forage.entity.Devis, sprint.forage.entity.Demande, sprint.forage.entity.DetailsDevis" %>
<%@ page import="java.math.BigDecimal" %>

<%
    Demande demande = (Demande) request.getAttribute("demande");
    List<Devis> devis = (List<Devis>) request.getAttribute("devis");
%>

<div class="container-fluid py-4">
    <div class="mb-4 d-flex justify-content-between align-items-center">
        <div>
            <h2 class="fw-bold text-dark">Devis de la demande #<%= demande.getIdDemande() %></h2>
            <p class="text-muted"><%= demande.getLieu() %> - <%= demande.getClient().getNom() %></p>
            <hr class="w-25 text-primary" style="height: 3px;">
        </div>
        <a href="/clients/<%= demande.getClient().getIdClient() %>/demandes" class="btn btn-outline-secondary">← Retour aux demandes</a>
    </div>

    <div class="card border-0 shadow-sm" style="border-radius: 15px;">
        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">ID Devis</th>
                        <th>Type</th>
                        <th>Date</th>
                        <th>Total</th>
                        <th class="text-center">Détails</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (devis != null && !devis.isEmpty()) { 
                        for (Devis d : devis) { 
                            // Calculer le total du devis
                            BigDecimal total = BigDecimal.ZERO;
                            if (d.getDetailsDevis() != null) {
                                for (DetailsDevis detail : d.getDetailsDevis()) {
                                    total = total.add(detail.getPrixUnitaire().multiply(new BigDecimal(detail.getQuantite())));
                                }
                            }
                    %>
                        <tr>
                            <td class="ps-4 fw-bold">#<%= d.getIdDevis() %></td>
                            <td><%= d.getTypeDevis().getLibelle() %></td>
                            <td><%= d.getDate() %></td>
                            <td class="fw-bold text-primary"><%= String.format("%,.0f", total) %> Ar</td>
                            <td class="text-center">
                                <a href="/devis/details/<%= d.getIdDevis() %>" class="btn btn-sm btn-outline-info">
                                    Voir détails
                                </a>
                            </td>
                         </tr>
                    <% } 
                    } else { %>
                        <tr>
                            <td colspan="5" class="text-center py-4">
                                Aucun devis trouvé pour cette demande.
                                <br>
                                <a href="/devis/ajouter?demandeId=<%= demande.getIdDemande() %>" class="btn btn-sm btn-primary mt-2">
                                    + Ajouter un devis
                                </a>
                            </td>
                         </tr>
                    <% } %>
                </tbody>
             </table>
        </div>
    </div>
    
    <div class="mt-3">
        <a href="/devis/ajouter?demandeId=<%= demande.getIdDemande() %>" class="btn btn-primary">
            + Ajouter un devis pour cette demande
        </a>
    </div>
</div>

