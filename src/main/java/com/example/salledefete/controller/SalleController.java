package com.example.salledefete.controller;

import com.example.salledefete.entity.Salle;
import com.example.salledefete.service.SalleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/salles")
public class SalleController {

    @Autowired
    private SalleService salleService;

    @GetMapping
    public String liste(Model model) {
        List<Salle> salles = salleService.getToutesLesSalles();
        model.addAttribute("salles", salles);
        model.addAttribute("pageActive", "salles");
        model.addAttribute("title", "Liste des Salles");
        return "salles/list";
    }

    @GetMapping("/nouveau")
    public String nouveauFormulaire(Model model) {
        model.addAttribute("salle", new Salle());
        model.addAttribute("pageActive", "salles");
        model.addAttribute("title", "Nouvelle Salle");
        return "salles/form";
    }

    @GetMapping("/modifier/{id}")
    public String modifierFormulaire(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        try {
            Salle salle = salleService.getSalleById(id)
                    .orElseThrow(() -> new RuntimeException("Salle non trouvée"));
            model.addAttribute("salle", salle);
            model.addAttribute("pageActive", "salles");
            model.addAttribute("title", "Modifier Salle");
            return "salles/form";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/salles";
        }
    }

    @PostMapping("/sauvegarder")
    public String sauvegarder(@ModelAttribute Salle salle, RedirectAttributes redirectAttributes) {
        try {
            if (salle.getId() == null) {
                salleService.ajouterSalle(salle);
                redirectAttributes.addFlashAttribute("message", "Salle créée avec succès !");
            } else {
                salleService.modifierSalle(salle);
                redirectAttributes.addFlashAttribute("message", "Salle modifiée avec succès !");
            }
            return "redirect:/salles";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
            return "redirect:/salles/nouveau";
        }
    }

    @GetMapping("/supprimer/{id}")
    public String supprimer(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            salleService.supprimerSalle(id);
            redirectAttributes.addFlashAttribute("message", "Salle supprimée avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/salles";
    }
}
