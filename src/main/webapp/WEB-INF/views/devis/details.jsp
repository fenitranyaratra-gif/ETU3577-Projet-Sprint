<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List, sprint.forage.entity.Devis, sprint.forage.entity.DetailsDevis, java.math.BigDecimal" %>

<%
    Devis devis = (Devis) request.getAttribute("devis");
    List<DetailsDevis> details = (List<DetailsDevis>) request.getAttribute("details");
    BigDecimal total = (BigDecimal) request.getAttribute("total");
%>

<div class="container-fluid py-4">
    <div class="mb-4 d-flex justify-content-between align-items-center">
        <div>
            <h2 class="fw-bold text-dark">Détails du Devis #<%= devis.getIdDevis() %></h2>
            <p class="text-muted">
                Demande #<%= devis.getDemande().getIdDemande() %> - 
                <%= devis.getDemande().getLieu() %> - 
                <%= devis.getDemande().getClient().getNom() %>
            </p>
            <hr class="w-25 text-primary" style="height: 3px;">
        </div>
        <a href="/devis/demande/<%= devis.getDemande().getIdDemande() %>" class="btn btn-outline-secondary">← Retour aux devis</a>
    </div>

    <div class="row">
        <div class="col-md-8">
            <div class="card border-0 shadow-sm" style="border-radius: 15px;">
                <div class="card-header bg-white border-0 pt-4 px-4">
                    <h5 class="fw-bold mb-0">📋 Liste des prestations</h5>
                </div>
                <div class="table-responsive">
                    <table class="table align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-4">Libellé</th>
                                <th>Prix unitaire</th>
                                <th>Quantité</th>
                                <th class="text-end pe-4">Total</th>
                             </tr>
                        </thead>
                        <tbody>
                            <% if (details != null && !details.isEmpty()) { 
                                for (DetailsDevis detail : details) { 
                                    BigDecimal ligneTotal = detail.getPrixUnitaire().multiply(new BigDecimal(detail.getQuantite()));
                            %>
                                 <tr>
                                    <td class="ps-4"><%= detail.getLibelle() %></td>
                                    <td><%= String.format("%,.0f", detail.getPrixUnitaire()) %> Ar</td>
                                    <td><%= detail.getQuantite() %></td>
                                    <td class="text-end pe-4"><%= String.format("%,.0f", ligneTotal) %> Ar</td>
                                 </tr>
                            <% } 
                            } else { %>
                                 <tr>
                                    <td colspan="4" class="text-center py-4">Aucun détail trouvé</td>
                                 </tr>
                            <% } %>
                        </tbody>
                        <tfoot class="table-light">
                            <tr>
                                <td colspan="3" class="ps-4 fw-bold">TOTAL</td>
                                <td class="text-end pe-4 fw-bold text-primary"><%= String.format("%,.0f", total) %> Ar</td>
                             </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
        </div>
        
        <div class="col-md-4">
            <div class="card border-0 shadow-sm" style="border-radius: 15px;">
                <div class="card-body">
                    <h6 class="fw-bold mb-3">Informations</h6>
                    <hr>
                    <p><strong>Type de devis:</strong> <%= devis.getTypeDevis().getLibelle() %></p>
                    <p><strong>Date de création:</strong> <%= devis.getDate() %></p>
                    <p><strong>Demande associée:</strong> #<%= devis.getDemande().getIdDemande() %></p>
                    <p><strong>Client:</strong> <%= devis.getDemande().getClient().getNom() %></p>
                    <p><strong>Contact:</strong> <%= devis.getDemande().getClient().getContact() %></p>
                </div>
            </div>
        </div>
    </div>
</div>
