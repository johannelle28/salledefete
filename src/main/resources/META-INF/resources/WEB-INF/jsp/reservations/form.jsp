<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <div class="card shadow mb-4">
            <div class="card-header py-3">
                <h6 class="m-0 font-weight-bold text-primary">
                    ${reservation.id != null ? 'Modifier la réservation' : 'Nouvelle réservation'}
                </h6>
            </div>
            <div class="card-body">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i> ${error}
                    </div>
                </c:if>

                <form action="/reservations/sauvegarder" method="post">
                    <input type="hidden" name="id" value="${reservation.id}" />

                    <div class="mb-3">
                        <label for="utilisateur" class="form-label">Utilisateur</label>
                        <select class="form-select" id="utilisateur" name="utilisateur.id" required>
                            <option value="">Sélectionner un utilisateur</option>
                            <c:forEach items="${utilisateurs}" var="user">
                                <option value="${user.id}" ${reservation.utilisateur.id == user.id ? 'selected' : ''}>
                                    ${user.nom} (${user.email})
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="salle" class="form-label">Salle</label>
                        <select class="form-select" id="salle" name="salle.id" required>
                            <option value="">Sélectionner une salle</option>
                            <c:forEach items="${salles}" var="salle">
                                <option value="${salle.id}" ${reservation.salle.id == salle.id ? 'selected' : ''}>
                                    ${salle.nom} (${salle.capacite} pers.)
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="dateDebut" class="form-label">Date de début</label>
                            <input type="datetime-local" class="form-control" id="dateDebut" name="dateDebut"
                                   value="${reservation.dateDebut}" required>
                        </div>
                        <div class="col-md-6">
                            <label for="dateFin" class="form-label">Date de fin</label>
                            <input type="datetime-local" class="form-control" id="dateFin" name="dateFin"
                                   value="${reservation.dateFin}" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="statut" class="form-label">Statut</label>
                        <select class="form-select" id="statut" name="statut">
                            <option value="EN_ATTENTE" ${reservation.statut == 'EN_ATTENTE' ? 'selected' : ''}>En attente</option>
                            <option value="CONFIRMEE" ${reservation.statut == 'CONFIRMEE' ? 'selected' : ''}>Confirmée</option>
                            <option value="ANNULEE" ${reservation.statut == 'ANNULEE' ? 'selected' : ''}>Annulée</option>
                        </select>
                    </div>

                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                        <a href="/reservations" class="btn btn-light me-md-2">Annuler</a>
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