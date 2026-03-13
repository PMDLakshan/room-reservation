package com.icbt.controller;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;

import com.icbt.service.ReservationService;
import com.icbt.model.Reservation;

public class ReservationServletTest {

    @Test
    void testCreateReservationObject() {

        Reservation reservation = new Reservation();

        reservation.setReservationNo("RES01");
        reservation.setGuestName("Roy");
        reservation.setContact("07715236987");
        reservation.setRoomType("Suite");
        reservation.setCheckIn("2026-03-08");
        reservation.setCheckOut("2026-03-13");

        assertEquals("Roy", reservation.getGuestName());
    }
}
