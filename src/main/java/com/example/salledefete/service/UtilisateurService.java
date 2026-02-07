package com.example.salledefete.service;

import com.example.salledefete.entity.Utilisateur;
import com.example.salledefete.repository.UtilisateurRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class UtilisateurService {
    private final UtilisateurRepository utilisateurRepository;

    public UtilisateurService(UtilisateurRepository utilisateurRepository) {
        this.utilisateurRepository = utilisateurRepository;
    }

    public Utilisateur ajouterUtilisateur(Utilisateur utilisateur) {
        if (utilisateurRepository.existsByEmail(utilisateur.getEmail())) {
            throw new RuntimeException("Un utilisateur avec cet email existe déjà");
        }
        // Ici, on pourrait encoder le mot de passe si on avait Spring Security
        return utilisateurRepository.save(utilisateur);
    }

    public Utilisateur modifierUtilisateur(Utilisateur utilisateurModifie) {
        return utilisateurRepository.findById(utilisateurModifie.getId())
            .map(utilisateurExistant -> {
                utilisateurExistant.setNom(utilisateurModifie.getNom());
                utilisateurExistant.setEmail(utilisateurModifie.getEmail());
                utilisateurExistant.setRole(utilisateurModifie.getRole());
                
                // Ne mettre à jour le mot de passe que s'il n'est pas vide
                if (utilisateurModifie.getPassword() != null && !utilisateurModifie.getPassword().isEmpty()) {
                    utilisateurExistant.setPassword(utilisateurModifie.getPassword());
                }
                
                return utilisateurRepository.save(utilisateurExistant);
            })
            .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));
    }

    public void supprimerUtilisateur(Long id) {
        utilisateurRepository.deleteById(id);
    }

    public Optional<Utilisateur> getUtilisateurById(Long id) {
        return utilisateurRepository.findById(id);
    }

    public List<Utilisateur> getTousLesUtilisateurs() {
        return utilisateurRepository.findAll();
    }
}
