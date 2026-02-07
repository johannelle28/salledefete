<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<!-- En-tête avec bouton à droite -->
<div class="mb-4">
    <h1 class="h3 mb-2 text-gray-800">Gestion des Réservations</h1>
    <div class="d-flex justify-content-end">
        <a href="/reservations/nouveau" class="btn btn-info text-white shadow-sm" style="width: auto; padding: 0.5rem 1.5rem;">
            <i class="bi bi-plus-circle me-1"></i> Nouvelle Réservation
        </a>
    </div>
</div>

<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i> ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<div class="card shadow mb-4">
    <div class="card-header py-3">
        <h6 class="m-0 font-weight-bold text-primary">Liste des réservations</h6>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-bordered table-hover" id="dataTable" width="100%" cellspacing="0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Utilisateur</th>
                        <th>Salle</th>
                        <th>Date de Début</th>
                        <th>Date de Fin</th>
                        <th>Statut</th>
                        <th class="text-center" style="width: 120px;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${reservations}" var="res">
                        <tr>
                            <td class="align-middle">${res.id}</td>
                            <td class="align-middle">${res.utilisateur.nom}</td>
                            <td class="align-middle">${res.salle.nom}</td>
                            <td class="align-middle">${res.dateDebut}</td>
                            <td class="align-middle">${res.dateFin}</td>
                            <td class="align-middle">
                                <span class="badge bg-warning text-dark">${res.statut}</span>
                            </td>
                            <td class="text-center align-middle">
                                <div class="d-flex justify-content-center gap-2">
                                    <a href="/reservations/modifier/${res.id}" class="btn btn-warning btn-sm p-1 px-2" title="Modifier" style="font-size: 0.8rem;">
                                        <i class="bi bi-pencil-fill"></i>
                                    </a>
                                    <a href="/reservations/supprimer/${res.id}" class="btn btn-danger btn-sm p-1 px-2" title="Supprimer" style="font-size: 0.8rem;"
                                       onclick="return confirm('Annuler cette réservation ?');">
                                        <i class="bi bi-trash-fill"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty reservations}">
                        <tr>
                            <td colspan="7" class="text-center py-4 text-muted">
                                <i class="bi bi-calendar-x display-4 d-block mb-3"></i>
                                Aucune réservation pour le moment.
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>