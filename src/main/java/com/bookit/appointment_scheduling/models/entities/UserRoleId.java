package com.bookit.appointment_scheduling.models.entities;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

import lombok.Setter;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;

import java.util.UUID;


@Embeddable
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
public class UserRoleId {

    @Column(name = "user_id")
    private UUID userId;

    @Column(name = "role_id")
    private Long roleId;

}
