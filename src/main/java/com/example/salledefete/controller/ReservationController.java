package com.example.salledefete.controller;

import com.example.salledefete.entity.Reservation;
import com.example.salledefete.service.ReservationService;
import com.example.salledefete.service.SalleService;
import com.example.salledefete.service.UtilisateurService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/reservations")
public class ReservationController {

    @Autowired
    private ReservationService reservationService;

    @Autowired
    private UtilisateurService utilisateurService;

    @Autowired
    private SalleService salleService;

    @GetMapping
    public String liste(Model model) {
        List<Reservation> reservations = reservationService.getToutesLesReservations();
        model.addAttribute("reservations", reservations);
        model.addAttribute("pageActive", "reservations");
        model.addAttribute("title", "Liste des Réservations");
        return "reservations/list";
    }

    @GetMapping("/nouveau")
    public String nouveauFormulaire(Model model) {
        model.addAttribute("reservation", new Reservation());
        // On charge les listes pour les selects
        model.addAttribute("utilisateurs", utilisateurService.getTousLesUtilisateurs());
        model.addAttribute("salles", salleService.getToutesLesSalles());
        
        model.addAttribute("pageActive", "reservations");
        model.addAttribute("title", "Nouvelle Réservation");
        return "reservations/form";
    }

    @GetMapping("/modifier/{id}")
    public String modifierFormulaire(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        try {
            Reservation reservation = reservationService.getReservationById(id)
                    .orElseThrow(() -> new RuntimeException("Réservation non trouvée"));
            model.addAttribute("reservation", reservation);
            
            // On charge les listes pour les selects
            model.addAttribute("utilisateurs", utilisateurService.getTousLesUtilisateurs());
            model.addAttribute("salles", salleService.getToutesLesSalles());

            model.addAttribute("pageActive", "reservations");
            model.addAttribute("title", "Modifier Réservation");
            return "reservations/form";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/reservations";
        }
    }

    @PostMapping("/sauvegarder")
    public String sauvegarder(@ModelAttribute Reservation reservation, RedirectAttributes redirectAttributes) {
        try {
            if (reservation.getId() == null) {
                reservationService.ajouterReservation(reservation);
                redirectAttributes.addFlashAttribute("message", "Réservation créée avec succès !");
            } else {
                reservationService.modifierReservation(reservation);
                redirectAttributes.addFlashAttribute("message", "Réservation modifiée avec succès !");
            }
            return "redirect:/reservations";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
            return "redirect:/reservations/nouveau";
        }
    }

    @GetMapping("/supprimer/{id}")
    public String supprimer(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            reservationService.supprimerReservation(id);
            redirectAttributes.addFlashAttribute("message", "Réservation supprimée avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/reservations";
    }
}
