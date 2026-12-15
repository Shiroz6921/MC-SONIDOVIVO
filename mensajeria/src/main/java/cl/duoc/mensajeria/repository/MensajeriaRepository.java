package cl.duoc.mensajeria.repository;

import cl.duoc.mensajeria.model.Mensajeria;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface MensajeriaRepository extends JpaRepository<Mensajeria, Long> {

    List<Mensajeria> findByEmailIgnoreCaseOrderByFechaEnvioDesc(String email);
}
