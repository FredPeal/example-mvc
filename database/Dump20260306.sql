-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: diario_quisqueya
-- ------------------------------------------------------
-- Server version	8.3.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `articulo_etiqueta`
--

DROP TABLE IF EXISTS `articulo_etiqueta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `articulo_etiqueta` (
  `articulo_id` int unsigned NOT NULL,
  `etiqueta_id` int unsigned NOT NULL,
  PRIMARY KEY (`articulo_id`,`etiqueta_id`),
  KEY `fk_ae_etiqueta` (`etiqueta_id`),
  CONSTRAINT `fk_ae_articulo` FOREIGN KEY (`articulo_id`) REFERENCES `articulos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ae_etiqueta` FOREIGN KEY (`etiqueta_id`) REFERENCES `etiquetas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `articulo_etiqueta`
--

LOCK TABLES `articulo_etiqueta` WRITE;
/*!40000 ALTER TABLE `articulo_etiqueta` DISABLE KEYS */;
INSERT INTO `articulo_etiqueta` VALUES (1,1),(1,2),(1,3),(8,3),(2,4),(2,5),(3,6),(3,7),(3,8),(3,9),(4,10),(5,10),(4,11),(4,12),(5,12),(4,13),(8,14),(10,15),(10,16),(9,17),(6,18),(7,19);
/*!40000 ALTER TABLE `articulo_etiqueta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `articulos`
--

DROP TABLE IF EXISTS `articulos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `articulos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `titulo` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL,
  `resumen` text COLLATE utf8mb4_unicode_ci,
  `contenido` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `imagen_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imagen_caption` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `autor_id` int unsigned NOT NULL,
  `categoria_id` int unsigned NOT NULL,
  `es_destacado` tinyint(1) DEFAULT '0',
  `es_extra` tinyint(1) DEFAULT '0',
  `vistas` int unsigned DEFAULT '0',
  `publicado_en` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `actualizado_en` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `fk_articulo_autor` (`autor_id`),
  KEY `fk_articulo_categoria` (`categoria_id`),
  CONSTRAINT `fk_articulo_autor` FOREIGN KEY (`autor_id`) REFERENCES `autores` (`id`),
  CONSTRAINT `fk_articulo_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `articulos`
--

LOCK TABLES `articulos` WRITE;
/*!40000 ALTER TABLE `articulos` DISABLE KEYS */;
INSERT INTO `articulos` VALUES (1,'Inauguran nueva línea del Metro de Santo Domingo: Conectará sectores estratégicos de los Alcarrizos','inauguran-nueva-linea-metro-santo-domingo','El Presidente de la República encabezó el acto oficial que promete transformar la movilidad urbana en el Gran Santo Domingo, beneficiando a más de 100,000 personas diarios.','<div class=\"max-w-4xl\">\r\n  <p class=\"mb-8 text-[28px] leading-[1.6] text-slate-900\">\r\n    El Metro de Santo Domingo se ha consolidado como una de las obras de transporte más importantes de la República Dominicana, transformando la movilidad urbana de miles de ciudadanos y convirtiéndose en una pieza clave para el desarrollo de la capital.\r\n  </p>\r\n\r\n  <p class=\"mb-6 text-[19px] leading-[2] text-slate-800\">\r\n    Santo Domingo — Desde su puesta en funcionamiento, el Metro ha servido como una alternativa rápida y organizada frente al tránsito congestionado de la ciudad. Con miles de pasajeros movilizándose diariamente entre distintos puntos del Gran Santo Domingo, este sistema de transporte ha reducido tiempos de traslado, facilitado el acceso a centros de trabajo y estudio, y mejorado la conexión entre sectores históricamente distantes.\r\n  </p>\r\n\r\n  <p class=\"mb-6 text-[19px] leading-[2] text-slate-800\">\r\n    Actualmente, sus líneas conectan zonas estratégicas de la ciudad y permiten que personas de diferentes estratos sociales puedan desplazarse con mayor eficiencia. Para muchos ciudadanos, el Metro no solo representa un medio de transporte, sino una mejora tangible en su calidad de vida, al ofrecer mayor previsibilidad en los trayectos diarios.\r\n  </p>\r\n\r\n  <blockquote class=\"my-10 border-l-4 border-blue-600 bg-slate-100 px-6 py-6 italic text-[24px] leading-[1.8] text-slate-800\">\r\n    \"El Metro de Santo Domingo ha demostrado que invertir en infraestructura de transporte masivo no solo mejora la movilidad, sino que también impacta positivamente la productividad, la seguridad y la organización urbana.\"\r\n    <footer class=\"mt-4 not-italic text-[18px] font-semibold text-slate-900\">\r\n      — Especialista en movilidad urbana\r\n    </footer>\r\n  </blockquote>\r\n\r\n  <p class=\"mb-6 text-[19px] leading-[2] text-slate-800\">\r\n    Además de su impacto en el tránsito, el sistema ha impulsado una visión más moderna del transporte público en el país. La existencia del Metro ha servido de referencia para nuevas discusiones sobre planificación urbana, integración con otros medios de transporte y expansión de servicios que respondan al crecimiento demográfico de Santo Domingo.\r\n  </p>\r\n\r\n  <p class=\"mb-10 text-[19px] leading-[2] text-slate-800\">\r\n    Sin embargo, el aumento constante en la demanda también ha traído retos. En horas pico, la alta afluencia de usuarios genera saturación en estaciones y vagones, lo que evidencia la necesidad de seguir ampliando la capacidad operativa, incorporar nuevas unidades y fortalecer la coordinación con autobuses alimentadores y otros sistemas complementarios.\r\n  </p>\r\n\r\n  <h2 class=\"mb-6 text-[40px] font-bold leading-tight text-slate-950\">\r\n    Retos y Futuro del Sistema\r\n  </h2>\r\n\r\n  <p class=\"mb-6 text-[19px] leading-[2] text-slate-800\">\r\n    Entre los principales desafíos del Metro de Santo Domingo se encuentran la expansión de la cobertura, el mantenimiento continuo de su infraestructura y la necesidad de responder a una ciudad en crecimiento. La planificación de nuevas conexiones y la mejora en la intermodalidad serán factores decisivos para que el sistema continúe siendo sostenible y eficiente a largo plazo.\r\n  </p>\r\n\r\n  <p class=\"mb-6 text-[19px] leading-[2] text-slate-800\">\r\n    Expertos consideran que el futuro del transporte en la capital dependerá de una estrategia integral donde el Metro siga siendo el eje principal de movilidad. Esto implicaría no solo más estaciones o líneas, sino también una visión urbana más amplia, centrada en el peatón, la conectividad y el acceso equitativo para toda la población.\r\n  </p>\r\n\r\n  <p class=\"text-[19px] leading-[2] text-slate-800\">\r\n    En una ciudad donde el tráfico representa uno de los mayores desafíos cotidianos, el Metro de Santo Domingo continúa posicionándose como una respuesta concreta, moderna y necesaria para avanzar hacia una movilidad más digna, eficiente y humana.\r\n  </p>\r\n</div>','https://lh3.googleusercontent.com/aida-public/AB6AXuDCL9GDO52Esf4auMUCJI8DwecHItXQH-cVrZfjAFTKZhTmDVsIcfvI-6zQDtuu8PQLzspnyFMAK75h-XgPpzXC191kbbgOVhmVI__DUvLCZDwfqQ43UWQnCRI8GnTKxs-v-KtN1c6MbDIEt6w_gTpI_Yb96zZxZp31PHX2K3siMjDtFIIikyYOts3BwnKiqE2JW3Zcc0ZOwHSHAYn3GdYMZEvg9529Cdl9-yW0oHsfG3VgnIZJLJSju_bSJn2mNnnV9J5FLR9Fnw4','Tren moderno en estación del Metro de Santo Domingo.',1,1,1,1,18420,'2023-10-24 12:00:00','2026-03-06 07:20:17'),(2,'Reforma fiscal: Los puntos clave que afectarán a la clase media','reforma-fiscal-puntos-clave-clase-media','El Gobierno presenta el proyecto de reforma tributaria que modifica las tasas del ITBIS y los tramos del ISR para personas físicas.','Santo Domingo — El Ministerio de Hacienda presentó ante el Congreso Nacional el esperado proyecto de reforma fiscal que, de ser aprobado, introducirá cambios significativos en el sistema tributario dominicano.\n\nEntre los aspectos más relevantes se encuentran la ampliación de la base del Impuesto sobre la Renta (ISR) para personas físicas, la modificación de las tasas del ITBIS para ciertos productos de la canasta básica y nuevos incentivos para las pymes.\n\nLos analistas económicos señalan que el impacto principal recaerá sobre los asalariados con ingresos entre RD$80,000 y RD$200,000 mensuales, quienes verán modificados sus tramos impositivos.\n\nLas gremiales empresariales han pedido un período de consulta amplio antes de la aprobación final, mientras que organizaciones de la sociedad civil exigen que la reforma incluya mayores controles al gasto público.','https://lh3.googleusercontent.com/aida-public/AB6AXuBOLThWHA8mkazzH-yFu921TDaJ2c4MUXbzAVQ3nlYE9fjrfi54RVUMlvsE0w8KuuieneRlytSqe9w1e9peNzZprrhP1TDnk-dc4OpsVjhpqVL9WLI82yPlLbuud5CPFx29E7fwgRN_OGhPoI8JyWq4cZiH4mNTxIccQsfZdXggFEvB32PhTVkpXHkybK68VeK1fIaD4aCM7JL1y2ZAJrbpKSg2p3fi94iNb6X5FmYkOif2VsyaNH6Br1BtgeSSAEjvaZtOKQOpqTU','Billetes de peso dominicano.',2,3,0,0,9870,'2023-10-24 13:30:00','2026-03-03 00:50:29'),(3,'LIDOM: Águilas y Licey se preparan para el primer clásico de la temporada','lidom-aguilas-licey-clasico-temporada','El choque más esperado del béisbol invernal dominicano se jugará este viernes en el Estadio Quisqueya Juan Marichal ante una capacidad total.','Santo Domingo — Los equipos más ganadores de la historia de la Liga de Béisbol Profesional de la República Dominicana (LIDOM) se enfrentarán este viernes en lo que promete ser el partido más emocionante del inicio de temporada.\n\nLas Águilas Cibaeñas, reforzadas con varios peloteros que regresan de las Grandes Ligas, llegan al clásico líderes de la División Norte con récord de 8-3. Por su parte, el Licey, con su tradicional pitcheo sólido, ha ganado 6 de sus últimos 8 compromisos.\n\n\"Estamos listos. Este es el juego que todos los fanáticos esperan cada año y queremos dárselo a nuestra gente\", declaró el manager de las Águilas en conferencia de prensa.\n\nLas boletas para el juego se agotaron en menos de 24 horas, con el Estadio Quisqueya proyectando una asistencia récord de 14,000 fanáticos.','https://lh3.googleusercontent.com/aida-public/AB6AXuAlX1c-P3YF7qoAH3ZlSG-4FCLuw6s2Z5lRihFQRFswORO1lH3jmtQsrWNI-09RLjpNvYdDkks2uF4DNaXnoXY6yE7Zfi9cPyQz9CuBLOTdsmrDQtt7-KFxn0RGAFGYRwD6j62h9cBf8KcyPut1C4dSLabzk_4flqKQT3nVMPufKWogAAEwljJsNRxUUTsihHAs1MinLgSXYTyLd2lvZlDdkLcJpa0NCUw5T8ys31a39uYPjQs3AaAmdS1BYT2qCY8MJcSChtTkgLE','Bateador en el Estadio Quisqueya Juan Marichal.',3,4,0,0,14200,'2023-10-24 14:00:00','2026-03-03 00:50:29'),(4,'Impacto del Turismo en la Economía Dominicana: Un Crecimiento Sin Precedentes','impacto-turismo-economia-dominicana-crecimiento','La República Dominicana ha consolidado su posición como líder turístico en el Caribe, alcanzando cifras récord que están redefiniendo el panorama económico del país.','Santo Domingo — Según el informe más reciente del Banco Central y el Ministerio de Turismo, el sector ha experimentado un crecimiento del 12% en comparación con el mismo periodo del año anterior. Este impulso no solo se traduce en mayor ocupación hotelera, sino en un impacto directo en la generación de divisas y empleos locales.\n\n\"Estamos viendo una diversificación real. Ya no solo atraemos por el modelo de Todo Incluido, sino que el turismo ecológico y cultural está ganando un terreno impresionante.\" — David Collado, Ministro de Turismo.\n\nLa inversión extranjera directa en infraestructura turística ha superado los 3,500 millones de dólares en los últimos doce meses. Nuevos polos como Miches y el desarrollo continuo de Pedernales prometen descentralizar la riqueza que anteriormente se concentraba principalmente en la región Este.\n\nDesafíos y Sostenibilidad\n\nSin embargo, este crecimiento acelerado trae consigo retos significativos. La gestión de residuos sólidos, el suministro de agua potable en zonas costeras y la preservación de los arrecifes de coral son ahora prioridades en la agenda nacional. Expertos sugieren que para mantener este ritmo, la República Dominicana debe apostar por un modelo de turismo sostenible que involucre más activamente a las comunidades locales.','https://lh3.googleusercontent.com/aida-public/AB6AXuAsOkVd72Ru7Swjhlf602W3KCoJRzCzDoKuW5ylfMsFejSoqHo8aBnUT0dEefoMnYGJR08WbcSSEpijA338n3fjqR2uTkgo7OFDXbse3XPvl3YTNegKI5b6HByv7fqJa9k9HdjE4L5yMOuVDg8Qc_SUZwy2ADHiXcTj1VngBIK3Z_kd3J-RTmBcpzNgVI8FE7Z3dsAIfIfunjI0oKLb1JikXp_HAH278PblFxMb-FOMXeENLK8pqFtPwFiUpPAYBqojLQv2F46bMME','Playas de Punta Cana continúan siendo el principal motor del flujo turístico. Foto: Diario Quisqueya Archive.',2,8,1,0,22100,'2024-05-24 11:00:00','2026-03-03 00:50:29'),(5,'Nuevas regulaciones para el turismo en Punta Cana entran en vigor','nuevas-regulaciones-turismo-punta-cana','El Ministerio de Turismo anuncia nuevas normativas medioambientales para los complejos hoteleros de la zona este del país.','Higüey — El Ministerio de Turismo oficializó un paquete de regulaciones medioambientales que afectará a los más de 300 complejos hoteleros de la región de Punta Cana y Bávaro.\n\nLas nuevas normas establecen límites al uso de plásticos de un solo uso, obligatoriedad de plantas de tratamiento de aguas residuales y restricciones al acceso de vehículos motorizados en zonas de playa declaradas sensibles.\n\nLos operadores turísticos contarán con un período de adecuación de 18 meses antes de que entren en vigor las multas correspondientes. El incumplimiento podría significar sanciones de hasta RD$5,000,000 por infracción.',NULL,NULL,2,8,0,0,8100,'2023-10-24 11:15:00','2026-03-03 00:50:29'),(6,'Clima: Alerta de lluvias fuertes para la región del Cibao','clima-alerta-lluvias-cibao','La ONAMET emite alerta preventiva ante el paso de una vaguada que traerá precipitaciones intensas durante 48 horas.','Santo Domingo — La Oficina Nacional de Meteorología (ONAMET) emitió este martes una alerta preventiva por lluvias fuertes con tronadas para las provincias de la región del Cibao, incluyendo Santiago, La Vega, Espaillat y Moca.\n\nSe esperan acumulados de entre 80 y 120 milímetros en 24 horas, lo que podría generar inundaciones en sectores bajos y desbordamiento de ríos tributarios del Yaque del Norte.\n\nLas autoridades del COE activaron el nivel de alerta amarilla y recomendaron a la población evitar cruzar ríos y cañadas durante el evento.',NULL,NULL,1,1,0,0,6500,'2023-10-24 10:00:00','2026-03-03 00:50:29'),(7,'Precios de combustibles se mantendrán congelados por segunda semana consecutiva','precios-combustibles-congelados-segunda-semana','El Ministerio de Industria y Comercio anuncia que los precios de las distintas categorías de combustibles no variarán para la semana del 23 al 29 de octubre.','Santo Domingo — Por segunda semana consecutiva, el Ministerio de Industria, Comercio y Mipymes anunció que los precios de los combustibles se mantendrán sin variación, en una medida que busca aliviar la presión inflacionaria sobre los hogares dominicanos.\n\nLa gasolina premium se mantendrá en RD$293.60 por galón, la regular en RD$274.50 y el gasoil regular en RD$221.10. El GLP para uso vehicular queda en RD$130.97 por galón.\n\nEl ministro explicó que la estabilidad de los precios internacionales del petróleo, combinada con la fortaleza del peso dominicano frente al dólar, ha permitido absorber los costos sin necesidad de traslado al consumidor final.',NULL,NULL,5,3,0,0,11340,'2023-10-24 09:30:00','2026-03-03 00:50:29'),(8,'Descubriendo los tesoros ocultos de la Ciudad Colonial de Santo Domingo','tesoros-ocultos-ciudad-colonial-santo-domingo','Un recorrido por los rincones menos conocidos de la primera ciudad del Nuevo Mundo, declarada Patrimonio de la Humanidad por la UNESCO.','Santo Domingo — La Ciudad Colonial de Santo Domingo, declarada Patrimonio de la Humanidad por la UNESCO en 1990, esconde joyas arquitectónicas y culturales que muchos dominicanos y turistas aún no conocen.\n\nMás allá de la Calle Las Damas y la Fortaleza Ozama, existen capillas del siglo XVI, patios coloniales restaurados y museos temáticos que cuentan la historia de los primeros asentamientos europeos en América.\n\nEl guía cultural Mario Santana lleva 20 años recorriendo estos espacios: \"Cada vez que entro a la Casa del Tostado o a la Capilla de los Remedios descubro algo nuevo. Es un patrimonio vivo que necesita más atención y más visitantes.\"\n\nEl Plan de Revitalización de la Ciudad Colonial, con una inversión de USD 120 millones, busca restaurar 47 inmuebles históricos adicionales antes del año 2026.','https://lh3.googleusercontent.com/aida-public/AB6AXuBnCi6X9yyRNLliZOws-xZLOnVbACG0GJ8mbwDzP0B7Q5zU3HmgU_A7t24NBFz6dJ53LKIPMlBZnYgjyo7K2LJO9QjmiwPZpUojl0MO-svOxd5_d9wxzYh2e97-PBIJNlw3Vc19EjRMcL5RGNw37_d9MC-7-awTtT4gp1a_5iRUuDzDEpAyNOGSRPxxD6H_HkUDpBFrNPoOrJqv6OuZT87dx2eu8rris6OqZh7ab8GUheZraamGH3FaOmi9Hb-UG8kgK9xS_zBKK8E','Arquitectura colorida del casco colonial de Santo Domingo.',4,7,0,0,7890,'2023-10-23 18:00:00','2026-03-03 00:50:29'),(9,'La evolución de la Bandera Dominicana en la alta cocina contemporánea','evolucion-bandera-dominicana-alta-cocina','Chefs dominicanos llevan el plato nacional a los más altos estándares culinarios internacionales, sin perder su esencia popular.','Santo Domingo — El arroz blanco, las habichuelas y el pollo guisado que millones de dominicanos consumen a diario están encontrando un lugar en los menús de los restaurantes más sofisticados del país y de las capitales gastronómicas del mundo.\n\nChefs como Celines Toribio y Juan José Espaillat están liderando un movimiento de revalorización de la cocina criolla dominicana, aplicando técnicas de vanguardia a ingredientes locales como el guineo, la yuca y el ajíes caballero.\n\n\"La Bandera es mucho más que un plato. Es identidad, es familia, es historia\", dice la chef Toribio, quien recientemente fue invitada a demostrar su cocina en el Madrid Fusión.','https://lh3.googleusercontent.com/aida-public/AB6AXuB70R5D1Ru6X1CbD4f13j1zBRHVgC54D-FZGuealaMJA8o-BL_xmOkwwxEWjfDLcl11dUARx-JzfGemUFMCMmLqFCzjiF8hMbYN8ff39dEKCihLZ8FNbicV5Cj5tV2nEMDDYFv8Xj2vkQeZjOOOW5TC6WUU0vMsRAuWoEP3SYDXvZH-Ost9T2L-Y81WDB-1TCDmkoe1CUZRf1nsbr6joZrnqdR1IYuGG0YVAxpVjulmPlXpvcVDQj9Y-RdodN8q7E4xV-o0xcFB258','Plato típico dominicano con arroz, habichuelas y pollo guisado.',4,7,0,0,9200,'2023-10-23 16:00:00','2026-03-03 00:50:29'),(10,'El merengue y la bachata conquistan nuevas audiencias globales','merengue-bachata-conquistan-audiencias-globales','Los ritmos dominicanos siguen expandiéndose gracias al streaming, con artistas emergentes que fusionan los géneros con pop, R&B y electrónica.','Santo Domingo — Los números no dejan lugar a dudas: el merengue y la bachata sumaron más de 8,000 millones de reproducciones en plataformas de streaming durante el último año, colocando a la República Dominicana como uno de los principales exportadores de música tropical del mundo.\n\nArtistas como Romeo Santos, Juan Luis Guerra y una nueva generación de intérpretes llevan la música dominicana a estadios de Europa, Asia y América del Norte.\n\n\"La bachata ya no es solo música de campo o de barrio. Es un lenguaje universal\", señala el productor Ricardo Lora desde su estudio en la capital.','https://lh3.googleusercontent.com/aida-public/AB6AXuBgnaDJ07JP_u76v3dQfID94urbEqqF635Ir-clVQIAdxw7NKsxT1pg8Lcl5CzlNjd-isaO1is2kE8fIqLDchWwf6I6DroKZ3WJXsQDSAfVCGngBAi_FfV8C7XbBocnoMmRgZiw5tS07Jac5OvbTh5FPJHToXlIa-K_g7xIPDGoQbSaWGU__CMDXt6wMoqwkgNXzk-ATxjakOShPbIBgyn_02mB3eYFJOeHU55PnahEZ2qAd1D_h0UaAzR6Bo5rjs6FzJekDiL7d6E','Músicos dominicanos tocando merengue en vivo.',4,7,0,0,13600,'2023-10-23 15:00:00','2026-03-03 00:50:29'),(11,'Santo Domingo acelera su plan de movilidad eléctrica para 2026','santo-domingo-movilidad-electrica-2026','Nuevas estaciones de carga y rutas piloto de autobuses eléctricos marcan una nueva etapa urbana.','<div class=\"prose prose-lg max-w-none prose-slate\"><p class=\"text-xl font-semibold text-slate-800\">La capital dominicana entra en una fase decisiva para reducir emisiones y modernizar el transporte público.</p><p>El Ayuntamiento y el Ministerio de Energía presentaron un cronograma con metas trimestrales para habilitar corredores de carga rápida en ejes de alto tráfico.</p><div class=\"my-8 rounded-xl border border-blue-200 bg-blue-50 p-6\"><p class=\"m-0 text-blue-900 font-medium\">\"Nuestro objetivo es que el ciudadano sienta un transporte más limpio, más silencioso y más puntual\".</p><p class=\"mt-2 text-sm text-blue-700\">Fuente: Mesa Técnica de Movilidad</p></div><h3>Qué cambia desde abril</h3><ul><li>Instalación de 18 puntos de carga en terminales.</li><li>Capacitación técnica para operadores de flotilla.</li><li>Integración de monitoreo en tiempo real para rutas piloto.</li></ul><p>Especialistas en planificación urbana valoran el enfoque, pero advierten que el éxito dependerá de mantenimiento sostenido e incentivos fiscales estables.</p></div>','https://images.unsplash.com/photo-1519583272095-6433daf26b6e?auto=format&fit=crop&w=1400&q=80','Corredor vial en Santo Domingo durante hora pico',2,1,1,1,312,'2026-03-06 07:45:06','2026-03-06 07:45:06'),(12,'Exportaciones agrícolas dominicanas crecen con nuevos acuerdos del Caribe','exportaciones-agricolas-acuerdos-caribe-2026','Productores reportan mejor acceso a mercados regionales para cacao, banano y aguacate.','<div class=\"prose prose-lg max-w-none prose-slate\"><p>La firma de acuerdos logísticos con puertos del Caribe permitió reducir tiempos de despacho para productos perecederos.</p><p>En el primer bimestre, asociaciones exportadoras informaron un incremento sostenido en contratos de suministro para cadenas minoristas regionales.</p><blockquote class=\"border-l-4 border-emerald-500 pl-4 italic text-slate-700\">\"El cuello de botella era el tiempo en puerto; hoy tenemos ventanas más predecibles\", explicó la federación agroexportadora.</blockquote><h3>Productos con mayor tracción</h3><ol><li>Cacao premium fermentado.</li><li>Aguacate de ciclo corto.</li><li>Banano orgánico certificado.</li></ol><p>Economistas consultados consideran que la prioridad ahora es invertir en trazabilidad digital para sostener la competitividad frente a nuevos proveedores regionales.</p></div>','https://images.unsplash.com/photo-1500595046743-ee80dea58f22?auto=format&fit=crop&w=1400&q=80','Centro de acopio agrícola para exportación',1,3,0,0,188,'2026-03-06 07:45:06','2026-03-06 07:45:06'),(13,'Liga invernal anuncia calendario extendido y mejoras en estadios','liga-invernal-calendario-extendido-mejoras-estadios','La próxima temporada incluirá más series intersemanales y renovación de iluminación en parques clave.','<div class=\"prose prose-lg max-w-none prose-slate\"><p class=\"font-medium\">La organización confirmó una temporada más larga para elevar competitividad y experiencia de fanáticos.</p><p>Entre las medidas anunciadas destacan modernización de luminarias LED, nuevos sistemas de ticketing y protocolos reforzados de seguridad en accesos.</p><div class=\"my-6 grid gap-4 sm:grid-cols-3\"><div class=\"rounded-lg bg-slate-100 p-4 text-center\"><p class=\"text-2xl font-bold text-slate-900\">+14%</p><p class=\"m-0 text-sm text-slate-600\">Asistencia proyectada</p></div><div class=\"rounded-lg bg-slate-100 p-4 text-center\"><p class=\"text-2xl font-bold text-slate-900\">6</p><p class=\"m-0 text-sm text-slate-600\">Estadios intervenidos</p></div><div class=\"rounded-lg bg-slate-100 p-4 text-center\"><p class=\"text-2xl font-bold text-slate-900\">42</p><p class=\"m-0 text-sm text-slate-600\">Jornadas oficiales</p></div></div><p>El comité técnico adelantó que los juegos de mayor audiencia tendrán transmisión en señal abierta y plataformas digitales simultáneamente.</p></div>','https://images.unsplash.com/photo-1508344928928-7165b67de128?auto=format&fit=crop&w=1400&q=80','Estadio de béisbol durante juego nocturno',3,4,0,0,256,'2026-03-06 07:45:06','2026-03-06 07:45:06');
/*!40000 ALTER TABLE `articulos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autores`
--

DROP TABLE IF EXISTS `autores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autores` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `cargo` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `creado_en` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autores`
--

LOCK TABLES `autores` WRITE;
/*!40000 ALTER TABLE `autores` DISABLE KEYS */;
INSERT INTO `autores` VALUES (1,'Juan Pérez','juan.perez@diarioquisqueya.com.do','Más de 10 años cubriendo la actualidad nacional dominicana.','Reportero de Nacionales','https://picsum.photos/200/300',1,'2026-03-03 00:50:29'),(2,'Maria Santos','maria.santos@diarioquisqueya.com.do','Especialista en finanzas y desarrollo económico del Caribe.','Editora de Economía','https://example.com/avatars/maria_santos.jpg',1,'2026-03-03 00:50:29'),(3,'Carlos Mejía','carlos.mejia@diarioquisqueya.com.do','Fanático del béisbol y la pelota dominicana.','Reportero de Deportes','https://example.com/avatars/carlos_mejia.jpg',1,'2026-03-03 00:50:29'),(4,'Luisa Fernández','luisa.fernandez@diarioquisqueya.com.do','Amante de la música, el cine y las artes visuales.','Corresponsal Cultural','https://example.com/avatars/luisa_fernandez.jpg',1,'2026-03-03 00:50:29'),(5,'Ramón Castillo','ramon.castillo@diarioquisqueya.com.do','Analista político con 15 años de experiencia.','Editor de Política','https://example.com/avatars/ramon_castillo.jpg',1,'2026-03-03 00:50:29');
/*!40000 ALTER TABLE `autores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `creado_en` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Nacionales','nacionales','Noticias del país','2026-03-03 00:50:29'),(2,'Política','politica','Cobertura política nacional e internacional','2026-03-03 00:50:29'),(3,'Economía','economia','Finanzas, mercados y desarrollo económico','2026-03-03 00:50:29'),(4,'Deportes','deportes','Béisbol, fútbol y más','2026-03-03 00:50:29'),(5,'Entretenimiento','entretenimiento','Espectáculos, cine y farándula','2026-03-03 00:50:29'),(6,'Opinión','opinion','Columnistas y análisis','2026-03-03 00:50:29'),(7,'Cultura','cultura','Arte, gastronomía, turismo y tradiciones','2026-03-03 00:50:29'),(8,'Turismo','turismo','Destinos y noticias del sector turístico','2026-03-03 00:50:29');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comentarios`
--

DROP TABLE IF EXISTS `comentarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comentarios` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `articulo_id` int unsigned NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contenido` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `likes` int unsigned DEFAULT '0',
  `aprobado` tinyint(1) DEFAULT '1',
  `creado_en` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_comentario_articulo` (`articulo_id`),
  CONSTRAINT `fk_comentario_articulo` FOREIGN KEY (`articulo_id`) REFERENCES `articulos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comentarios`
--

LOCK TABLES `comentarios` WRITE;
/*!40000 ALTER TABLE `comentarios` DISABLE KEYS */;
INSERT INTO `comentarios` VALUES (1,4,'Juan Pérez','juan@email.com','Excelente noticia para nuestro país. Es vital que sigamos cuidando nuestros recursos naturales para que este crecimiento sea duradero.',12,1,'2026-03-03 00:50:29'),(2,4,'Ana Guerrero','ana@email.com','Me alegra que mencionen los retos de sostenibilidad. Sin cuidar el medioambiente no habrá turismo a largo plazo.',8,1,'2026-03-03 00:50:29'),(3,1,'Pedro Montero','pedro@email.com','Ya era hora. El tráfico en Los Alcarrizos es insoportable. Espero que la obra quede bien terminada.',21,1,'2026-03-03 00:50:29'),(4,1,'Carmen Rosario','carmen@email.com','Esperemos que los trenes salgan a tiempo y que el sistema sea eficiente. Tenemos muy malas experiencias con proyectos anteriores.',15,1,'2026-03-03 00:50:29'),(5,3,'Roberto Sánchez','roberto@email.com','¡Viva las Águilas! Este año el campeonato es nuestro. Licey no tiene nada que hacer.',34,1,'2026-03-03 00:50:29'),(6,3,'Mario Tejeda',NULL,'Ya verán que el Licey los barre como siempre. Con ese pitcheo no hay quien los pare.',28,1,'2026-03-03 00:50:29'),(7,7,'Elena Núñez','elena@email.com','Buena noticia para los transportistas y para la economía en general. Ojalá se mantenga así.',9,1,'2026-03-03 00:50:29'),(8,9,'Chef Soto','soto@chef.com','Orgulloso de ver la cocina dominicana en este nivel. La yuca y el plátano merecen estar en los mejores restaurantes del mundo.',17,1,'2026-03-03 00:50:29');
/*!40000 ALTER TABLE `comentarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etiquetas`
--

DROP TABLE IF EXISTS `etiquetas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etiquetas` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etiquetas`
--

LOCK TABLES `etiquetas` WRITE;
/*!40000 ALTER TABLE `etiquetas` DISABLE KEYS */;
INSERT INTO `etiquetas` VALUES (1,'Metro','metro'),(2,'Transporte','transporte'),(3,'Santo Domingo','santo-domingo'),(4,'Reforma Fiscal','reforma-fiscal'),(5,'Clase Media','clase-media'),(6,'LIDOM','lidom'),(7,'Béisbol','beisbol'),(8,'Águilas','aguilas'),(9,'Licey','licey'),(10,'Turismo','turismo'),(11,'Economía','economia'),(12,'Punta Cana','punta-cana'),(13,'Desarrollo','desarrollo'),(14,'Ciudad Colonial','ciudad-colonial'),(15,'Merengue','merengue'),(16,'Bachata','bachata'),(17,'Gastronomía','gastronomia'),(18,'Clima','clima'),(19,'Combustibles','combustibles'),(20,'Inversión','inversion');
/*!40000 ALTER TABLE `etiquetas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loterias`
--

DROP TABLE IF EXISTS `loterias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loterias` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loterias`
--

LOCK TABLES `loterias` WRITE;
/*!40000 ALTER TABLE `loterias` DISABLE KEYS */;
INSERT INTO `loterias` VALUES (1,'Gana Más','Lotería Nacional - sorteo diario de 3 números'),(2,'Leidsa','Leidsa - sorteo de 4 números'),(3,'Real','Lotería Real - sorteo diario');
/*!40000 ALTER TABLE `loterias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newsletter_suscriptores`
--

DROP TABLE IF EXISTS `newsletter_suscriptores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletter_suscriptores` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `suscrito_en` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletter_suscriptores`
--

LOCK TABLES `newsletter_suscriptores` WRITE;
/*!40000 ALTER TABLE `newsletter_suscriptores` DISABLE KEYS */;
INSERT INTO `newsletter_suscriptores` VALUES (1,'lector1@gmail.com',1,'2026-03-03 00:50:29'),(2,'usuario2@hotmail.com',1,'2026-03-03 00:50:29'),(3,'dominicano3@yahoo.com',1,'2026-03-03 00:50:29'),(4,'noticias@empresa.com.do',1,'2026-03-03 00:50:29'),(5,'fanático.deportes@gmail.com',1,'2026-03-03 00:50:29');
/*!40000 ALTER TABLE `newsletter_suscriptores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resultados_loteria`
--

DROP TABLE IF EXISTS `resultados_loteria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resultados_loteria` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loteria_id` int unsigned NOT NULL,
  `numeros` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_resultado_loteria` (`loteria_id`),
  CONSTRAINT `fk_resultado_loteria` FOREIGN KEY (`loteria_id`) REFERENCES `loterias` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resultados_loteria`
--

LOCK TABLES `resultados_loteria` WRITE;
/*!40000 ALTER TABLE `resultados_loteria` DISABLE KEYS */;
INSERT INTO `resultados_loteria` VALUES (1,1,'24,11,05','2023-10-24'),(2,2,'12,56,33,09','2023-10-23'),(3,3,'07,42,18','2023-10-24'),(4,1,'37,02,88','2023-10-23'),(5,2,'44,17,61,05','2023-10-22'),(6,3,'15,29,63','2023-10-23');
/*!40000 ALTER TABLE `resultados_loteria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_articulos_resumen`
--

DROP TABLE IF EXISTS `v_articulos_resumen`;
/*!50001 DROP VIEW IF EXISTS `v_articulos_resumen`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_articulos_resumen` AS SELECT 
 1 AS `id`,
 1 AS `titulo`,
 1 AS `slug`,
 1 AS `resumen`,
 1 AS `imagen_url`,
 1 AS `es_destacado`,
 1 AS `es_extra`,
 1 AS `vistas`,
 1 AS `publicado_en`,
 1 AS `autor`,
 1 AS `autor_cargo`,
 1 AS `categoria`,
 1 AS `categoria_slug`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_ultimos_resultados_loteria`
--

DROP TABLE IF EXISTS `v_ultimos_resultados_loteria`;
/*!50001 DROP VIEW IF EXISTS `v_ultimos_resultados_loteria`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_ultimos_resultados_loteria` AS SELECT 
 1 AS `nombre`,
 1 AS `numeros`,
 1 AS `fecha`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_articulos_resumen`
--

/*!50001 DROP VIEW IF EXISTS `v_articulos_resumen`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `v_articulos_resumen` AS select `a`.`id` AS `id`,`a`.`titulo` AS `titulo`,`a`.`slug` AS `slug`,`a`.`resumen` AS `resumen`,`a`.`imagen_url` AS `imagen_url`,`a`.`es_destacado` AS `es_destacado`,`a`.`es_extra` AS `es_extra`,`a`.`vistas` AS `vistas`,`a`.`publicado_en` AS `publicado_en`,`au`.`nombre` AS `autor`,`au`.`cargo` AS `autor_cargo`,`c`.`nombre` AS `categoria`,`c`.`slug` AS `categoria_slug` from ((`articulos` `a` join `autores` `au` on((`au`.`id` = `a`.`autor_id`))) join `categorias` `c` on((`c`.`id` = `a`.`categoria_id`))) order by `a`.`publicado_en` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_ultimos_resultados_loteria`
--

/*!50001 DROP VIEW IF EXISTS `v_ultimos_resultados_loteria`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `v_ultimos_resultados_loteria` AS select `l`.`nombre` AS `nombre`,`r`.`numeros` AS `numeros`,`r`.`fecha` AS `fecha` from (`resultados_loteria` `r` join `loterias` `l` on((`l`.`id` = `r`.`loteria_id`))) where (`r`.`fecha` = (select max(`r2`.`fecha`) from `resultados_loteria` `r2` where (`r2`.`loteria_id` = `r`.`loteria_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-06  3:54:25
