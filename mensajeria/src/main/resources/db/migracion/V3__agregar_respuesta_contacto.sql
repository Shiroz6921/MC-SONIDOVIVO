-- Respuesta del administrador a los mensajes de contacto.
ALTER TABLE contacto
    ADD COLUMN respuesta TEXT NULL,
    ADD COLUMN fecha_respuesta DATETIME NULL;
