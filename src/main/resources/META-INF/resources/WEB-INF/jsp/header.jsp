<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title != null ? title : 'Réservation de Salles'}</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <!-- CSS personnalisé -->
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<!-- Navigation Moderne -->
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="/">
            <i class="bi bi-calendar-check-fill text-primary"></i> Event<span class="text-dark">Manager</span>
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link ${pageActive == 'home' ? 'active' : ''}" href="/">
                        Accueil
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${pageActive == 'utilisateurs' ? 'active' : ''}" href="/utilisateurs">
                        Utilisateurs
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${pageActive == 'salles' ? 'active' : ''}" href="/salles">
                        Salles
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${pageActive == 'reservations' ? 'active' : ''}" href="/reservations">
                        Réservations
                    </a>
                </li>
            </ul>
            <!-- Bouton de connexion fictif pour le style -->
            <a href="#" class="btn btn-primary ms-3 d-none d-lg-block" style="width: auto; padding: 0.5rem 1.5rem;">Connexion</a>
        </div>
    </div>
</nav>

<div class="main-content">