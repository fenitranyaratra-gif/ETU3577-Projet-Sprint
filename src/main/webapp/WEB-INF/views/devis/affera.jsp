<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<%@ page import="java.util.List" %>
<%@ page import="sprint.forage.entity.Devis" %>
<%@ page import="sprint.forage.entity.DetailsDevis" %>
<%@ page import="java.math.BigDecimal" %>
<%
    BigDecimal montantTotal = (BigDecimal) request.getAttribute("affera");
%>
<div class="container mt-4">
    <h2>AFFAIRre : <%= montantTotal %>AR</h2>
</div>