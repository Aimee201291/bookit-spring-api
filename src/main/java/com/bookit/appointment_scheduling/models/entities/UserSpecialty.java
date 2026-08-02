package com.bookit.appointment_scheduling.models.entities;

import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.FetchType;
import jakarta.persistence.MapsId;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "users_specialties")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class UserSpecialty extends BaseAudit {

    @EmbeddedId
    private UserSpecialtyId id;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("userId")
    private User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("specialtyId")
    private Specialty specialty;
}
