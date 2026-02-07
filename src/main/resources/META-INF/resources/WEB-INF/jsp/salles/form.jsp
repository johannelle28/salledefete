<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <div class="card shadow mb-4">
            <div class="card-header py-3">
                <h6 class="m-0 font-weight-bold text-primary">
                    ${salle.id != null ? 'Modifier la salle' : 'Nouvelle salle'}
                </h6>
            </div>
            <div class="card-body">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i> ${error}
                    </div>
                </c:if>

                <form action="/salles/sauvegarder" method="post">
                    <input type="hidden" name="id" value="${salle.id}" />

                    <div class="mb-3">
                        <label for="nom" class="form-label">Nom de la salle</label>
                        <input type="text" class="form-control" id="nom" name="nom"
                               value="${salle.nom}" required placeholder="Ex: Salle des Fêtes de Cotonou">
                    </div>

                    <div class="mb-3">
                        <label for="adresse" class="form-label">Adresse</label>
                        <input type="text" class="form-control" id="adresse" name="adresse"
                               value="${salle.adresse}" required placeholder="Ex: 123 Rue de la Paix">
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="capacite" class="form-label">Capacité (personnes)</label>
                            <input type="number" class="form-control" id="capacite" name="capacite"
                                   value="${salle.capacite}" required min="1">
                        </div>
                        <div class="col-md-6">
                            <label for="prix" class="form-label">Prix (FCFA)</label>
                            <input type="number" step="1" class="form-control" id="prix" name="prix"
                                   value="${salle.prix}" required min="0">
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="description" class="form-label">Description</label>
                        <textarea class="form-control" id="description" name="description" rows="3"
                                  placeholder="Décrivez les équipements, l'ambiance, etc.">${salle.description}</textarea>
                    </div>

                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                        <a href="/salles" class="btn btn-light me-md-2">Annuler</a>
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