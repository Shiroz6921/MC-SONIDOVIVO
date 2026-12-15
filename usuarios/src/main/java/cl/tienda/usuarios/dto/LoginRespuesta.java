package cl.tienda.usuarios.dto;

/**
 * Respuesta del login: el token JWT que React debe enviar en cada petición
 * privada y los datos públicos del usuario (sin contraseña).
 */
public record LoginRespuesta(String token, UsuarioRespuesta usuario) {
}
