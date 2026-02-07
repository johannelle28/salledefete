package com.example.salledefete.repository;

import com.example.salledefete.entity.Reservation;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;

@Repository
public interface ReservationRepository extends JpaRepository<Reservation, Long> {

    // Trouver toutes les réservations d'un utilisateur
    List<Reservation> findByUtilisateurId(Long utilisateurId);

    // Trouver toutes les réservations d'une salle
    List<Reservation> findBySalleId(Long salleId);

    // Vérifier si une salle est déjà réservée pour une période donnée
    @Query("SELECT r FROM Reservation r WHERE r.salle.id = :salleId " +
            "AND ((r.dateDebut <= :dateFin AND r.dateFin >= :dateDebut))")
    List<Reservation> findConflictingReservations(
            @Param("salleId") Long salleId,
            @Param("dateDebut") LocalDate dateDebut,
            @Param("dateFin") LocalDate dateFin
    );

    // Trouver les réservations entre deux dates
    List<Reservation> findByDateDebutBetween(LocalDate startDate, LocalDate endDate);
}