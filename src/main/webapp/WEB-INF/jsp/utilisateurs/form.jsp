<%@ include file="../header.jsp" %>

<!-- Titre de la page -->
<div class="mb-4">
    <h2>
        <i class="bi bi-person-plus-fill"></i>
        ${utilisateur.id != null ? 'Modifier' : 'Nouvel'} Utilisateur
    </h2>
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Accueil</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/utilisateurs">Utilisateurs</a></li>
            <li class="breadcrumb-item active">${utilisateur.id != null ? 'Modifier' : 'Nouveau'}</li>
        </ol>
    </nav>
</div>

<!-- Messages d'erreur -->
<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle-fill"></i> ${error}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<!-- Formulaire -->
<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card">
            <div class="card-header">
                <i class="bi bi-pencil-square"></i> Informations de l'utilisateur
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/utilisateurs/sauvegarder" method="post">

                    <!-- ID caché (pour la modification) -->
                    <c:if test="${utilisateur.id != null}">
                        <input type="hidden" name="id" value="${utilisateur.id}">
                    </c:if>

                    <!-- Nom -->
                    <div class="mb-3">
                        <label for="nom" class="form-label">
                            <i class="bi bi-person"></i> Nom complet
                            <span class="text-danger">*</span>
                        </label>
                        <input type="text"
                               class="form-control"
                               id="nom"
                               name="nom"
                               value="${utilisateur.nom}"
                               required
                               placeholder="Ex: Jean Dupont">
                    </div>

                    <!-- Email -->
                    <div class="mb-3">
                        <label for="email" class="form-label">
                            <i class="bi bi-envelope"></i> Adresse email
                            <span class="text-danger">*</span>
                        </label>
                        <input type="email"
                               class="form-control"
                               id="email"
                               name="email"
                               value="${utilisateur.email}"
                               required
                               placeholder="Ex: jean.dupont@email.com">
                    </div>

                    <!-- Mot de passe -->
                    <div class="mb-3">
                        <label for="motDePasse" class="form-label">
                            <i class="bi bi-key"></i> Mot de passe
                            <c:if test="${utilisateur.id == null}">
                                <span class="text-danger">*</span>
                            </c:if>
                            <c:if test="${utilisateur.id != null}">
                                <small class="text-muted">(Laisser vide pour ne pas modifier)</small>
                            </c:if>
                        </label>
                        <input type="password"
                               class="form-control"
                               id="motDePasse"
                               name="motDePasse"
                               ${utilisateur.id == null ? 'required' : ''}
                               placeholder="Entrez le mot de passe">
                    </div>

                    <!-- Boutons -->
                    <div class="d-flex justify-content-between">
                        <a href="${pageContext.request.contextPath}/utilisateurs" class="btn btn-secondary">
                            <i class="bi bi-x-circle"></i> Annuler
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-save"></i> Enregistrer
                        </button>
                    </div>

                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>