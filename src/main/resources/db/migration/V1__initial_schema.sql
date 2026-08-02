create table health_centers (
                                id binary(16) not null,
                                created_at datetime(6) not null,
                                updated_at datetime(6) not null,
                                name varchar(255),
                                primary key (id)
) engine=InnoDB;

create table permissions (
                             id bigint not null auto_increment,
                             created_at datetime(6) not null,
                             updated_at datetime(6) not null,
                             name varchar(255),
                             description varchar(255),
                             primary key (id)
) engine=InnoDB;

create table roles (
                       id bigint not null auto_increment,
                       created_at datetime(6) not null,
                       updated_at datetime(6) not null,
                       name varchar(255),
                       description varchar(255),
                       primary key (id)
) engine=InnoDB;

create table services (
                          id bigint not null auto_increment,
                          duration_minutes integer,
                          price decimal(38,2),
                          created_at datetime(6) not null,
                          updated_at datetime(6) not null,
                          description varchar(255),
                          name varchar(255),
                          primary key (id)
) engine=InnoDB;

create table specialties (
                             id bigint not null auto_increment,
                             created_at datetime(6) not null,
                             updated_at datetime(6) not null,
                             name varchar(255),
                             primary key (id)
) engine=InnoDB;

create table users (
                       id binary(16) not null,
                       birthdate date,
                       created_at datetime(6) not null,
                       updated_at datetime(6) not null,
                       password varchar(100),
                       email varchar(255),
                       first_name varchar(255),
                       gender varchar(255),
                       last_name varchar(255),
                       middle_name varchar(255),
                       referred_by varchar(255),
                       primary key (id)
) engine=InnoDB;

create table appointments (
                              created_at datetime(6) not null,
                              date datetime(6),
                              service_id bigint not null,
                              updated_at datetime(6) not null,
                              user_id binary(16) not null,
                              status varchar(255),
                              primary key (service_id, user_id)
) engine=InnoDB;

create table downtimes (
                           id bigint not null auto_increment,
                           created_at datetime(6) not null,
                           end_date datetime(6),
                           start_date datetime(6),
                           updated_at datetime(6) not null,
                           health_center_id binary(16),
                           user_id binary(16),
                           description varchar(255),
                           primary key (id)
) engine=InnoDB;

create table roles_permissions (
                                   permission_id bigint not null,
                                   role_id bigint not null,
                                   created_at datetime(6) not null,
                                   updated_at datetime(6) not null,
                                   primary key (permission_id, role_id)
) engine=InnoDB;

create table users_specialties (
                                specialty_id bigint not null,
                                user_id binary(16) not null,
                                created_at datetime(6) not null,
                                updated_at datetime(6) not null,
                                primary key (specialty_id, user_id)
) engine=InnoDB;

create table users_health_centers (
                                      health_center_id binary(16) not null,
                                      user_id binary(16) not null,
                                      shift_end time(0),
                                      shift_start time(0),
                                      created_at datetime(6) not null,
                                      updated_at datetime(6) not null,
                                      primary key (health_center_id, user_id)
) engine=InnoDB;

create table users_roles (
                             role_id bigint not null,
                             user_id binary(16) not null,
                             created_at datetime(6) not null,
                             updated_at datetime(6) not null,
                             primary key (role_id, user_id)
) engine=InnoDB;

-- Claves foráneas (Foreign Keys)

alter table appointments
    add constraint FK6aye1npltfwqn81lx3oeae3ho
        foreign key (service_id)
            references services (id);

alter table appointments
    add constraint FKh8idgjw4vk5un07jobq46ribd
        foreign key (user_id)
            references users (id);

alter table downtimes
    add constraint FKevqyrinotrma8hoonhxx8hl64
        foreign key (health_center_id, user_id)
            references users_health_centers (health_center_id, user_id);

alter table roles_permissions
    add constraint FKbx9r9uw77p58gsq4mus0mec0o
        foreign key (permission_id)
            references permissions (id);

alter table roles_permissions
    add constraint FKqi9odri6c1o81vjox54eedwyh
        foreign key (role_id)
            references roles (id);

alter table users_specialties
    add constraint FK3bli8q6yxl65w1onawk4x93ua
        foreign key (specialty_id)
            references specialties (id);

alter table users_specialties
    add constraint FKs3x4jl632dc6wqjfxmtvqry4x
        foreign key (user_id)
            references users (id);

alter table users_health_centers
    add constraint FKpdl05ta7o4qv1pvn2o23fjorb
        foreign key (health_center_id)
            references health_centers (id);

alter table users_health_centers
    add constraint FKluoivy184wr761h2xclp27rox
        foreign key (user_id)
            references users (id);

alter table users_roles
    add constraint FKj6m8fwv7oqv74fcehir1a9ffy
        foreign key (role_id)
            references roles (id);

alter table users_roles
    add constraint FK2o0jvgh89lemvvo17cbqvdxaa
        foreign key (user_id)
            references users (id);