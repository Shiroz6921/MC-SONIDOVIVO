package cl.tienda.gateway.seguridad;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.cloud.gateway.filter.GatewayFilterChain;
import org.springframework.cloud.gateway.filter.GlobalFilter;
import org.springframework.core.Ordered;
import org.springframework.core.io.buffer.DataBuffer;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.server.reactive.ServerHttpRequest;
import org.springframework.http.server.reactive.ServerHttpResponse;
import org.springframework.stereotype.Component;
import org.springframework.web.server.ServerWebExchange;
import reactor.core.publisher.Mono;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;

/**
 * Valida el JWT en la puerta de entrada: si la ruta es privada exige un token
 * válido y revisa que el rol del usuario permita la operación. Las rutas
 * públicas (catálogo, login, registro y contacto) pasan sin token.
 */
@Component
public class FiltroJwt implements GlobalFilter, Ordered {

    private final SecretKey clave;

    public FiltroJwt(@Value("${jwt.secreto}") String secreto) {
        this.clave = Keys.hmacShaKeyFor(secreto.getBytes(StandardCharsets.UTF_8));
    }

    @Override
    public Mono<Void> filter(ServerWebExchange exchange, GatewayFilterChain chain) {
        ServerHttpRequest peticion = exchange.getRequest();
        String ruta = peticion.getURI().getPath();
        HttpMethod metodo = peticion.getMethod();

        if (HttpMethod.OPTIONS.equals(metodo) || esPublica(ruta, metodo)) {
            return chain.filter(exchange);
        }

        String cabecera = peticion.getHeaders().getFirst("Authorization");
        if (cabecera == null || !cabecera.startsWith("Bearer ")) {
            return rechazar(exchange, HttpStatus.UNAUTHORIZED,
                    "Debes iniciar sesión para acceder a este recurso");
        }

        Claims datos;
        try {
            datos = Jwts.parser()
                    .verifyWith(clave)
                    .build()
                    .parseSignedClaims(cabecera.substring(7))
                    .getPayload();
        } catch (JwtException | IllegalArgumentException e) {
            return rechazar(exchange, HttpStatus.UNAUTHORIZED, "El token no es válido o expiró");
        }

        String rol = datos.get("rol", String.class);
        if (!tienePermiso(ruta, metodo, rol)) {
            return rechazar(exchange, HttpStatus.FORBIDDEN, "No tienes permisos para realizar esta acción");
        }

        Object idClaim = datos.get("id");
        long idUsuario = idClaim instanceof Number numero ? numero.longValue() : -1L;
        if (!puedeVerRecursoPropio(ruta, peticion, rol, idUsuario)) {
            return rechazar(exchange, HttpStatus.FORBIDDEN, "Solo puedes acceder a tus propios datos");
        }

        ServerHttpRequest modificada = peticion.mutate()
                .header("X-Usuario-Id", String.valueOf(datos.get("id")))
                .header("X-Usuario-Rol", rol)
                .header("X-Usuario-Email", datos.getSubject())
                .build();
        return chain.filter(exchange.mutate().request(modificada).build());
    }

    private boolean esPublica(String ruta, HttpMethod metodo) {
        if (ruta.startsWith("/swagger-ui") || ruta.startsWith("/v3/api-docs") || ruta.startsWith("/webjars/")) {
            return true;
        }
        if (HttpMethod.POST.equals(metodo)
                && (ruta.equals("/api/usuarios/login") || ruta.equals("/api/usuarios/registro"))) {
            return true;
        }
        if (HttpMethod.GET.equals(metodo)
                && (ruta.startsWith("/api/productos") || ruta.startsWith("/api/categorias") || ruta.startsWith("/api/ofertas"))) {
            return true;
        }
        return HttpMethod.POST.equals(metodo) && ruta.equals("/api/contactos");
    }

    private boolean tienePermiso(String ruta, HttpMethod metodo, String rol) {
        if (rol == null) {
            return false;
        }
        if (ruta.startsWith("/api/usuarios")) {
            return "ADMINISTRADOR".equals(rol);
        }
        if (ruta.startsWith("/api/contactos")) {
            // Cualquier usuario con sesión puede ver sus propios mensajes y respuestas.
            if (HttpMethod.GET.equals(metodo) && ruta.startsWith("/api/contactos/mios")) {
                return true;
            }
            return "ADMINISTRADOR".equals(rol) || "VENDEDOR".equals(rol);
        }
        if (ruta.startsWith("/api/productos") && !HttpMethod.GET.equals(metodo)) {
            return "ADMINISTRADOR".equals(rol);
        }
        if (ruta.startsWith("/api/pedidos") && HttpMethod.PUT.equals(metodo)) {
            return "ADMINISTRADOR".equals(rol) || "VENDEDOR".equals(rol);
        }
        // Carrito, creación/consulta de pedidos: cualquier usuario autenticado.
        return true;
    }

    /**
     * Un cliente solo puede ver su propio carrito y sus propios pedidos.
     * Administradores y vendedores pueden consultar los de cualquier usuario.
     */
    private boolean puedeVerRecursoPropio(String ruta, ServerHttpRequest peticion, String rol, long idUsuario) {
        if ("ADMINISTRADOR".equals(rol) || "VENDEDOR".equals(rol)) {
            return true;
        }
        if (ruta.startsWith("/api/carrito/")) {
            String[] partes = ruta.split("/");
            if (partes.length > 3) {
                try {
                    return Long.parseLong(partes[3]) == idUsuario;
                } catch (NumberFormatException e) {
                    return true;
                }
            }
        }
        if (ruta.startsWith("/api/pedidos")) {
            String usuarioId = peticion.getQueryParams().getFirst("usuarioId");
            if (usuarioId != null) {
                try {
                    return Long.parseLong(usuarioId) == idUsuario;
                } catch (NumberFormatException e) {
                    return true;
                }
            }
        }
        return true;
    }

    private Mono<Void> rechazar(ServerWebExchange exchange, HttpStatus estado, String mensaje) {
        ServerHttpResponse respuesta = exchange.getResponse();
        respuesta.setStatusCode(estado);
        respuesta.getHeaders().setContentType(MediaType.APPLICATION_JSON);
        DataBuffer cuerpo = respuesta.bufferFactory()
                .wrap(("{\"message\":\"" + mensaje + "\"}").getBytes(StandardCharsets.UTF_8));
        return respuesta.writeWith(Mono.just(cuerpo));
    }

    @Override
    public int getOrder() {
        return -1;
    }
}
