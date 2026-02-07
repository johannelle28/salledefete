package com.example.salledefete.service;

import com.example.salledefete.entity.Reservation;
import com.example.salledefete.repository.ReservationRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ReservationService {
    private final ReservationRepository reservationRepository;

    public ReservationService(ReservationRepository reservationRepository) {
        this.reservationRepository = reservationRepository;
    }

    public Reservation ajouterReservation(Reservation reservation) {
        if (reservation.getStatut() == null || reservation.getStatut().isEmpty()) {
            reservation.setStatut("EN_ATTENTE");
        }
        return reservationRepository.save(reservation);
    }

    public Reservation modifierReservation(Reservation reservationModifiee) {
        return reservationRepository.findById(reservationModifiee.getId())
            .map(reservationExistante -> {
                reservationExistante.setUtilisateur(reservationModifiee.getUtilisateur());
                reservationExistante.setSalle(reservationModifiee.getSalle());
                reservationExistante.setDateDebut(reservationModifiee.getDateDebut());
                reservationExistante.setDateFin(reservationModifiee.getDateFin());
                reservationExistante.setStatut(reservationModifiee.getStatut());
                return reservationRepository.save(reservationExistante);
            })
            .orElseThrow(() -> new RuntimeException("Réservation non trouvée"));
    }

    public void supprimerReservation(Long id) {
        reservationRepository.deleteById(id);
    }

    public Optional<Reservation> getReservationById(Long id) {
        return reservationRepository.findById(id);
    }

    public List<Reservation> getToutesLesReservations() {
        return reservationRepository.findAll();
    }
}
