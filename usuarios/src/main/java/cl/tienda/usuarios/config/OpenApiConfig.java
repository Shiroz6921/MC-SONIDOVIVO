package cl.tienda.usuarios.config;

import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;
import io.swagger.v3.oas.models.servers.Server;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.List;

@Configuration
public class OpenApiConfig {
    @Bean
    OpenAPI documentacion() {
        return new OpenAPI()
                .info(new Info()
                        .title("API Usuarios - SonidoVivo")
                        .version("1.0")
                        .description("Registro, inicio de sesión con JWT (contraseñas con hash BCrypt) y administración de usuarios y roles."))
                .servers(List.of(new Server().url("http://localhost:8081").description("Microservicio")))
                .components(new Components().addSecuritySchemes("bearer-jwt",
                        new SecurityScheme()
                                .type(SecurityScheme.Type.HTTP)
                                .scheme("bearer")
                                .bearerFormat("JWT")
                                .description("Pega el token que devuelve POST /api/usuarios/login")))
                .addSecurityItem(new SecurityRequirement().addList("bearer-jwt"));
    }
}
