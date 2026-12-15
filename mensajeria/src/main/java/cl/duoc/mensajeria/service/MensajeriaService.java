package cl.duoc.mensajeria.service;

import cl.duoc.mensajeria.model.Mensajeria;
import cl.duoc.mensajeria.repository.MensajeriaRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;
import java.util.Set;

@Service
public class MensajeriaService {

    private static final Set<String> ESTADOS_VALIDOS = Set.of("PENDIENTE", "ATENDIDO");

    private final MensajeriaRepository repository;

    public MensajeriaService(MensajeriaRepository repository) {
        this.repository = repository;
    }

    public Mensajeria guardar(Mensajeria contacto) {
        contacto.setId(null);
        contacto.setEstado("PENDIENTE");
        contacto.setRespuesta(null);
        contacto.setFechaRespuesta(null);
        return repository.save(contacto);
    }

    public List<Mensajeria> listar() {
        return repository.findAll();
    }

    public List<Mensajeria> listarPorEmail(String email) {
        if (email == null || email.isBlank()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "No hay un correo asociado a la sesión");
        }
        return repository.findByEmailIgnoreCaseOrderByFechaEnvioDesc(email.trim());
    }

    public Mensajeria responder(Long id, String respuesta) {
        if (respuesta == null || respuesta.isBlank()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "La respuesta es obligatoria");
        }
        Mensajeria contacto = repository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Mensaje no encontrado"));
        contacto.setRespuesta(respuesta.trim());
        contacto.setFechaRespuesta(java.time.LocalDateTime.now());
        contacto.setEstado("ATENDIDO");
        return repository.save(contacto);
    }

    public Mensajeria cambiarEstado(Long id, String estado) {
        if (!ESTADOS_VALIDOS.contains(estado)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Estado no válido");
        }
        Mensajeria contacto = repository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Mensaje no encontrado"));
        contacto.setEstado(estado);
        return repository.save(contacto);
    }
}
