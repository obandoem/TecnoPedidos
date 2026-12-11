package com.tecnopedidos.repository;

import com.tecnopedidos.domain.Rol;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface RolRepository extends JpaRepository<Rol, Long> {

    // Roles disponibles para asignar a un usuario (HU-11)
    List<Rol> findAllByOrderByNombreAsc();
}
