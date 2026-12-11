package com.tecnopedidos.controller;

import com.tecnopedidos.domain.Empresa;
import com.tecnopedidos.domain.Usuario;
import com.tecnopedidos.service.EmpresaService;
import com.tecnopedidos.service.UsuarioService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

// Administracion (P09): usuarios y roles (HU-11) y datos de la empresa (HU-12).
// Solo el administrador entra a estas rutas (ver SeguridadConfig).
@Controller
@RequestMapping("/admin")
public class AdministracionController {

    private final UsuarioService usuarioService;
    private final EmpresaService empresaService;

    public AdministracionController(UsuarioService usuarioService,
                                    EmpresaService empresaService) {
        this.usuarioService = usuarioService;
        this.empresaService = empresaService;
    }

    // Pantalla principal: lista de usuarios y formulario de la empresa
    @GetMapping
    public String inicio(Model model) {
        model.addAttribute("usuarios", usuarioService.listar());
        if (!model.containsAttribute("empresa")) {
            model.addAttribute("empresa", empresaService.obtenerActual());
        }
        return "admin/panel";
    }

    // ------------------------------------------------------------------
    // Usuarios y roles (HU-11)
    // ------------------------------------------------------------------

    @GetMapping("/usuarios/nuevo")
    public String nuevoUsuario(Model model) {
        model.addAttribute("usuario", new Usuario());
        model.addAttribute("roles", usuarioService.listarRoles());
        return "admin/usuario-formulario";
    }

    @GetMapping("/usuarios/editar/{id}")
    public String editarUsuario(@PathVariable Long id, Model model, RedirectAttributes redirect) {
        try {
            Usuario usuario = usuarioService.buscarPorId(id);
            model.addAttribute("usuario", usuario);
            model.addAttribute("idRol", usuario.getRol().getIdRol());
            model.addAttribute("roles", usuarioService.listarRoles());
            return "admin/usuario-formulario";

        } catch (IllegalArgumentException e) {
            redirect.addFlashAttribute("error", e.getMessage());
            return "redirect:/admin";
        }
    }

    @PostMapping("/usuarios/guardar")
    public String guardarUsuario(@ModelAttribute("usuario") Usuario usuario,
                                 @RequestParam(required = false) Long idRol,
                                 @RequestParam(required = false) String contrasenaNueva,
                                 Model model,
                                 RedirectAttributes redirect) {
        try {
            usuarioService.guardar(usuario, idRol, contrasenaNueva);
            redirect.addFlashAttribute("mensaje", "Usuario guardado correctamente");
            return "redirect:/admin";

        } catch (IllegalArgumentException e) {
            // Se vuelve al formulario con los datos escritos y el mensaje de error
            model.addAttribute("error", e.getMessage());
            model.addAttribute("idRol", idRol);
            model.addAttribute("roles", usuarioService.listarRoles());
            return "admin/usuario-formulario";
        }
    }

    @PostMapping("/usuarios/{id}/desactivar")
    public String desactivarUsuario(@PathVariable Long id, RedirectAttributes redirect) {
        try {
            usuarioService.cambiarEstado(id, false);
            redirect.addFlashAttribute("mensaje", "Usuario desactivado: ya no podrá iniciar sesión");
        } catch (IllegalArgumentException | IllegalStateException e) {
            redirect.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin";
    }

    @PostMapping("/usuarios/{id}/activar")
    public String activarUsuario(@PathVariable Long id, RedirectAttributes redirect) {
        try {
            usuarioService.cambiarEstado(id, true);
            redirect.addFlashAttribute("mensaje", "Usuario activado correctamente");
        } catch (IllegalArgumentException | IllegalStateException e) {
            redirect.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin";
    }

    // ------------------------------------------------------------------
    // Datos de la empresa (HU-12)
    // ------------------------------------------------------------------

    @PostMapping("/empresa/guardar")
    public String guardarEmpresa(@ModelAttribute("empresa") Empresa empresa,
                                 RedirectAttributes redirect) {
        try {
            empresaService.actualizar(empresa);
            redirect.addFlashAttribute("mensaje", "Datos de la empresa actualizados");
        } catch (IllegalArgumentException e) {
            // Se conservan los datos escritos para no perderlos
            redirect.addFlashAttribute("error", e.getMessage());
            redirect.addFlashAttribute("empresa", empresa);
        }
        return "redirect:/admin#empresa";
    }
}
