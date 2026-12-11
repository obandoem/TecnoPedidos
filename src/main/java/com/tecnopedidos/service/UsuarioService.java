package com.tecnopedidos.service;

import com.tecnopedidos.domain.Rol;
import com.tecnopedidos.domain.Usuario;
import com.tecnopedidos.repository.RolRepository;
import com.tecnopedidos.repository.UsuarioRepository;
import java.util.List;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

// Usuarios y roles de la empresa (HU-11) - pantalla P09 Administracion
@Service
public class UsuarioService {

    private static final int LARGO_MINIMO_CONTRASENA = 8;

    private final UsuarioRepository usuarioRepository;
    private final RolRepository rolRepository;
    private final EmpresaActualService empresaActual;
    private final PasswordEncoder passwordEncoder;

    public UsuarioService(UsuarioRepository usuarioRepository,
                          RolRepository rolRepository,
                          EmpresaActualService empresaActual,
                          PasswordEncoder passwordEncoder) {
        this.usuarioRepository = usuarioRepository;
        this.rolRepository = rolRepository;
        this.empresaActual = empresaActual;
        this.passwordEncoder = passwordEncoder;
    }

    // Solo se listan los usuarios de la empresa de la sesion (HU-02)
    @Transactional(readOnly = true)
    public List<Usuario> listar() {
        return usuarioRepository.findByEmpresa_IdEmpresaOrderByNombreAsc(empresaActual.getIdEmpresa());
    }

    @Transactional(readOnly = true)
    public List<Rol> listarRoles() {
        return rolRepository.findAllByOrderByNombreAsc();
    }

    @Transactional(readOnly = true)
    public Usuario buscarPorId(Long id) {
        return usuarioRepository.findByIdUsuarioAndEmpresa_IdEmpresa(id, empresaActual.getIdEmpresa())
                .orElseThrow(() -> new IllegalArgumentException("El usuario no existe"));
    }

    // Crear o editar un usuario (HU-11 esc. 1 y 3)
    // En la edicion, si la contrasena viene vacia se conserva la anterior.
    @Transactional
    public Usuario guardar(Usuario datos, Long idRol, String contrasenaNueva) {

        if (datos.getNombre() == null || datos.getNombre().isBlank()) {
            throw new IllegalArgumentException("El nombre es obligatorio");
        }

        if (datos.getCorreo() == null || datos.getCorreo().isBlank()) {
            throw new IllegalArgumentException("El correo es obligatorio");
        }

        if (idRol == null) {
            throw new IllegalArgumentException("Debe seleccionar un rol");
        }

        Rol rol = rolRepository.findById(idRol)
                .orElseThrow(() -> new IllegalArgumentException("El rol seleccionado no existe"));

        String correo = datos.getCorreo().trim().toLowerCase();

        // El correo es unico en toda la plataforma porque con el se inicia sesion
        var existente = usuarioRepository.findByCorreoIgnoreCase(correo);
        if (existente.isPresent()
                && !existente.get().getIdUsuario().equals(datos.getIdUsuario())) {
            throw new IllegalArgumentException("Ya existe un usuario con ese correo");
        }

        boolean esNuevo = datos.getIdUsuario() == null;
        boolean cambiaContrasena = contrasenaNueva != null && !contrasenaNueva.isBlank();

        if (esNuevo && !cambiaContrasena) {
            throw new IllegalArgumentException("La contraseña es obligatoria para un usuario nuevo");
        }

        if (cambiaContrasena && contrasenaNueva.length() < LARGO_MINIMO_CONTRASENA) {
            throw new IllegalArgumentException(
                    "La contraseña debe tener al menos " + LARGO_MINIMO_CONTRASENA + " caracteres");
        }

        Usuario usuario;

        if (esNuevo) {
            // El usuario queda ligado a la empresa del administrador (HU-11 esc. 1)
            usuario = new Usuario();
            usuario.setEmpresa(empresaActual.getEmpresa());
            usuario.setActivo(true);
        } else {
            usuario = buscarPorId(datos.getIdUsuario());

            // El administrador no puede quitarse a si mismo el rol de administrador
            if (usuario.getIdUsuario().equals(empresaActual.getIdUsuario())
                    && !"ADMIN".equals(rol.getNombre())) {
                throw new IllegalArgumentException("No puede quitarse su propio rol de administrador");
            }
        }

        usuario.setNombre(datos.getNombre().trim());
        usuario.setCorreo(correo);
        usuario.setRol(rol);

        // La contrasena se guarda cifrada con BCrypt, nunca en texto plano (HU-11 esc. 2)
        if (cambiaContrasena) {
            usuario.setPassword(passwordEncoder.encode(contrasenaNueva));
        }

        return usuarioRepository.save(usuario);
    }

    // Desactivar o reactivar (HU-11 esc. 2): un usuario inactivo ya no puede iniciar sesion
    @Transactional
    public void cambiarEstado(Long id, boolean activo) {
        Usuario usuario = buscarPorId(id);

        if (!activo && usuario.getIdUsuario().equals(empresaActual.getIdUsuario())) {
            throw new IllegalStateException("No puede desactivar su propia cuenta");
        }

        usuario.setActivo(activo);
    }
}
