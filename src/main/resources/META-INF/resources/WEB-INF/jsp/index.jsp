<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ include file="header.jsp" %>

<!-- Hero Section -->
<header class="hero-section text-center">
    <div class="container">
        <h1 class="hero-title">Gérez vos événements simplement</h1>
        <p class="lead mb-5" style="opacity: 0.9;">Une solution complète pour la gestion de salles, d'utilisateurs et de réservations.</p>
        <a href="#actions" class="btn btn-light text-primary btn-lg" style="width: auto; padding: 1rem 3rem;">Commencer</a>
    </div>
</header>

<div class="container" style="margin-top: -5rem;">
    <!-- Statistiques Flottantes -->
    <div class="row mb-5">
        <div class="col-md-4 mb-3">
            <div class="stat-card border-left-primary">
                <div class="stat-text">
                    <span>Utilisateurs</span>
                    <h3>${nbUtilisateurs}</h3>
                </div>
                <i class="bi bi-people-fill stat-icon text-primary"></i>
            </div>
        </div>

        <div class="col-md-4 mb-3">
            <div class="stat-card border-left-success" style="border-left-color: var(--success);">
                <div class="stat-text">
                    <span style="color: var(--success);">Salles</span>
                    <h3>${nbSalles}</h3>
                </div>
                <i class="bi bi-building stat-icon text-success"></i>
            </div>
        </div>

        <div class="col-md-4 mb-3">
            <div class="stat-card border-left-info" style="border-left-color: var(--info);">
                <div class="stat-text">
                    <span style="color: var(--info);">Réservations</span>
                    <h3>${nbReservations}</h3>
                </div>
                <i class="bi bi-calendar-check-fill stat-icon text-info"></i>
            </div>
        </div>
    </div>

    <!-- Actions Rapides -->
    <div class="row" id="actions">
        <div class="col-12 mb-4">
            <h2 class="text-center font-weight-bold mb-4" style="color: var(--dark);">Que voulez-vous faire ?</h2>
        </div>

        <!-- Carte Utilisateurs -->
        <div class="col-lg-4 col-md-6 mb-4">
            <div class="card h-100">
                <div class="card-body">
                    <div class="card-icon-wrapper bg-light-primary">
                        <i class="bi bi-person-plus"></i>
                    </div>
                    <h5 class="card-title">Utilisateurs</h5>
                    <p class="card-text">Gérez la liste des membres, ajoutez de nouveaux profils ou modifiez les existants.</p>
                    <a href="/utilisateurs" class="btn btn-primary">Gérer</a>
                </div>
            </div>
        </div>

        <!-- Carte Salles -->
        <div class="col-lg-4 col-md-6 mb-4">
            <div class="card h-100">
                <div class="card-body">
                    <div class="card-icon-wrapper bg-light-success">
                        <i class="bi bi-shop"></i>
                    </div>
                    <h5 class="card-title">Salles</h5>
                    <p class="card-text">Consultez les disponibilités, ajoutez de nouvelles salles et mettez à jour les équipements.</p>
                    <a href="/salles" class="btn btn-success">Explorer</a>
                </div>
            </div>
        </div>

        <!-- Carte Réservations -->
        <div class="col-lg-4 col-md-6 mb-4">
            <div class="card h-100">
                <div class="card-body">
                    <div class="card-icon-wrapper bg-light-info">
                        <i class="bi bi-calendar-event"></i>
                    </div>
                    <h5 class="card-title">Réservations</h5>
                    <p class="card-text">Planifiez de nouveaux événements et suivez l'état de toutes les réservations en cours.</p>
                    <a href="/reservations" class="btn btn-info">Planifier</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>