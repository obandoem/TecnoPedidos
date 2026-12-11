package com.tecnopedidos.service;

import com.tecnopedidos.domain.Empresa;
import com.tecnopedidos.repository.EmpresaRepository;
import java.util.regex.Pattern;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

// Datos generales de la empresa de la sesion (HU-12) - pantalla P09 Administracion
@Service
public class EmpresaService {

    private static final Pattern CORREO = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");

    private final EmpresaRepository empresaRepository;
    private final EmpresaActualService empresaActual;

    public EmpresaService(EmpresaRepository empresaRepository,
                          EmpresaActualService empresaActual) {
        this.empresaRepository = empresaRepository;
        this.empresaActual = empresaActual;
    }

    @Transactional(readOnly = true)
    public Empresa obtenerActual() {
        return empresaActual.getEmpresa();
    }

    // Solo se actualiza la empresa del usuario autenticado; el id del formulario se ignora (HU-02)
    @Transactional
    public Empresa actualizar(Empresa datos) {

        if (datos.getNombre() == null || datos.getNombre().isBlank()) {
            throw new IllegalArgumentException("El nombre de la empresa es obligatorio");
        }

        String correo = (datos.getCorreo() == null || datos.getCorreo().isBlank())
                ? null : datos.getCorreo().trim();

        if (correo != null && !CORREO.matcher(correo).matches()) {
            throw new IllegalArgumentException("El correo no tiene un formato valido");
        }

        Empresa empresa = empresaActual.getEmpresa();
        empresa.setNombre(datos.getNombre().trim());
        empresa.setTelefono(datos.getTelefono() == null ? null : datos.getTelefono().trim());
        empresa.setCorreo(correo);

        return empresaRepository.save(empresa);
    }
}
