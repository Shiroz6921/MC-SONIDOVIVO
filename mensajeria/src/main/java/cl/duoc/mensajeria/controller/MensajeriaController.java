package cl.duoc.mensajeria.controller;

import cl.duoc.mensajeria.dto.ResponderContactoRequest;
import cl.duoc.mensajeria.model.Mensajeria;
import cl.duoc.mensajeria.service.MensajeriaService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Mensajería", description = "Mensajes del formulario de contacto y sus respuestas")
@RestController
@RequestMapping("/api/contactos")
public class MensajeriaController {

    private final MensajeriaService service;

    public MensajeriaController(MensajeriaService service) {
        this.service = service;
    }

    @Operation(summary = "Enviar mensaje")
    @PostMapping
    public ResponseEntity<Mensajeria> guardar(@Valid @RequestBody Mensajeria contacto) {
        return ResponseEntity.status(HttpStatus.CREATED).body(service.guardar(contacto));
    }

    @Operation(summary = "Listar mensajes")
    @GetMapping
    public List<Mensajeria> listar() {
        return service.listar();
    }

    @Operation(summary = "Mis mensajes", description = "Mensajes enviados con el correo de la sesión, con sus respuestas")
    @GetMapping("/mios")
    public List<Mensajeria> mios(@RequestHeader("X-Usuario-Email") String email) {
        return service.listarPorEmail(email);
    }

    @Operation(summary = "Responder mensaje", description = "Guarda la respuesta del administrador y marca el mensaje como ATENDIDO")
    @PutMapping("/{id}/respuesta")
    public Mensajeria responder(@PathVariable("id") Long id,
                                @Valid @RequestBody ResponderContactoRequest datos) {
        return service.responder(id, datos.respuesta());
    }

    @Operation(summary = "Cambiar estado")
    @PutMapping("/{id}/estado")
    public Mensajeria cambiarEstado(@PathVariable("id") Long id, @RequestParam("estado") String estado) {
        return service.cambiarEstado(id, estado);
    }
}
