-- Catálogo Forma B (DSY1104 - Forma B - Catalogo Sonido Vivo).
-- Se agrega como una nueva migración para no modificar la V1 ya aplicada.
-- Las categorías "Baterías" (id 3) y "Accesorios" (id 5) ya existen en la V1,
-- por eso se reutilizan; el resto se crea aquí.

INSERT INTO categoria (id, nombre, slug) VALUES
    (6, 'Guitarras Acústicas', 'guitarras-acusticas'),
    (7, 'Guitarras Eléctricas', 'guitarras-electricas'),
    (8, 'Bajos Eléctricos', 'bajos-electricos'),
    (9, 'Teclados y Pianos', 'teclados-y-pianos'),
    (10, 'Amplificadores', 'amplificadores'),
    (11, 'Micrófonos', 'microfonos'),
    (12, 'Pedales de Efectos', 'pedales-de-efectos'),
    (13, 'Estudio y Grabación', 'estudio-y-grabacion');

-- 51 productos del catálogo Forma B (ids 601-651 para no chocar con la V1).
INSERT INTO producto (id, titulo, descripcion, precio, stock, imagen, id_categoria) VALUES
    -- Guitarras Acústicas
    (601, 'Guitarra Acústica Folk Yamaha F310', 'Yamaha F310 · Tapa de abeto, aros y fondo de meranti. Ideal para principiantes.', 129990, 8, '/img/Instrumentos/Guitarra Acústica Folk.jpg', 6),
    (602, 'Guitarra Acústica Dreadnought Fender CD-60S', 'Fender CD-60S · Tapa de abeto macizo, brazo de caoba. Sonido cálido y proyectado.', 189990, 5, '/img/Instrumentos/Guitarra_Dreadnought.png', 6),
    (603, 'Guitarra Acústica Clásica Yamaha C40', 'Yamaha C40 · Nylon, tapa de abeto. Ideal para estudio y flamenco.', 89990, 10, '/img/Instrumentos/yamaha-c40-guitarra-clasica.jpg', 6),
    (604, 'Guitarra Electroacústica Takamine GN20CE', 'Takamine GN20CE · Pickup integrado y afinador incorporado.', 349990, 3, '/img/Instrumentos/Takamine .png', 6),
    (605, 'Guitarra 3/4 para Niños Yamaha JR1', 'Yamaha JR1 · Tamaño reducido para niños de 6 a 10 años.', 79990, 6, '/img/Instrumentos/Yamaha_JR1_3_4.png', 6),

    -- Guitarras Eléctricas
    (606, 'Guitarra Eléctrica Stratocaster Squier Affinity Strat', 'Squier Affinity Strat · Cuerpo de álamo, mástil de arce, pastillas SSS.', 249990, 5, '/img/Instrumentos/Affinity Stratocaster.png', 7),
    (607, 'Guitarra Eléctrica Les Paul Epiphone Standard', 'Epiphone Les Paul Std · Cuerpo de caoba, tapa de arce, pastillas humbucker.', 329990, 4, '/img/Instrumentos/Les Paul_1.webp', 7),
    (608, 'Guitarra Eléctrica SG Epiphone Standard', 'Epiphone SG Standard · Cuerpo y mástil de caoba, 2 humbuckers.', 319990, 3, '/img/Instrumentos/Guitarra_Eléctrica_SG.webp', 7),
    (609, 'Guitarra Eléctrica Telecaster Squier Affinity Tele', 'Squier Affinity Tele · Cuerpo de álamo, clavijero vintage, 2 pastillas single.', 239990, 4, '/img/Instrumentos/Guitarra_Eléctrica_Telecaster.webp', 7),
    (610, 'Guitarra Eléctrica Semi-hollow Epiphone ES-335', 'Epiphone ES-335 · Semi-hueca, 2 humbuckers, ideal para jazz y blues.', 549990, 2, '/img/Instrumentos/s-l500.webp', 7),

    -- Bajos Eléctricos
    (611, 'Bajo Eléctrico 4 Cuerdas Squier Affinity PJ', 'Squier Affinity PJ · Pickup PJ, cuerpo de álamo, mástil de arce.', 299990, 5, '/img/Instrumentos/Bajo_Eléctrico_4_Cuerdas.webp', 8),
    (612, 'Bajo Eléctrico Jazz Bass Fender Player', 'Fender Player Jazz · Cuerpo de aliso, 2 pastillas Alnico V Jazz single-coil.', 699990, 2, '/img/Instrumentos/BajoEléctricoJazzBass.webp', 8),
    (613, 'Bajo Acústico 4 Cuerdas Yamaha APX700II', 'Yamaha APX700II · Electroacústico con afinador incorporado.', 429990, 2, '/img/Instrumentos/Bajo_Eléctrico_4_Cuerdas.webp', 8),

    -- Baterías (categoría existente id 3)
    (614, 'Batería Acústica 5 Piezas Pearl Roadshow', 'Pearl Roadshow · Incluye stands, platillos y pedal de bombo.', 599990, 2, '/img/Instrumentos/BateríaAcústica5piezas.webp', 3),
    (615, 'Batería Electrónica 8 Pads Roland TD-02KV', 'Roland TD-02KV · Módulo TD-02, 8 pads de goma, pedal hi-hat.', 799990, 2, '/img/Instrumentos/BateríaAcústica5piezas.webp', 3),
    (616, 'Caja Snare 14" Pearl STE1450', 'Pearl STE1450 · Acero, 14x5", 10 tensores.', 89990, 4, '/img/Instrumentos/CajaSnare14.webp', 3),
    (617, 'Platillo Hi-Hat 14" Zildjian A Series', 'Zildjian A Series · Latón B20, sonido brillante y claro.', 149990, 3, '/img/Instrumentos/CajaSnare14.webp', 3),
    (618, 'Platillo Crash 16" Zildjian A Series', 'Zildjian A Series · Latón B20, ataque rápido.', 129990, 3, '/img/Instrumentos/CajaSnare14.webp', 3),

    -- Teclados y Pianos
    (619, 'Teclado Digital 61 Teclas Yamaha PSR-E373', 'Yamaha PSR-E373 · 61 teclas sensibles al tacto, 622 voces.', 249990, 4, '/img/Instrumentos/TecladoDigital61teclas.webp', 9),
    (620, 'Piano Digital 88 Teclas Yamaha P-45', 'Yamaha P-45 · 88 teclas pesadas, 10 voces, pedal sustain incluido.', 499990, 2, '/img/Instrumentos/TecladoDigital61teclas.webp', 9),
    (621, 'Sintetizador 49 Teclas Arturia MiniLab MKII', 'Arturia MiniLab MKII · Controlador MIDI, 49 mini teclas.', 129990, 5, '/img/Instrumentos/Sintetizador49teclasArturia.webp', 9),
    (622, 'Teclado MIDI 88 Teclas M-Audio Hammer 88', 'M-Audio Hammer 88 · 88 teclas martillo, sin sonidos propios.', 399990, 2, '/img/Instrumentos/Sintetizador49teclasArturia.webp', 9),

    -- Amplificadores
    (623, 'Amplificador Guitarra 15W Fender Frontman 15G', 'Fender Frontman 15G · 15W, distorsión incorporada, entrada auxiliar.', 99990, 5, '/img/Instrumentos/FormaB/amplificadores.svg', 10),
    (624, 'Amplificador Guitarra 40W Marshall MG40GFX', 'Marshall MG40GFX · 40W, 4 canales, efectos digitales integrados.', 299990, 3, '/img/Instrumentos/FormaB/amplificadores.svg', 10),
    (625, 'Amplificador Bajo 100W Hartke HD100', 'Hartke HD100 · 100W, tweeter integrado, ecualizador de 4 bandas.', 449990, 2, '/img/Instrumentos/FormaB/amplificadores.svg', 10),
    (626, 'Amplificador Acústico 40W Fishman Loudbox Mini', 'Fishman Loudbox Mini · 60W, 2 canales, reverb y chorus incorporados.', 499990, 2, '/img/Instrumentos/FormaB/amplificadores.svg', 10),

    -- Micrófonos
    (627, 'Micrófono Dinámico Cardioide Shure SM58', 'Shure SM58 · Estándar de la industria para voz en vivo.', 149990, 8, '/img/Instrumentos/FormaB/microfonos.svg', 11),
    (628, 'Micrófono Dinámico de Instrumento Shure SM57', 'Shure SM57 · Ideal para captura de instrumentos y amplificadores.', 139990, 6, '/img/Instrumentos/FormaB/microfonos.svg', 11),
    (629, 'Micrófono Condensador Audio-Technica AT2020', 'Audio-Technica AT2020 · Cardioide, XLR, ideal para grabación en estudio.', 199990, 4, '/img/Instrumentos/FormaB/microfonos.svg', 11),
    (630, 'Micrófono USB de Condensador Blue Yeti', 'Blue Yeti · USB, 4 patrones polares, ideal para streaming y podcast.', 299990, 5, '/img/Instrumentos/FormaB/microfonos.svg', 11),

    -- Pedales de Efectos
    (631, 'Pedal Distorsión Boss DS-1', 'Boss DS-1 · Clásico pedal de distorsión, 3 controles.', 79990, 7, '/img/Instrumentos/FormaB/pedales.svg', 12),
    (632, 'Pedal Reverb Boss RV-6', 'Boss RV-6 · 8 modos de reverb, control de shimmer.', 179990, 4, '/img/Instrumentos/FormaB/pedales.svg', 12),
    (633, 'Pedal Multi-efectos Boss ME-80', 'Boss ME-80 · Diseño tipo pedalboard, 8 efectos simultáneos.', 349990, 2, '/img/Instrumentos/FormaB/pedales.svg', 12),
    (634, 'Pedal Tuner Cromático Boss TU-3', 'Boss TU-3 · Afinador cromático con indicador de tono.', 89990, 8, '/img/Instrumentos/FormaB/pedales.svg', 12),
    (635, 'Pedal Delay MXR Carbon Copy', 'MXR Carbon Copy · Delay analógico cálido, tiempo de 600 ms.', 179990, 4, '/img/Instrumentos/FormaB/pedales.svg', 12),
    (636, 'Pedal Overdrive Ibanez TS9', 'Ibanez TS9 · Tube Screamer clásico, sonido suave y orgánico.', 99990, 6, '/img/Instrumentos/FormaB/pedales.svg', 12),

    -- Accesorios (categoría existente id 5)
    (637, 'Cuerdas Guitarra Eléctrica 09-42 Ernie Ball Super Slinky', 'Ernie Ball Super Slinky · Juego de 6 cuerdas, calibre ligero.', 8990, 25, '/img/Instrumentos/CuerdasGuitarraEléctrica.webp', 5),
    (638, 'Cuerdas Guitarra Acústica 12-53 Ernie Ball Earthwood', 'Ernie Ball Earthwood · Bronce fósforo, sonido cálido.', 10990, 20, '/img/Instrumentos/CuerdasGuitarraAcústica.webp', 5),
    (639, 'Cuerdas Bajo 45-105 Ernie Ball Regular Slinky', 'Ernie Ball Regular Slinky · Cuerdas de níquel enrollado, set de 4.', 14990, 12, '/img/Instrumentos/CuerdasBajo.webp', 5),
    (640, 'Púas de Guitarra x10 (0.73mm) Fender 351', 'Fender 351 · Celulosa, grosor medio.', 3990, 50, '/img/Instrumentos/PúasdeGuitarra.webp', 5),
    (641, 'Capotraste Guitarra Dunlop Trigger', 'Dunlop Trigger · Capotraste de resorte, compatible con 6 cuerdas.', 12990, 15, '/img/Instrumentos/CapotrasteGuitarra.webp', 5),
    (642, 'Afinador de Clip Snark SN-5', 'Snark SN-5 · Afinador cromático de clip, pantalla giratoria.', 8990, 20, '/img/Instrumentos/AfinadordeClip.webp', 5),
    (643, 'Cable Instrumento 3m Monster S100-I-3', 'Monster S100-I-3 · Cable trenzado, conectores dorados, 3 metros.', 12990, 15, '/img/Instrumentos/CableInstrumento.webp', 5),
    (644, 'Cable Instrumento 6m Monster S100-I-6', 'Monster S100-I-6 · Cable trenzado, conectores dorados, 6 metros.', 17990, 10, '/img/Instrumentos/CableInstrumento.webp', 5),
    (645, 'Soporte Guitarra de Piso Hercules GS302B', 'Hercules GS302B · Soporte plegable con enganche automático.', 22990, 12, '/img/Instrumentos/SoporteGuitarra.webp', 5),
    (646, 'Soporte Guitarra de Pared Hercules WAH-202', 'Hercules WAH-202 · Montaje a pared, enganche automático.', 18990, 10, '/img/Instrumentos/SoporteGuitarra.webp', 5),

    -- Estudio y Grabación
    (647, 'Interfaz de Audio 2x2 USB Focusrite Scarlett Solo', 'Focusrite Scarlett Solo · 1 entrada XLR+instrumento, 2 salidas, 24 bit/192 kHz.', 149990, 4, '/img/Instrumentos/FormaB/estudio.svg', 13),
    (648, 'Auriculares de Estudio Audio-Technica ATH-M20x', 'Audio-Technica ATH-M20x · Circumaurales, respuesta 15 Hz-20 kHz.', 79990, 6, '/img/Instrumentos/FormaB/estudio.svg', 13),
    (649, 'Auriculares de Estudio Pro Audio-Technica ATH-M50x', 'Audio-Technica ATH-M50x · Referencia de industria, sonido neutro y detallado.', 219990, 4, '/img/Instrumentos/FormaB/estudio.svg', 13),
    (650, 'Monitor de Estudio 5" Yamaha HS5', 'Yamaha HS5 · Altavoz activo, respuesta plana, ideal para mezcla.', 349990, 2, '/img/Instrumentos/FormaB/estudio.svg', 13),
    (651, 'Pop Filter para Micrófono Sennheiser MZP 40', 'Sennheiser MZP 40 · Doble malla, brazo flexible con clip.', 14990, 8, '/img/Instrumentos/FormaB/estudio.svg', 13);
