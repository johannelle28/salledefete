<%@ include file="../header.jsp" %>

<!-- Titre de la page -->
<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="bi bi-people-fill"></i> Liste des Utilisateurs</h2>
    <a href="${pageContext.request.contextPath}/utilisateurs/nouveau" class="btn btn-primary">
        <i class="bi bi-plus-circle"></i> Nouvel Utilisateur
    </a>
</div>

<!-- Messages de succès/erreur -->
<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle-fill"></i> ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle-fill"></i> ${error}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<!-- Tableau des utilisateurs -->
<div class="card">
    <div class="card-header">
        <i class="bi bi-table"></i> Tous les utilisateurs
    </div>
    <div class="card-body">
        <c:choose>
            <c:when test="${empty utilisateurs}">
                <div class="alert alert-info">
                    <i class="bi bi-info-circle"></i> Aucun utilisateur enregistré pour le moment.
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nom</th>
                                <th>Email</th>
                                <th>Nombre de réservations</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="utilisateur" items="${utilisateurs}">
                                <tr>
                                    <td>${utilisateur.id}</td>
                                    <td><i class="bi bi-person-circle"></i> ${utilisateur.nom}</td>
                                    <td><i class="bi bi-envelope"></i> ${utilisateur.email}</td>
                                    <td>
                                        <span class="badge bg-info">
                                            ${utilisateur.reservations.size()} réservation(s)
                                        </span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/utilisateurs/modifier/${utilisateur.id}"
                                           class="btn btn-sm btn-warning" title="Modifier">
                                            <i class="bi bi-pencil-square"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/utilisateurs/supprimer/${utilisateur.id}"
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur ?');"
                                           title="Supprimer">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="../footer.jsp" %>