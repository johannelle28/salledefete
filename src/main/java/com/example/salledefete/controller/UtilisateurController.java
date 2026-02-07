package com.example.salledefete.controller;

import com.example.salledefete.entity.Utilisateur;
import com.example.salledefete.service.UtilisateurService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/utilisateurs")
public class UtilisateurController {

    @Autowired
    private UtilisateurService utilisateurService;

    @GetMapping
    public String liste(Model model) {
        List<Utilisateur> utilisateurs = utilisateurService.getTousLesUtilisateurs();
        model.addAttribute("utilisateurs", utilisateurs);
        model.addAttribute("pageActive", "utilisateurs");
        model.addAttribute("title", "Liste des Utilisateurs");
        return "utilisateurs/list";
    }

    @GetMapping("/nouveau")
    public String nouveauFormulaire(Model model) {
        model.addAttribute("utilisateur", new Utilisateur());
        model.addAttribute("pageActive", "utilisateurs");
        model.addAttribute("title", "Nouvel Utilisateur");
        return "utilisateurs/form";
    }

    @GetMapping("/modifier/{id}")
    public String modifierFormulaire(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        try {
            Utilisateur utilisateur = utilisateurService.getUtilisateurById(id)
                    .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));
            model.addAttribute("utilisateur", utilisateur);
            model.addAttribute("pageActive", "utilisateurs");
            model.addAttribute("title", "Modifier Utilisateur");
            return "utilisateurs/form";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/utilisateurs";
        }
    }

    @PostMapping("/sauvegarder")
    public String sauvegarder(@ModelAttribute Utilisateur utilisateur, RedirectAttributes redirectAttributes) {
        try {
            if (utilisateur.getId() == null) {
                utilisateurService.ajouterUtilisateur(utilisateur);
                redirectAttributes.addFlashAttribute("message", "Utilisateur créé avec succès !");
            } else {
                utilisateurService.modifierUtilisateur(utilisateur);
                redirectAttributes.addFlashAttribute("message", "Utilisateur modifié avec succès !");
            }
            return "redirect:/utilisateurs";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
            return "redirect:/utilisateurs/nouveau";
        }
    }

    @GetMapping("/supprimer/{id}")
    public String supprimer(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            utilisateurService.supprimerUtilisateur(id);
            redirectAttributes.addFlashAttribute("message", "Utilisateur supprimé avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/utilisateurs";
    }
}