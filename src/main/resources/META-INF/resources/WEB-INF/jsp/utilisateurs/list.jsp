<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<!-- En-tête avec bouton à droite -->
<div class="mb-4">
    <h1 class="h3 mb-2 text-gray-800">Gestion des Utilisateurs</h1>
    <div class="d-flex justify-content-end">
        <a href="/utilisateurs/nouveau" class="btn btn-primary shadow-sm" style="width: auto; padding: 0.5rem 1.5rem;">
            <i class="bi bi-plus-circle me-1"></i> Nouvel Utilisateur
        </a>
    </div>
</div>

<!-- Messages de notification -->
<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i> ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle-fill me-2"></i> ${error}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<!-- Tableau des utilisateurs -->
<div class="card shadow mb-4">
    <div class="card-header py-3">
        <h6 class="m-0 font-weight-bold text-primary">Liste des utilisateurs enregistrés</h6>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-bordered table-hover" id="dataTable" width="100%" cellspacing="0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nom</th>
                        <th>Email</th>
                        <th>Rôle</th>
                        <th class="text-center" style="width: 120px;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${utilisateurs}" var="user">
                        <tr>
                            <td class="align-middle">${user.id}</td>
                            <td class="align-middle">${user.nom}</td>
                            <td class="align-middle">${user.email}</td>
                            <td class="align-middle">
                                <span class="badge bg-info text-dark">${user.role != null ? user.role : 'Utilisateur'}</span>
                            </td>
                            <td class="text-center align-middle">
                                <div class="d-flex justify-content-center gap-2">
                                    <a href="/utilisateurs/modifier/${user.id}" class="btn btn-warning btn-sm p-1 px-2" title="Modifier" style="font-size: 0.8rem;">
                                        <i class="bi bi-pencil-fill"></i>
                                    </a>
                                    <a href="/utilisateurs/supprimer/${user.id}" class="btn btn-danger btn-sm p-1 px-2" title="Supprimer" style="font-size: 0.8rem;"
                                       onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur ?');">
                                        <i class="bi bi-trash-fill"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty utilisateurs}">
                        <tr>
                            <td colspan="5" class="text-center py-4 text-muted">
                                <i class="bi bi-inbox display-4 d-block mb-3"></i>
                                Aucun utilisateur trouvé. Commencez par en ajouter un !
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>