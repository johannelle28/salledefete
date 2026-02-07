package com.example.salledefete.service;

import com.example.salledefete.entity.Salle;
import com.example.salledefete.repository.SalleRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class SalleService {
    private final SalleRepository salleRepository;

    public SalleService(SalleRepository salleRepository) {
        this.salleRepository = salleRepository;
    }

    public Salle ajouterSalle(Salle salle) {
        return salleRepository.save(salle);
    }

    public Salle modifierSalle(Salle salleModifiee) {
        return salleRepository.findById(salleModifiee.getId())
            .map(salleExistante -> {
                salleExistante.setNom(salleModifiee.getNom());
                salleExistante.setAdresse(salleModifiee.getAdresse());
                salleExistante.setCapacite(salleModifiee.getCapacite());
                salleExistante.setPrix(salleModifiee.getPrix());
                salleExistante.setDescription(salleModifiee.getDescription());
                return salleRepository.save(salleExistante);
            })
            .orElseThrow(() -> new RuntimeException("Salle non trouvée"));
    }

    public void supprimerSalle(Long id) {
        salleRepository.deleteById(id);
    }

    public Optional<Salle> getSalleById(Long id) {
        return salleRepository.findById(id);
    }

    public List<Salle> getToutesLesSalles() {
        return salleRepository.findAll();
    }
}
