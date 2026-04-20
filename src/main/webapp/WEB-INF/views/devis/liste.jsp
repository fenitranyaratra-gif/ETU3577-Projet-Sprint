<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List, sprint.forage.entity.Devis, sprint.forage.entity.DetailsDevis, java.math.BigDecimal" %>
<%
    List<Devis> devisList = (List<Devis>) request.getAttribute("devis");
%>
<div class="container mt-4">
    <h2>${titre}</h2>

    <a href="/devis/ajouter" class="btn btn-primary mb-3">+ Nouveau Devis</a>

    <table class="table table-bordered">
        <thead>
            <tr>
                <th>ID</th>
                <th>Demande / Client</th>
                <th>Type / Date</th>
                <th>Total</th>
                <th>Détails</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (devisList != null && !devisList.isEmpty()) {
                    for (Devis d : devisList) {
                        BigDecimal montantTotal = BigDecimal.ZERO;
            %>
            <tr>
                <td>#<%= d.getIdDevis() %></td>

                <td>
                    N° <%= d.getDemande().getIdDemande() %><br>
                    <%= d.getDemande().getClient().getNom() %>
                </td>

                <td>
                    <%= d.getTypeDevis().getLibelle() %><br>
                    <%= d.getDate() %>
                </td>

                <td>
                    <%
                        if (d.getDetailsDevis() != null) {
                            for (DetailsDevis detail : d.getDetailsDevis()) {
                                montantTotal = montantTotal.add(
                                    detail.getPrixUnitaire().multiply(BigDecimal.valueOf(detail.getQuantite()))
                                );
                            }
                        }
                    %>
                    <%= String.format("%,.0fAr", montantTotal) %>
                </td>

                <td>
                    <ul>
                        <%
                            if (d.getDetailsDevis() != null && !d.getDetailsDevis().isEmpty()) {
                                for (DetailsDevis detail : d.getDetailsDevis()) {
                        %>
                        <li>
                            <%= detail.getLibelle() %> (x<%= detail.getQuantite() %>) - 
                            <%= String.format("%,.0f", detail.getPrixUnitaire()) %> AR
                        </li>
                        <% 
                                }
                            } else { 
                        %>
                        <li>Aucun détail</li>
                        <% } %>
                    </ul>
                </td>

            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="5">Aucun devis disponible</td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>