<%@ include file="header.jsp" %>

<!-- Hero Section -->
<div class="text-center mb-5 fade-in">
    <h1 class="display-4 fw-bold text-gradient mb-3">
        <i class="bi bi-calendar-check-fill"></i>
        Bienvenue sur la Plateforme de Réservation
    </h1>
    <p class="lead text-muted">
        Gérez facilement vos salles de fête et réservations en ligne
    </p>
</div>

<!-- Statistiques -->
<div class="row mb-5">
    <div class="col-md-4">
        <div class="stat-card" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
            <h2><i class="bi bi-people-fill"></i> ${nbUtilisateurs}</h2>
            <p>Utilisateurs enregistrés</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="stat-card" style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);">
            <h2><i class="bi bi-building"></i> ${nbSalles}</h2>
            <p>Salles disponibles</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="stat-card" style="background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);">
            <h2><i class="bi bi-calendar-event"></i> ${nbReservations}</h2>
            <p>Réservations actives</p>
        </div>
    </div>
</div>

<!-- Actions rapides -->
<div class="row">
    <div class="col-md-4 mb-4">
        <div class="card h-100 shadow-sm-hover">
            <div class="card-body text-center p-4">
                <i class="bi bi-person-plus-fill display-1 text-primary mb-3"></i>
                <h5 class="card-title">Gérer les Utilisateurs</h5>
                <p class="card-text text-muted">
                    Ajoutez, modifiez ou supprimez des utilisateurs de la plateforme.
                </p>
                <a href="${pageContext.request.contextPath}/utilisateurs" class="btn btn-primary">
                    <i class="bi bi-arrow-right-circle"></i> Accéder
                </a>
            </div>
        </div>
    </div>

    <div class="col-md-4 mb-4">
        <div class="card h-100 shadow-sm-hover">
            <div class="card-body text-center p-4">
                <i class="bi bi-building-add display-1 text-success mb-3"></i>
                <h5 class="card-title">Gérer les Salles</h5>
                <p class="card-text text-muted">
                    Consultez, ajoutez ou modifiez les salles de fête disponibles.
                </p>
                <a href="${pageContext.request.contextPath}/salles" class="btn btn-success">
                    <i class="bi bi-arrow-right-circle"></i> Accéder
                </a>
            </div>
        </div>
    </div>

    <div class="col-md-4 mb-4">
        <div class="card h-100 shadow-sm-hover">
            <div class="card-body text-center p-4">
                <i class="bi bi-calendar-plus-fill display-1 text-info mb-3"></i>
                <h5 class="card-title">Gérer les Réservations</h5>
                <p class="card-text text-muted">
                    Créez de nouvelles réservations et consultez les réservations existantes.
                </p>
                <a href="${pageContext.request.contextPath}/reservations" class="btn btn-info">
                    <i class="bi bi-arrow-right-circle"></i> Accéder
                </a>
            </div>
        </div>
    </div>
</div>

<!-- Informations supplémentaires -->
<div class="row mt-5">
    <div class="col-md-12">
        <div class="card">
            <div class="card-header">
                <i class="bi bi-info-circle"></i> À propos du projet
            </div>
            <div class="card-body">
                <h5 class="card-title">Projet de Programmation Java - IFRI Master 1</h5>
                <p class="card-text">
                    Cette plateforme web permet de gérer facilement les réservations de salles de fête.
                    Développée avec Spring Boot, JPA/Hibernate, PostgreSQL et Bootstrap 5.
                </p>
                <div class="row mt-3">
                    <div class="col-md-6">
                        <h6><i class="bi bi-gear-fill text-primary"></i> Technologies utilisées :</h6>
                        <ul class="list-unstyled">
                            <li><i class="bi bi-check-circle-fill text-success"></i> Spring Boot 4.0</li>
                            <li><i class="bi bi-check-circle-fill text-success"></i> Spring Data JPA</li>
                            <li><i class="bi bi-check-circle-fill text-success"></i> PostgreSQL</li>
                            <li><i class="bi bi-check-circle-fill text-success"></i> Bootstrap 5</li>
                        </ul>
                    </div>
                    <div class="col-md-6">
                        <h6><i class="bi bi-list-check text-info"></i> Fonctionnalités :</h6>
                        <ul class="list-unstyled">
                            <li><i class="bi bi-check-circle-fill text-success"></i> Gestion des utilisateurs (CRUD)</li>
                            <li><i class="bi bi-check-circle-fill text-success"></i> Gestion des salles (CRUD)</li>
                            <li><i class="bi bi-check-circle-fill text-success"></i> Gestion des réservations (CRUD)</li>
                            <li><i class="bi bi-check-circle-fill text-success"></i> Vérification de disponibilité</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>