<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<!-- En-tête avec bouton à droite -->
<div class="mb-4">
    <h1 class="h3 mb-2 text-gray-800">Gestion des Salles</h1>
    <div class="d-flex justify-content-end">
        <a href="/salles/nouveau" class="btn btn-success shadow-sm" style="width: auto; padding: 0.5rem 1.5rem;">
            <i class="bi bi-plus-circle me-1"></i> Nouvelle Salle
        </a>
    </div>
</div>

<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i> ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<div class="row">
    <c:forEach items="${salles}" var="salle">
        <div class="col-lg-4 col-md-6 mb-4">
            <div class="card h-100 shadow-sm border-0 overflow-hidden">
                <!-- Image placeholder -->
                <div class="bg-light text-center py-5 text-muted">
                    <i class="bi bi-image display-4"></i>
                </div>
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title font-weight-bold text-dark">${salle.nom}</h5>
                    <p class="card-text text-muted small mb-2">
                        <i class="bi bi-geo-alt-fill text-danger"></i> ${salle.adresse}
                    </p>
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="badge rounded-pill bg-light text-primary px-3 py-2 fw-bold"><i class="bi bi-people-fill me-1"></i> ${salle.capacite} pers.</span>
                        <span class="font-weight-bold text-success fs-5">${salle.prix} FCFA</span>
                    </div>
                    <p class="card-text small text-muted flex-grow-1">${salle.description}</p>
                    <div class="d-flex justify-content-center gap-2 mt-3">
                        <a href="/salles/modifier/${salle.id}" class="btn btn-warning btn-sm flex-grow-1">
                            <i class="bi bi-pencil"></i> Modifier
                        </a>
                        <a href="/salles/supprimer/${salle.id}" class="btn btn-outline-danger btn-sm flex-grow-1"
                           onclick="return confirm('Supprimer cette salle ?');">
                            <i class="bi bi-trash"></i> Supprimer
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>

    <c:if test="${empty salles}">
        <div class="col-12 text-center py-5">
            <div class="d-flex flex-column align-items-center">
                <div class="bg-light rounded-circle p-4 mb-3">
                    <i class="bi bi-building-slash display-4 text-secondary"></i>
                </div>
                <h5 class="fw-bold">Aucune salle disponible</h5>
                <p class="mb-0 text-muted">Commencez par ajouter une nouvelle salle.</p>
            </div>
        </div>
    </c:if>
</div>

<%@ include file="../footer.jsp" %>