package com.example.salledefete.controller;

import org.springframework.ui.Model;
import com.example.salledefete.service.ReservationService;
import com.example.salledefete.service.SalleService;
import com.example.salledefete.service.UtilisateurService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
    public class HomeController {

        @Autowired
        private UtilisateurService utilisateurService;

        @Autowired
        private SalleService salleService;

        @Autowired
        private ReservationService reservationService;

        @GetMapping("/")
        public String home(Model model) {
            // Compter les statistiques
            long nbUtilisateurs = utilisateurService.getTousLesUtilisateurs().size();
            long nbSalles = salleService.getToutesLesSalles().size();
            long nbReservations = reservationService.getToutesLesReservations().size();

            // Passer les données à la vue
            model.addAttribute("nbUtilisateurs", nbUtilisateurs);
            model.addAttribute("nbSalles", nbSalles);
            model.addAttribute("nbReservations", nbReservations);
            model.addAttribute("pageActive", "home");
            model.addAttribute("title", "Accueil - Réservation de Salles");

            return "index";
        }
    }
