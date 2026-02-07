<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <div class="card shadow mb-4">
            <div class="card-header py-3">
                <h6 class="m-0 font-weight-bold text-primary">
                    ${utilisateur.id != null ? 'Modifier l\\u0027utilisateur' : 'Nouvel utilisateur'}
                </h6>
            </div>
            <div class="card-body">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i> ${error}
                    </div>
                </c:if>

                <form action="/utilisateurs/sauvegarder" method="post">
                    <input type="hidden" name="id" value="${utilisateur.id}" />

                    <div class="mb-3">
                        <label for="nom" class="form-label">Nom complet</label>
                        <input type="text" class="form-control" id="nom" name="nom"
                               value="${utilisateur.nom}" required placeholder="Ex: Jean Dupont">
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">Adresse Email</label>
                        <input type="email" class="form-control" id="email" name="email"
                               value="${utilisateur.email}" required placeholder="Ex: jean.dupont@example.com">
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label">Mot de passe</label>
                        <input type="password" class="form-control" id="password" name="password"
                               placeholder="${utilisateur.id != null ? 'Laisser vide pour ne pas changer' : 'Mot de passe requis'}"
                               ${utilisateur.id == null ? 'required' : ''}>
                    </div>

                    <div class="mb-4">
                        <label for="role" class="form-label">Rôle</label>
                        <select class="form-select" id="role" name="role">
                            <option value="UTILISATEUR" ${utilisateur.role == 'UTILISATEUR' ? 'selected' : ''}>Utilisateur</option>
                            <option value="ADMIN" ${utilisateur.role == 'ADMIN' ? 'selected' : ''}>Administrateur</option>
                            <option value="GESTIONNAIRE" ${utilisateur.role == 'GESTIONNAIRE' ? 'selected' : ''}>Gestionnaire</option>
                        </select>
                    </div>

                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                        <a href="/utilisateurs" class="btn btn-light me-md-2">Annuler</a>
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-save me-1"></i> Enregistrer
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>