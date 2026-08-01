package com.bookit.appointment_scheduling.models.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

import lombok.Getter;
import lombok.Setter;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;

import java.io.Serializable;
import java.util.UUID;

@Embeddable
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
public class UserHealthCenterId implements Serializable {

    @Column(name = "health_center_id" )
    private UUID healthCenterId;

    @Column(name = "user_id")
    private UUID userId;
}
