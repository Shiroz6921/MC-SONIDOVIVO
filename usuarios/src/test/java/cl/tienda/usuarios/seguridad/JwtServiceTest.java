package cl.tienda.usuarios.seguridad;

import cl.tienda.usuarios.model.Usuario;
import io.jsonwebtoken.Claims;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class JwtServiceTest {

    @Test
    void generaYLeeUnTokenConLosDatosDelUsuario() {
        JwtService servicio = new JwtService(
                "SonidoVivoClaveSecretaJWT2026DSY1104SuperSegura", 60_000);

        Usuario usuario = new Usuario();
        usuario.setId(7L);
        usuario.setEmail("ana@correo.cl");
        usuario.setNombre("Ana");
        usuario.setRol("CLIENTE");

        String token = servicio.generarToken(usuario);
        Claims datos = servicio.leerToken(token);

        assertEquals("ana@correo.cl", datos.getSubject());
        assertEquals("CLIENTE", datos.get("rol", String.class));
        assertEquals("Ana", datos.get("nombre", String.class));
        assertEquals(7, ((Number) datos.get("id")).intValue());
    }
}
