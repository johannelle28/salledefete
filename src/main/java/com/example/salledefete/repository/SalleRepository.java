package com.example.salledefete.repository;

import com.example.salledefete.entity.Salle;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SalleRepository extends JpaRepository<Salle, Long> {

    // Trouver les salles par capacité minimale
    List<Salle> findByCapaciteGreaterThanEqual(Integer capacite);

    // Trouver les salles par nom (recherche partielle)
    List<Salle> findByNomContainingIgnoreCase(String nom);
}
