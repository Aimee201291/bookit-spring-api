package com.bookit.appointment_scheduling.models.entities;

import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.MapsId;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Column;
import jakarta.persistence.FetchType;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalTime;
import java.util.List;

@Entity
@Table(name = "Users_Health_Centers")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class UserHealthCenter extends BaseAudit {

    @EmbeddedId
    private UserHealthCenterId id;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("healthCenterId")
    private HealthCenter healthCenter;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("userId")
    private User user;

    @Column(name = "shift_start")
    private LocalTime shiftStart;

    @Column(name = "shift_end")
    private LocalTime shiftEnd;

    @OneToMany(mappedBy = "userHealthCenter")
    private List<Downtime> downtimes;

    public UserHealthCenter (HealthCenter healthCenter, User user, LocalTime shiftStart, LocalTime shiftEnd) {
        this.healthCenter = healthCenter;
        this.user = user;
        this.shiftStart = shiftStart;
        this.shiftEnd = shiftEnd;
        this.id = new UserHealthCenterId(healthCenter.getId(), user.getId());
    }
}
