# Software Project Management Plan

**Phenomena Atlas**

Conforme a IEEE Std 1058-1998

## Portada

| Campo | Valor |
| --- | --- |
| Proyecto | Phenomena Atlas |
| Fecha de emisión | 10 de diciembre de 2026 |
| Identificador único | SPMP-PA, versión 1.2 (línea base inicial: versión 1.0 del 4/nov/2026) |
| Organización emisora | Quetzal Soft, equipo de desarrollo de Phenomena Atlas |
| Cliente | CINVESTAV Unidad Guadalajara (IPN) |
| Documentos relacionados | SRS versión 3.1, SDD versión 3.0, MTP-PA versión 1.1 |

## Página de firmas

Las siguientes personas aprueban este plan.

| Nombre | Rol | Firma | Fecha |
| --- | --- | --- | --- |
| Alejandro Labourdette | Project Manager, Product Owner, Scrum Master y especialista de pruebas |  |  |
| Carolina Chi | Especialista en implementación |  |  |
| Dulce Navarro | Especialista en requerimientos |  |  |
| Edgar Torres | Especialista en diseño de software |  |  |
| Mario Siller | Profesor-investigador del CINVESTAV, contacto principal del cliente |  |  |

## Historial de cambios

| Proyecto | Versión | Fecha de liberación | Páginas modificadas | Naturaleza de los cambios |
| --- | --- | --- | --- | --- |
| Phenomena Atlas | 0.1 | 6/oct/2026 | Todas | Versión construida a partir de la reunión de inicio del 5/oct. Fija la visión inicial: mapa de calor de violencia de género, con alerta temprana y recolección de datos de redes sociales |
| Phenomena Atlas | 0.2 | 15/oct/2026 | Alcance, entregables, organización y riesgos | Versión construida a partir de la reunión del 14/oct. Se agrega el fenómeno del agua, se cancela el scraping, se agregan las quejas y el rol de analista o especialista, se segmenta por colonias y se acuerda que los fenómenos y la ponderación de su índice sean configurables dinámicamente |
| Phenomena Atlas | 0.3 | 29/oct/2026 | Alcance, calendario y riesgos | Versión construida a partir de la reunión del 28/oct. Se descarta la desactivación de zonas por el administrador, se decide no mostrar zonas grises, se define el recálculo diario del índice y se acuerda que el agua tenga dos capas: calidad y disponibilidad |
| Phenomena Atlas | 1.0 | 4/nov/2026 | Todas | Primera versión formal según IEEE Std 1058-1998. Consolida los acuerdos de las tres reuniones (ver 1.2) |
| Phenomena Atlas | 1.1 | 23/nov/2026 | Portada, firmas, contenido, 1.2, 3, 4.2, 4.3, 6.1 y 9 | Se describe de forma explícita la metodología ágil del proyecto (Scrum con prácticas de XP): roles, eventos, artefactos, definición de terminado y prácticas de ingeniería. Responde a la observación de que el plan no describía la metodología de desarrollo |
| Phenomena Atlas | 1.2 | 10/dic/2026 | Todas | Versión de cierre. Alinea el plan con el SRS 3.1, el SDD 3.0 y el MTP 1.1: alcance actualizado (avisos solo por correo, zonas sin índice en gris con rayas, categorías, intervalo de recálculo por fenómeno, cuentas, edición de colonias, carga CSV), alcance diferido, tecnologías adoptadas, despliegue, fechas reales de entrega, resultado de cada sprint, horas reales estimadas, estado de los riesgos y cierre de los puntos que estaban por confirmar |

Versiones anteriores: 0.1 (6/oct/2026), 0.2 (15/oct/2026) y 0.3 (29/oct/2026), reconstruidas a partir de los acuerdos de cada reunión con el cliente, 1.0 (4/nov/2026) y 1.1 (23/nov/2026).

## Prefacio

**Alcance y contexto.** Este plan define cómo se gestiona el proyecto Phenomena Atlas, una aplicación web pública que muestra en mapas de calor por colonia la intensidad de fenómenos sociales y ambientales de la Zona Metropolitana de Guadalajara. Describe los procesos gerenciales y técnicos necesarios para entregar el software y su documentación al CINVESTAV el 11/dic/2026. Es el documento de control del proyecto y se mantiene bajo gestión de la configuración. La versión 1.2 es la versión de cierre: registra lo planificado junto con lo que ocurrió.

**Audiencia.** El equipo de desarrollo, que lo usa para planificar y dar seguimiento al trabajo, y los interesados del CINVESTAV, que lo usan para conocer el plan y verificar su cumplimiento.

## Contenido

| Cláusula | Subcláusulas |
| --- | --- |
| 1. Visión general | 1.1 Resumen del proyecto (1.1.1 Propósito, alcance y objetivos; 1.1.2 Supuestos y restricciones; 1.1.3 Entregables; 1.1.4 Calendario y presupuesto); 1.2 Evolución del SPMP |
| 2. Referencias | Sin subcláusulas |
| 3. Definiciones | Sin subcláusulas |
| 4. Organización del proyecto | 4.1 Interfaces externas; 4.2 Estructura interna; 4.3 Roles y responsabilidades |
| 5. Planes del proceso gerencial | 5.1 Plan de arranque (5.1.1 Estimación; 5.1.2 Personal; 5.1.3 Adquisición de recursos; 5.1.4 Formación); 5.2 Plan de trabajo (5.2.1 Actividades; 5.2.2 Calendario; 5.2.3 Recursos; 5.2.4 Presupuesto); 5.3 Plan de control (5.3.1 Requisitos; 5.3.2 Calendario; 5.3.3 Presupuesto; 5.3.4 Calidad; 5.3.5 Informes; 5.3.6 Métricas); 5.4 Gestión de riesgos; 5.5 Cierre del proyecto |
| 6. Planes del proceso técnico | 6.1 Modelo de proceso (6.1.1 Metodología ágil; 6.1.2 Ciclo de vida del proyecto); 6.2 Métodos, herramientas y técnicas; 6.3 Infraestructura; 6.4 Aceptación del producto |
| 7. Planes de procesos de apoyo | 7.1 Gestión de la configuración; 7.2 Verificación y validación; 7.3 Documentación; 7.4 Aseguramiento de la calidad; 7.5 Revisiones y auditorías; 7.6 Resolución de problemas; 7.7 Subcontratistas; 7.8 Mejora del proceso |
| 8. Planes adicionales | Sin subcláusulas |
| 9. Anexos e índice | Índice de términos |

Lista de figuras: cronograma del proyecto (5.2.2). Las tablas no llevan numeración propia: se identifican por la subcláusula donde aparecen.

## 1. Visión general

Esta cláusula resume el propósito, el alcance y los objetivos del proyecto, sus supuestos y restricciones, los entregables, el calendario y presupuesto, y cómo evoluciona este plan.

### 1.1 Resumen del proyecto

#### 1.1.1 Propósito, alcance y objetivos

**Propósito.** Phenomena Atlas es un sistema de alerta temprana y de información pública. Muestra, en un mapa de calor por colonia, cómo se comporta un fenómeno social o ambiental en la Zona Metropolitana de Guadalajara (ZMG). Cuanto más rojo aparece una colonia, peor es su situación respecto del fenómeno consultado. La necesidad que atiende es que la población acceda a información sobre fenómenos que la afectan y reciba avisos cuando empeoran.

**Alcance.** El enunciado oficial del alcance es el SRS 3.1, sección 1.3. En resumen:

- **Zona geográfica:** Guadalajara, Zapopan, San Pedro Tlaquepaque y Tonalá, segmentados por colonias. Se consideraron los distritos electorales y se descartaron el 14/oct/2026. La primera versión de las colonias se construye con los límites municipales del INEGI (Marco Geoestadístico 2020), los polígonos de colonias del IMEPLAN y la población del censo 2020.
- **Fenómenos y categorías:** los fenómenos se agrupan en categorías y cada fenómeno es una capa del mapa. La primera entrega incluye la categoría Violencia de género y la categoría Agua, con dos fenómenos: Calidad del agua y Disponibilidad de agua. El administrador agrega categorías y fenómenos, define sus características, su función de ponderación, sus puntos de color, su intervalo de recálculo y su regla de aviso sin cambiar el código.
- **Mapa:** tres colores (verde, amarillo y rojo) por colonia. Las colonias que aún no tienen índice calculado se muestran en gris con rayas (acordado el 9/nov/2026). Una barra temporal bajo el mapa recorre el historial del índice.
- **Fuentes de datos:** reportes de incidentes, que agrupan las quejas que presentan los usuarios con cuenta y las cargas CSV que hace el analista o especialista. Los datos de esta etapa son sintéticos y entran por la misma carga CSV.
- **Índice:** se recalcula automáticamente con el intervalo que el administrador define para cada fenómeno (acordado el 25/nov/2026). Los reportes antiguos pierden peso con el tiempo (suavizado por vida media).
- **Avisos:** los usuarios con cuenta que se suscriben reciben un correo cuando el índice de una colonia que siguen empeora según la regla del fenómeno, y consultan el historial de avisos en la página. Es el único canal fuera de la página (acordado el 9/nov/2026).
- **Cuentas y roles:** registro de cuentas; roles de usuario, analista y administrador. Enviar una queja requiere iniciar sesión (acordado el 25/nov/2026).
- **Denuncia formal:** cada fenómeno tiene un mensaje con la instancia a la que acudir y sus contactos, que se muestra al confirmar una queja.
- **Edición de colonias:** el administrador edita límites y población; cada cambio crea una versión nueva y se conservan las anteriores.
- **API pública:** cifras agregadas por colonia, para la web y futuros clientes.
- **Acceso:** público para la consulta del mapa. Interfaz en español e inglés.
- **Naturaleza de alerta temprana:** con datos sintéticos, la oportunidad y precisión de los avisos pueden ser limitadas. Esa limitación es de los datos y no cambia el objetivo del sistema.

**Exclusiones.** Quedan fuera la obtención automática de datos desde redes sociales (scraping), la desactivación de zonas por el administrador, los avisos por Telegram, WhatsApp, SMS u otros medios distintos del correo, la atención de emergencias, la actualización en tiempo real, las aplicaciones móviles y la carga de datos reales. También queda fuera un despliegue en producción: el sistema se publica en un servidor gratuito solo como entorno de demostración para la presentación final (ver 6.3).

**Alcance diferido.** Al aplicar las prioridades de 5.4, estas partes del SRS 3.1 quedaron marcadas como «Previsto» y no forman parte de la entrega del 11/dic: tendencia en el detalle de colonia (FR10), decidir por fenómeno si admite quejas (FR6, FR18), cifrado del correo y las preferencias (NFR9), origen del dato en cada cifra y aviso «Datos de prueba» (NFR11, NFR15), versiones anteriores de la función de ponderación (NFR12) y desactivación de cuentas con registro de los cambios de rol (FR14).

**Objetivos y cómo se determina su cumplimiento.**

| Objetivo | Cómo se verifica | Estado al 10/dic |
| --- | --- | --- |
| Entregar una versión estable el 11/dic/2026 | Despliegue accesible y aceptación del cliente según 6.4 | Versión estable en los repositorios, demostrada en el entorno `phenomena-atlas.duckdns.org`; aceptación en la demostración del 11/dic |
| Dos categorías de fenómenos funcionando (Agua con dos fenómenos) y configurables dinámicamente | Demostración y pruebas de aceptación | Cumplido (MTP, anexo B) |
| Avisos cuando un fenómeno empeora | Prueba de envío por correo y demostración | Cumplido; medido en segundos contra una meta de 15 minutos (MTP, anexo D) |
| Documentación de ingeniería de software completa y de calidad | Entrega de los documentos de 1.1.3 | SPMP, SRS, SDD, MTP y manuales entregados; informe final el 11/dic |

**Relación con otros proyectos.** Es un proyecto nuevo e independiente. Existen soluciones que mapean otros fenómenos (por ejemplo, niveles de inundación), pero ninguna con fenómenos configurables. La API queda expuesta a terceros y permitirá una futura aplicación móvil; esas extensiones no forman parte de este proyecto.

**Requisitos oficiales del producto.** El enunciado oficial de los requisitos es la Especificación de Requisitos de Software (SRS), versión 3.1 del 9/dic/2026.

#### 1.1.2 Supuestos y restricciones

| Tipo | Descripción | Estado al 10/dic |
| --- | --- | --- |
| Supuesto | Los datos iniciales son sintéticos y los genera el equipo con una herramienta fuera del producto | Se cumplió |
| Supuesto | Los límites geográficos de las colonias se podrán conseguir en un formato utilizable | Se cumplió: INEGI e IMEPLAN (ADR 0010). La licencia de IMEPLAN no está declarada (riesgo RD2 del SDD) |
| Supuesto | Cada integrante dedica entre 15 y 20 horas semanales al proyecto | Se cumplió en promedio (ver 5.2.3) |
| Supuesto | El equipo dispone de GitHub y de herramientas gratuitas durante todo el proyecto | Se cumplió |
| Restricción de calendario | Entrega final el 11/dic/2026. Hitos: SRS 6/nov, SDD 11/nov, MTP 25/nov | El MTP se emitió el 10/dic (ver 5.2.2) |
| Restricción de presupuesto | Sin presupuesto monetario: solo herramientas gratuitas y el tiempo del equipo | Se cumplió. Por eso el dominio de pago queda fuera |
| Restricción de recursos | Cuatro personas con otras obligaciones académicas y disponibilidad parcial | Sin cambios |
| Restricción de tecnología | API en NestJS, base de datos PostgreSQL con PostGIS, aplicación web en React con TypeScript (Next.js), contrato en TypeSpec | Se cumplió (ver 6.2) |
| Restricción de interfaces | La API sigue un contrato publicado en OpenAPI, generado desde TypeSpec, que la web consume | Se cumplió |
| Software a reutilizar | Bibliotecas y servicios de código abierto o gratuitos. Software del cliente a incorporar: ninguno | Sin cambios |

#### 1.1.3 Entregables del proyecto

Todos los entregables van al CINVESTAV en medio electrónico: los tres repositorios de GitHub de 6.3 y los documentos en `docs/software engineering/` del repositorio del sistema.

| Entregable | Fecha comprometida | Entrega real y versión vigente |
| --- | --- | --- |
| SPMP, Plan de gestión del proyecto de software | 4/nov/2026 | 4/nov (1.0); vigente 1.2 del 10/dic |
| SRS, Especificación de requisitos de software | 6/nov/2026 | 6/nov (1.0); vigente 3.1 del 9/dic |
| SDD, Descripción del diseño de software | 11/nov/2026 | 11/nov (1.0); vigente 3.0 del 9/dic |
| MTP, Plan de pruebas | 25/nov/2026 | 10/dic (1.0 y 1.1) |
| Software Phenomena Atlas (versión estable) y código fuente | 11/dic/2026 | Versión etiquetada el 11/dic en los tres repositorios; entorno de demostración en `phenomena-atlas.duckdns.org` |
| Manual de usuario y manual técnico | 11/dic/2026 | 9/dic |
| Documentación de la API | 11/dic/2026 | OpenAPI generado desde TypeSpec, publicado con el contrato |
| Informe final | 11/dic/2026 | 11/dic |

#### 1.1.4 Resumen del calendario y presupuesto

Desde el 4/nov se estimaron 353 horas-persona de trabajo hasta el 11/dic/2026. La estimación a posteriori del equipo es de 430 horas (ver 5.2.3). El periodo de cada actividad incluye el trabajo hecho desde el kickoff del 5/oct. El presupuesto monetario es cero.

| Actividad principal | Esfuerzo estimado (h) | Esfuerzo real estimado (h) | Periodo real |
| --- | --- | --- | --- |
| Gestión y seguimiento | 43 | 44 | 5/oct al 11/dic |
| Requisitos (SRS) | 18 | 40 | 5/oct al 9/dic |
| Diseño (SDD) | 22 | 44 | 5/oct al 9/dic |
| Implementación de la API | 104 | 92 | 26/oct al 9/dic |
| Implementación de la aplicación web | 52 | 64 | 26/oct al 9/dic |
| Despliegue y hosting | 20 | 14 | 26/oct al 10/dic |
| Pruebas y calidad | 70 | 76 | 26/oct al 11/dic |
| Documentación final | 24 | 56 | 23/nov al 11/dic |
| **Total** | **353** | **430** |  |

### 1.2 Evolución del SPMP

**Actualizaciones programadas.** El plan se revisa después de cada reunión con el cliente y en la revisión de cada sprint semanal.

**Actualizaciones no programadas.** Se hacen ante cualquier cambio de alcance, calendario, equipo o riesgo mayor.

**Difusión.** Cada nueva versión se publica en el repositorio del proyecto y el Project Manager la envía al contacto del cliente y al equipo.

**Gestión de la configuración.** El SPMP se versiona en GitHub. Todo cambio se hace por pull request revisado y aprobado por otro integrante, y cada versión aprobada se registra en el historial de cambios.

**Cambios ocurridos hasta esta versión.**

| Fecha | Evento | Efecto en el proyecto |
| --- | --- | --- |
| 5/oct/2026 | Reunión de inicio con el cliente | Visión inicial: mapa de calor de violencia de género, con alerta temprana y recolección de datos de redes sociales |
| 14/oct/2026 | Segunda reunión: análisis de requerimientos y viabilidad | Se agrega el fenómeno del agua contaminada. Se cancela el scraping. Se agregan las quejas de usuarios y el rol de analista o especialista. Se segmenta por colonias. Se acuerda que los fenómenos y la ponderación de su índice se puedan configurar dinámicamente |
| 26/oct/2026 | Inicio oficial del primer sprint | El trabajo se organiza en sprints semanales de lunes a viernes |
| 28/oct/2026 | Tercera reunión: validación de requerimientos | Se descarta la desactivación de zonas por el administrador. Se decide no mostrar zonas grises. Se define el recálculo diario del índice. Se acuerda que el fenómeno del agua tenga dos capas: calidad y disponibilidad |
| 9/nov/2026 | Retroalimentación del cliente sobre el SRS 1.0 (SRS 2.0) | Las colonias sin índice se muestran en gris con rayas. Se elimina la publicación en Telegram: el cliente no la solicitó y los avisos fuera de la página van solo por correo |
| 23/nov/2026 | Observación de que el SPMP no describía la metodología de desarrollo | Se amplía 6.1 con la descripción de la metodología ágil (versión 1.1) |
| 25/nov/2026 | Reunión con el cliente; empiezan las reuniones de lunes y miércoles (SRS 3.0) | Registro de cuentas; enviar quejas requiere iniciar sesión. Edición de colonias con versiones. El intervalo de recálculo lo define el administrador por fenómeno. Las reuniones con el cliente pasan a dos por semana |
| 28/nov/2026 | SDD 2.0 | El diseño se alinea con lo implementado y los ADR 0001 a 0017 |
| 30/nov al 4/dic/2026 | Reuniones de lunes y miércoles | Categorías de fenómenos (cada fenómeno es una capa). Cómputo del índice con pg-boss, suavizado e historial. Avisos solo cuando el índice empeora. Correo por SMTP de Gmail. Carga CSV de reportes sin aprobación. Mensaje de denuncia formal por fenómeno |
| 9/dic/2026 | SRS 3.1 y SDD 3.0 | Los documentos se ajustan a lo construido y marcan como «Previsto» el alcance diferido |
| 10/dic/2026 | MTP 1.0 y 1.1; entorno de demostración en `phenomena-atlas.duckdns.org` | Línea base de pruebas completa. Despliegue manual para mostrar en la presentación final, de forma interactiva, el proceso y todas las funcionalidades. Cierre del plan (versión 1.2) |

## 2. Referencias

Esta lista incluye los documentos y fuentes a los que remite este plan. Los documentos del proyecto están en el repositorio `QuetzalSoft/phenomena-atlas`.

| Documento | Número o identificador | Fecha | Autor u organización | Acceso |
| --- | --- | --- | --- | --- |
| IEEE Standard for Software Project Management Plans | IEEE Std 1058-1998 | 22/dic/1998 | IEEE, Software Engineering Standards Committee | `docs/software engineering/standars/` |
| IEEE Recommended Practice for Software Requirements Specifications | IEEE Std 830-1998 | 1998 | IEEE | Copia del equipo |
| IEEE Recommended Practice for Software Design Descriptions | IEEE Std 1016-1998 | 1998 | IEEE | Copia del equipo |
| IEEE Standard for Software and System Test Documentation | IEEE Std 829-2008 | 2008 | IEEE | `docs/software engineering/standars/` |
| IEEE Standard Classification for Software Anomalies | IEEE Std 1044-2009 | 2009 | IEEE | Citado por el MTP |
| IEEE Standard for Software Verification and Validation | IEEE Std 1012-2004 | 2004 | IEEE | Citado por el MTP |
| IEEE Standard Glossary of Software Engineering Terminology | IEEE Std 610.12-1990 | 1990 | IEEE | Copia del equipo |
| Web Content Accessibility Guidelines, nivel AA | WCAG 2.1 | 2018 | W3C | w3.org |
| Análisis de requerimientos y viabilidad (presentación) | Sin número | 14/oct/2026 | Dulce Navarro y equipo | Archivo del equipo |
| Validación de requerimientos | Sin número | 28/oct/2026 | Dulce Navarro y equipo | Archivo del equipo |
| SRS | SRS-PA, versión 3.1 | 9/dic/2026 | Dulce Navarro | `docs/software engineering/SRS Final.md` |
| SDD | SDD-PA, versión 3.0 | 9/dic/2026 | Edgar Torres | `docs/software engineering/SDD_v_3.md` |
| MTP | MTP-PA, versión 1.1 | 10/dic/2026 | Alejandro Labourdette | `docs/software engineering/Software Master Test Plan.md` |
| Manual de usuario | Sin número | 9/dic/2026 | Dulce Navarro | `docs/software engineering/Manual_de_Usuario.md` |
| Manual técnico | Sin número | 9/dic/2026 | Carolina Chi | `docs/software engineering/Manual_Tecnico_Phenomena_Atlas.md` |
| Decisiones de arquitectura | ADR 0001 a 0033 | 22/oct al 7/dic/2026 | Equipo | `docs/adr/` |
| Arquitectura del sistema y roles | `architecture.md`, `roles.md` | Continua | Equipo | `docs/` |
| Contrato de la API (TypeSpec) y OpenAPI generado | Paquete `@quetzalsoft/phenomena-atlas-contract` | Continua | Equipo | `contracts/` y GitHub Packages |

**Desviaciones de normas y políticas.** Este plan sigue el cumplimiento de formato de IEEE Std 1058-1998. No hay desviaciones respecto de normas o políticas referenciadas. Las omisiones de planes de apoyo se justifican en la cláusula 7.

## 3. Definiciones

Los términos de la primera parte siguen el sentido que les da IEEE Std 1058-1998, aplicado a este proyecto. Otros términos generales se encuentran en IEEE Std 610.12-1990. Los términos del dominio se detallan en el SRS 3.1 (1.4) y el SDD 3.0 (1.3).

| Término | Significado en este plan |
| --- | --- |
| Adquirente | Quien especifica los requisitos y recibe el producto: el CINVESTAV Unidad Guadalajara |
| Proveedor | Quien desarrolla los entregables: el equipo de desarrollo de Phenomena Atlas |
| Línea base | Producto de trabajo revisado y aceptado formalmente, que solo cambia por el control de configuración |
| Hito | Evento programado que mide el avance, como la entrega de un documento o del software |
| Acuerdo del proyecto | Conjunto de documentos que fijan las condiciones del proyecto. Aquí: el SRS vigente y las decisiones de las reuniones con el cliente |
| Entregable | Producto de trabajo que se entrega al adquirente |
| Proceso de apoyo | Conjunto de actividades que abarca todo el proyecto, como la gestión de la configuración o el aseguramiento de la calidad |
| Actividad de trabajo | Conjunto de tareas de duración fija dentro del calendario |
| Paquete de trabajo | Especificación del trabajo de una tarea: recursos, duración, productos y criterios de terminación |
| Producto de trabajo | Cualquier elemento tangible producido durante el desarrollo |
| Tarea de trabajo | Unidad más pequeña de trabajo con responsable |
| SPMP, SRS, SDD, MTP | Plan de gestión del proyecto, especificación de requisitos, descripción del diseño y plan de pruebas |
| ADR | Registro de decisión de arquitectura: documento corto con el contexto, la decisión y sus consecuencias (`docs/adr/`) |
| CINVESTAV, IPN | Centro de Investigación y de Estudios Avanzados y Instituto Politécnico Nacional |
| INEGI, IMEPLAN | Instituto Nacional de Estadística y Geografía e Instituto Metropolitano de Planeación del Área Metropolitana de Guadalajara, fuentes de los límites de las colonias |
| ZMG | Zona Metropolitana de Guadalajara. En este proyecto, Guadalajara, Zapopan, San Pedro Tlaquepaque y Tonalá |
| Colonia o región | Unidad urbana de segmentación del mapa; cada colonia tiene un color por fenómeno. El SDD la llama región |
| Partición | Conjunto versionado de todas las colonias. Cada edición crea una versión nueva |
| Categoría | Grupo de fenómenos, como Agua o Violencia de género |
| Fenómeno | Situación social o ambiental que el sistema monitorea. Cada fenómeno es una capa del mapa y pertenece a una categoría |
| Función de ponderación | Fórmula configurable de cada fenómeno que convierte sus reportes en el índice |
| Puntos de color | Valores del índice que separan el verde, el amarillo y el rojo de un fenómeno |
| Índice | Valor por colonia y fenómeno que determina su color. Se recalcula con el intervalo del fenómeno |
| Snapshot | Índice guardado en un momento dado; el historial y la barra temporal los recorren |
| Regla de aviso | Condición de cada fenómeno que decide cuándo el empeoramiento de una colonia genera un correo |
| Reporte de incidente | Registro asociado a una colonia y un fenómeno. Puede venir de una queja o de una carga CSV |
| Queja | Reporte que un usuario con cuenta registra sobre un fenómeno en su colonia |
| Carga CSV | Carga masiva de reportes que hace el analista o especialista desde un archivo |
| Denuncia formal | Mensaje de cada fenómeno con la instancia a la que acudir y sus contactos |
| Analista o especialista | Usuario con rol restringido que carga reportes |
| Dato sintético | Dato generado artificialmente para simular datos reales |
| Keycloak | Servidor de identidad que gestiona el inicio de sesión, el registro y los correos de cuenta |
| pg-boss | Biblioteca de trabajos en segundo plano sobre PostgreSQL que ejecuta el recálculo, el historial y los avisos |
| Metodología ágil | Enfoque de desarrollo iterativo e incremental que entrega software funcionando en ciclos cortos y se adapta a los cambios con retroalimentación frecuente del cliente. En este proyecto: Scrum con prácticas de XP (ver 6.1) |
| Scrum | Marco de trabajo ágil para gestionar el proyecto en sprints, con roles, eventos y artefactos definidos (ver 6.1.1) |
| XP (Extreme Programming) | Metodología ágil centrada en prácticas de ingeniería, como integración continua, revisión del código y pruebas primero |
| Product Owner | Rol de Scrum responsable de maximizar el valor del producto: mantiene y prioriza el product backlog y acepta el trabajo terminado |
| Scrum Master | Rol de Scrum responsable de que el equipo siga el proceso: facilita los eventos y elimina impedimentos |
| Product backlog | Lista ordenada por prioridad de todo el trabajo pendiente del producto |
| Sprint backlog | Elementos del product backlog que el equipo se compromete a terminar en un sprint |
| Incremento | Producto de trabajo terminado al cierre de un sprint, integrado y verificado |
| Definición de terminado | Criterios que debe cumplir un elemento del backlog para considerarse terminado (ver 6.1.1) |
| Retrospectiva | Reunión al cierre de cada sprint en la que el equipo evalúa su forma de trabajar y acuerda mejoras |
| TDD | Desarrollo guiado por pruebas: la prueba se escribe antes del código que la satisface |
| Sprint | Iteración de una semana, de lunes a viernes (ver 6.1.1) |
| CI | Integración continua |
| WBS | Desglose del trabajo en actividades |

## 4. Organización del proyecto

Esta cláusula identifica las interfaces del proyecto con entidades externas, describe su estructura interna y define los roles y responsabilidades.

### 4.1 Interfaces externas

| Entidad | Relación con el proyecto | Interacción |
| --- | --- | --- |
| Organización matriz del equipo | Quetzal Soft, organización a la que pertenece el equipo de desarrollo | Sin interacción de gestión durante el desarrollo |
| CINVESTAV Unidad Guadalajara (IPN), profesor-investigador Mario Siller | Adquirente y contacto principal. Recibe el proyecto | Reuniones aproximadamente cada dos semanas hasta el 25/nov; desde entonces, los lunes y miércoles |
| Estudiantes de maestría y doctorado del profesor | Interesados secundarios. Algunos con especialidad medioambiental, útil para el fenómeno del agua | Participan en las reuniones y aportan conocimiento del dominio |
| Población en general | Usuarios finales | Sin interacción directa con el equipo durante el desarrollo |
| Analistas y especialistas | Usuarios con rol restringido que cargan reportes | Se definen con el cliente |
| INEGI e IMEPLAN | Fuentes de los límites municipales y de las colonias | Descarga de datos abiertos al cargar las colonias (ADR 0010) |
| GitHub | Repositorios, CI, gestión de tareas y registro del paquete del contrato | Uso como cliente del servicio |
| Gmail (SMTP) | Envío de los correos de cuenta y de aviso (ADR 0027) | Uso como cliente del servicio |
| OpenFreeMap | Mapa base de teselas en desarrollo | Uso como cliente del servicio |
| Servidor con plan gratuito y DuckDNS | Hosting del entorno de demostración y dominio gratuito `phenomena-atlas.duckdns.org` | Uso como cliente del servicio |

Los proveedores de servicios técnicos no son subcontratistas (ver 7.7).

### 4.2 Estructura interna

El equipo tiene cuatro personas y no tiene niveles jerárquicos intermedios. Las decisiones se construyen en colectivo: cada integrante expone su visión del problema y de la solución, y entre todos se elige la mejor respuesta. Cada persona es responsable de un área y tiene la última palabra en los temas de esa área. Las decisiones que limitan el trabajo futuro se registran como ADR. La autoridad sobre el plan, el calendario y la relación con el cliente recae en el Project Manager.

**Interfaces con los procesos de apoyo.** El equipo ejecuta por sí mismo la gestión de la configuración, el aseguramiento de la calidad y la verificación y validación. No hay unidades de la organización externas al proyecto que presten esos procesos. La independencia se logra así: quien revisa un cambio es siempre otro integrante, y las pruebas formales están a cargo del especialista de pruebas, distinto de la especialista de implementación.

**Líneas de comunicación.** Siguen los eventos de Scrum descritos en 6.1.1: reunión diaria entre los cuatro integrantes, planificación, revisión y retrospectiva de cada sprint semanal, y reuniones con el cliente a través del Project Manager, que también actúa como Product Owner y Scrum Master.

### 4.3 Roles y responsabilidades

| Integrante | Rol | Responsabilidades |
| --- | --- | --- |
| Alejandro Labourdette | Project Manager, Product Owner, Scrum Master y especialista de pruebas | Planificación y seguimiento, comunicación con el cliente, priorización del product backlog, facilitación de los eventos de Scrum, SPMP, MTP, pruebas formales, verificación de la calidad, informe final |
| Carolina Chi | Especialista en implementación | Construcción del software, despliegue, gestión de la configuración, manual técnico y documentación de la API |
| Dulce Navarro | Especialista en requerimientos | Levantamiento y validación de requerimientos, SRS, manual de usuario |
| Edgar Torres | Especialista en diseño de software | Arquitectura y diseño, ADR, SDD |

Matriz de actividades y procesos de apoyo contra personas (R: responsable, P: participa).

| Actividad o proceso | Alejandro | Carolina | Dulce | Edgar |
| --- | --- | --- | --- | --- |
| Gestión y seguimiento | R | P | P | P |
| Requisitos | P | P | R | P |
| Diseño | P | P | P | R |
| Implementación de API y web | P | R | P | P |
| Despliegue y hosting | P | R | P | P |
| Pruebas y calidad | R | P | P | P |
| Documentación final | R (informe) | R (técnica y API) | R (usuario) | P |
| Gestión de la configuración | P | R | P | P |
| Aseguramiento de la calidad | R | P | P | P |

La revisión por pares la hacen los cuatro.

## 5. Planes del proceso gerencial

Esta cláusula especifica los procesos de gestión del proyecto: arranque, plan de trabajo, plan de control, gestión de riesgos y cierre. Es coherente con el alcance de 1.1.1. Cada subcláusula indica lo planificado y, donde aplica, lo que ocurrió.

### 5.1 Plan de arranque

#### 5.1.1 Plan de estimación

**Costo y calendario.** El esfuerzo estimado al 4/nov fue de 353 horas-persona y el costo monetario es cero. El proyecto empezó con el kickoff del 5/oct/2026 y termina el 11/dic/2026 (ver 5.2). La estimación a posteriori es de 430 horas, un 21.8 % más (ver 5.2.3).

**Métodos.** Estimación por juicio del equipo para cada paquete de trabajo, apoyada en analogía con el avance de los primeros sprints. El proyecto no tenía historial local, y por eso el nivel de confianza era bajo a medio. Las incertidumbres mayores estaban en el despliegue, los canales de notificación y la fuente de los límites de colonias. Las dos últimas se resolvieron en noviembre; el despliegue se resolvió el 10/dic con un plan gratuito.

**Reestimación.** Se reestimó el esfuerzo restante en la revisión de cada sprint semanal y ante cada cambio de alcance. El registro de horas por tarea no se llevó de forma sistemática en GitHub Projects; las horas reales de 5.2.3 son una estimación a posteriori del equipo (ver 7.8).

#### 5.1.2 Plan de personal

| Aspecto | Descripción |
| --- | --- |
| Personas | 4 integrantes, de 15 a 20 h semanales cada uno: 60 a 80 h por semana en total |
| Nivel de habilidad | Estudiantes de maestría con formación en ingeniería de software. Experiencia limitada en desarrollo y despliegue |
| Fases y duración | Requisitos y diseño (del 5/oct al 9/dic, con versiones sucesivas), implementación (del 26/oct al 9/dic), pruebas y estabilización (del 26/nov al 11/dic) |
| Fuente del personal | Los propios integrantes del equipo. No hubo contrataciones ni transferencias |
| Roles | Los de 4.3, sin cambios durante el proyecto |

#### 5.1.3 Plan de adquisición de recursos

| Recurso | Responsable | Plan | Resultado |
| --- | --- | --- | --- |
| Hosting con plan gratuito o académico | Carolina Chi | Elegir antes del 13/nov | No se contrató hosting de producción: ninguna opción gratuita cubría PostgreSQL con PostGIS, Keycloak y procesos continuos con garantías (R2). Para la presentación final se usó un servidor con plan gratuito limitado y dominio DuckDNS, desde el 10/dic |
| Servicio de mapas | Carolina Chi | Elegir antes del 13/nov | MapLibre GL JS (ADR 0007, 9/nov). Mapa base OpenFreeMap en desarrollo; el proveedor de producción sigue abierto (SDD, D3) |
| Proveedor de correo electrónico | Carolina Chi | Elegir antes del 20/nov | SMTP de Gmail en despliegue y Mailpit en local (ADR 0027, 30/nov) |
| Bot y grupos de Telegram | Carolina Chi | Antes del 20/nov | Cancelado el 9/nov: Telegram salió del alcance |
| Límites geográficos de colonias | Edgar Torres | Antes del 9/nov | INEGI e IMEPLAN (ADR 0010, 11/nov) |
| Servidor de identidad | Carolina Chi | No previsto en la versión 1.0 | Keycloak en contenedor (ADR 0008, 11/nov) |
| Equipo de cómputo | Cada integrante | Ya disponible | Equipos personales |

Contratos de servicio, transporte, instalaciones y servicios administrativos no aplican: el trabajo es remoto y sin presupuesto. Los acuerdos de adquisición se registran como ADR.

#### 5.1.4 Plan de formación del personal

Todos los integrantes aprendieron tecnologías nuevas durante los sprints. La formación cubrió habilidades técnicas y de gestión.

| Tema | Quiénes | Método | Criterio de entrada | Criterio de salida | Resultado |
| --- | --- | --- | --- | --- | --- |
| NestJS, TypeSpec y desarrollo de contrato primero | Los 4 | Autoestudio y tutoría entre pares | Conocimiento básico de desarrollo web | Un endpoint implementado y revisado por otro integrante | Cumplido |
| PostgreSQL con PostGIS y Kysely | Carolina, Edgar | Autoestudio y prototipo | Conocimiento de bases de datos | Consulta de colonias funcionando | Cumplido |
| Next.js, React y MapLibre GL JS | Carolina, Edgar | Autoestudio y prototipo | Conocimiento de JavaScript | Mapa con colonias coloreadas | Cumplido |
| Keycloak y pg-boss | Carolina, Alejandro | Autoestudio y tutoría entre pares | Conocimiento de NestJS | Inicio de sesión y recálculo funcionando | Cumplido |
| Despliegue y DevOps | Carolina, Alejandro | Autoestudio y despliegue de prueba | Ninguno | Despliegue accesible | Cumplido el 10/dic, con un despliegue manual de demostración |
| Herramientas de prueba (Vitest, Playwright, Schemathesis, Testcontainers) | Alejandro, Carolina, Dulce | Autoestudio y tutoría entre pares | Conocimiento de pruebas de software | Una prueba de cada tipo en CI | Cumplido |

### 5.2 Plan de trabajo

#### 5.2.1 Actividades de trabajo

El trabajo se descompone en ocho paquetes y sus subpaquetes. El nivel de detalle es mayor en las partes con más incertidumbre, como el despliegue y las notificaciones.

| ID | Paquete | Esfuerzo estimado (h) | Producto principal |
| --- | --- | --- | --- |
| WP1 | Gestión y seguimiento | 43 | SPMP, informes de sprint, informe final |
| WP2 | Requisitos | 18 | SRS validado |
| WP3 | Diseño | 22 | SDD con modelos UML y ADR |
| WP4 | Implementación de la API | 104 | API desplegable con contrato TypeSpec |
| WP5 | Implementación de la aplicación web | 52 | Aplicación web que consume la API |
| WP6 | Despliegue y hosting | 20 | Sistema accesible en el hosting elegido |
| WP7 | Pruebas y calidad | 70 | MTP, resultados de pruebas, defectos corregidos |
| WP8 | Documentación final | 24 | Manuales y documentación de la API |

| ID | Subpaquete | Esfuerzo (h) | Predecesores | Criterio de terminación | Estado al 10/dic |
| --- | --- | --- | --- | --- | --- |
| 1.1 | SPMP | 10 | Ninguno | Aprobado y entregado el 4/nov | Terminado; versión de cierre 1.2 |
| 1.2 | Seguimiento de sprints y reuniones con el cliente | 25 | Ninguno | Revisión semanal registrada | Terminado |
| 1.3 | Informe final | 8 | 7.3 | Entregado el 11/dic | Para el 11/dic |
| 2.1 | SRS | 14 | Análisis validado | Entregado el 6/nov | Terminado; vigente 3.1 |
| 2.2 | Validación continua de requisitos | 4 | 2.1 | Cambios aceptados por el cliente | Terminado |
| 3.1 | SDD | 22 | 2.1 | Entregado el 11/nov | Terminado; vigente 3.0 |
| 4.1 | Autenticación y roles | 12 | Ninguno | Roles de usuario, analista y administrador funcionando | Terminado (Keycloak) |
| 4.2 | Colonias y datos geográficos | 10 | Fuente de límites | Colonias cargadas en PostGIS | Terminado, con edición por versiones |
| 4.3 | Fenómenos configurables | 18 | 4.1 | Alta de fenómenos y configuración de sus características y su ponderación desde la API | Terminado, con categorías |
| 4.4 | Quejas y carga de reportes | 14 | 4.1, 4.2, 4.3 | Registro asociado a colonia y fenómeno | Terminado (quejas y carga CSV) |
| 4.5 | Cálculo periódico del índice | 20 | 4.4 | Recálculo automático con ponderación por antigüedad | Terminado, con suavizado e historial |
| 4.6 | Suscripciones y avisos | 20 | 4.3, 4.5 | Aviso enviado por correo | Terminado |
| 4.7 | Datos sintéticos | 10 | 4.2, 4.3 | Datos cargados para los dos fenómenos | Terminado, por carga CSV |
| 5.1 | Mapa por fenómeno | 22 | 4.2 | Colonias delimitadas y coloreadas por índice | Terminado, con barra temporal |
| 5.2 | Formulario de queja y carga de reportes | 14 | 4.4 | Flujos completos en la interfaz | Terminado |
| 5.3 | Configuración de fenómenos | 10 | 4.3 | Pantallas funcionando | Terminado |
| 5.4 | Suscripción a fenómenos | 6 | 4.6 | Pantallas funcionando | Terminado |
| 6.1 | Elegir hosting y despliegue de prueba | 8 | Ninguno | Despliegue accesible | Terminado el 10/dic como entorno de demostración, desplegado a mano |
| 6.2 | Pipeline de despliegue desde GitHub | 12 | 6.1 | Despliegue automático desde la rama principal | No terminado: el entorno de demostración se desplegó a mano. Queda como trabajo futuro (8) |
| 7.1 | MTP | 12 | 3.1 | Entregado el 25/nov | Terminado el 10/dic |
| 7.2 | Pruebas unitarias y de contrato continuas | 20 | Ninguno | Bloqueantes en CI | Terminado |
| 7.3 | Pruebas formales | 18 | 7.1, congelamiento | Resultados registrados | Terminado (MTP, anexos B a D) |
| 7.4 | Corrección de defectos | 20 | 7.3 | Sin defectos críticos abiertos | Terminado: 9 anomalías corregidas, ninguna abierta |
| 8.1 | Manual de usuario | 10 | 5.2 | Entregado el 11/dic | Terminado el 9/dic |
| 8.2 | Manual técnico | 10 | 6.2 | Entregado el 11/dic | Terminado el 9/dic; no cubre la instalación en producción |
| 8.3 | Documentación de la API | 4 | 4.6 | Generada y revisada | Terminado |

Cada subpaquete se especificó como una tarea de GitHub Projects con responsable, sprint, prioridad y criterios de aceptación. Esa tarea funciona como su paquete de trabajo.

#### 5.2.2 Asignación de calendario

Los sprints van de lunes a viernes. Antes del primer sprint, desde el kickoff del 5/oct, el equipo hizo el análisis de requerimientos y su viabilidad (presentado el 14/oct) y creó los repositorios. El primer sprint oficial empezó el 26/oct/2026.

**Figura. Cronograma del proyecto.**

```mermaid
gantt
  dateFormat YYYY-MM-DD
  axisFormat %d/%m
  section Gestión
  WP1 Gestión y seguimiento      :2026-10-05, 2026-12-11
  section Ingeniería
  WP2 Requisitos (SRS 1.0 a 3.1) :2026-10-05, 2026-12-09
  WP3 Diseño (SDD 1.0 a 3.0)     :2026-10-05, 2026-12-09
  WP4 API                        :2026-10-26, 2026-12-09
  WP5 Web                        :2026-10-26, 2026-12-09
  WP6 Despliegue                 :2026-10-26, 2026-12-10
  WP7 Pruebas y calidad          :2026-10-26, 2026-12-11
  WP8 Documentación final        :2026-11-23, 2026-12-11
  section Hitos
  SPMP                           :milestone, 2026-11-04, 0d
  SRS                            :milestone, 2026-11-06, 0d
  SDD                            :milestone, 2026-11-11, 0d
  MTP                            :milestone, 2026-12-10, 0d
  Entrega final                  :milestone, 2026-12-11, 0d
```

| Sprint | Fechas | Objetivos planificados | Resultado | Hitos |
| --- | --- | --- | --- | --- |
| 1 | 26 al 30 de oct | Validar requisitos, activar la CI del contrato, arrancar la implementación | Requisitos validados (28/oct). Polirrepositorio, contrato primero y check de contrato en CI (ADR 0001 a 0004) | Ninguno |
| 2 | 2 al 6 de nov | Entregar SPMP y SRS. Roles, mapa por colonias, fenómenos y notificaciones. Decidir el hosting | SPMP y SRS 1.0 entregados. Ramas `main` y `develop` y arquitectura de la API (ADR 0005 y 0006). El hosting no se decidió | SPMP 4/nov, SRS 6/nov |
| 3 | 9 al 13 de nov | Entregar el SDD. Despliegue de prueba. Quejas y eventos. Datos sintéticos | SDD 1.0 entregado. SRS 2.0 (gris con rayas, sin Telegram). Next.js y MapLibre, Keycloak, roles y colonias (ADR 0007 a 0011). Sin despliegue de prueba | SDD 11/nov |
| 4 | 16 al 20 de nov | Índice diario. Formularios de queja y panel de analistas. Suscripciones | Fenómenos configurables, reportes de incidentes y edición de la cuenta (ADR 0012 a 0014) | Ninguno |
| 5 | 23 al 27 de nov | Entregar el MTP. Integrar todo. Congelar funcionalidades. Empezar los manuales | SRS 3.0. Intervalo de recálculo y cómputo del índice (ADR 0015 a 0017), categorías (ADR 0019 y 0020). SDD 2.0 (28/nov). El MTP y el congelamiento se pospusieron | MTP no entregado |
| 6 | 30 de nov al 4 de dic | Pruebas formales, correcciones y despliegue final | Sprint de mayor volumen. pg-boss, suavizado, puntos de color, historial, idioma, correo por SMTP, avisos, carga CSV y denuncia formal (ADR 0018, 0021 a 0025, 0027 a 0032) | Ninguno |
| 7 | 7 al 11 de dic | Estabilizar, cerrar la documentación y entregar | ADR 0033. Manuales, SRS 3.1 y SDD 3.0 (9/dic). Línea base de pruebas y MTP 1.0 y 1.1 (10/dic). Despliegue manual de demostración en `phenomena-atlas.duckdns.org` (10/dic) | Entrega final 11/dic |

**Desviaciones del calendario.**

- **Congelamiento de funcionalidades.** El congelamiento propuesto para el 27/nov no se aplicó. Las reuniones de lunes y miércoles con el cliente, desde el 25/nov, produjeron cambios aceptados (categorías, avisos solo por empeoramiento, carga CSV, denuncia formal) y el sprint 6 concentró la mayor parte de la implementación. Para compensar, las pruebas se escribieron con cada cambio (6.1.1, XP) y las pruebas formales se completaron el 9 y 10/dic.
- **MTP.** Se emitió el 10/dic en lugar del 25/nov, con la línea base de pruebas completa y medida (MTP 2.3.3).
- **Hosting.** Debía elegirse antes del 13/nov y quedó en funcionamiento el 10/dic (R2).

Los hitos se evaluaron con indicadores objetivos: documento entregado, funcionalidad demostrada al cliente, pruebas en verde en CI.

#### 5.2.3 Asignación de recursos

Horas por persona y paquete. La tabla planificada es la del 4/nov; la tabla real es una estimación a posteriori del equipo (ver 5.1.1).

**Planificado.**

| Paquete | Alejandro | Carolina | Dulce | Edgar | Total |
| --- | --- | --- | --- | --- | --- |
| WP1 Gestión | 43 | 0 | 0 | 0 | 43 |
| WP2 Requisitos | 0 | 0 | 18 | 0 | 18 |
| WP3 Diseño | 0 | 0 | 0 | 22 | 22 |
| WP4 API | 12 | 40 | 24 | 28 | 104 |
| WP5 Web | 8 | 20 | 10 | 14 | 52 |
| WP6 Despliegue | 6 | 14 | 0 | 0 | 20 |
| WP7 Pruebas | 30 | 10 | 15 | 15 | 70 |
| WP8 Documentación | 0 | 14 | 10 | 0 | 24 |
| **Total** | **99** | **98** | **77** | **79** | **353** |

**Real (estimación a posteriori).**

| Paquete | Alejandro | Carolina | Dulce | Edgar | Total |
| --- | --- | --- | --- | --- | --- |
| WP1 Gestión | 20 | 8 | 8 | 8 | 44 |
| WP2 Requisitos | 2 | 4 | 30 | 4 | 40 |
| WP3 Diseño | 2 | 6 | 4 | 32 | 44 |
| WP4 API | 28 | 26 | 16 | 22 | 92 |
| WP5 Web | 16 | 16 | 14 | 18 | 64 |
| WP6 Despliegue | 4 | 6 | 0 | 4 | 14 |
| WP7 Pruebas | 28 | 18 | 16 | 14 | 76 |
| WP8 Documentación | 12 | 20 | 18 | 6 | 56 |
| **Total** | **112** | **104** | **106** | **108** | **430** |

La capacidad de cada persona entre el 4/nov y el 11/dic era de 84 a 112 horas (de 15 a 20 h semanales durante 5,6 semanas). Todas las cargas reales quedaron dentro de ese rango y por encima de 100 horas; la de Alejandro, en el límite superior. Alejandro y Carolina compartieron por igual la mayor parte del desarrollo (48 horas cada uno de las 170 de WP4, WP5 y WP6). Alejandro concentró además las pruebas, como responsable del MTP, y la documentación del proyecto (versiones 1.1 y 1.2 del SPMP e informe final). Para equilibrar su carga, dedicó a la gestión menos horas que las planificadas, y Carolina, Dulce y Edgar participaron en el seguimiento de los sprints. Requisitos, diseño y documentación crecieron porque el SRS tuvo cuatro versiones y el SDD tres, y porque las decisiones se documentaron en 33 ADR. Pruebas creció por las suites que se completaron para la línea base del MTP. La implementación quedó por debajo de lo estimado porque parte de su esfuerzo, las pruebas escritas junto con cada cambio, se registró en WP7.

Otros recursos por actividad: GitHub y GitHub Projects (todas), NestJS, PostgreSQL con PostGIS, Keycloak, pg-boss y TypeSpec (WP4), Next.js y MapLibre GL JS (WP5), servidor con plan gratuito y DuckDNS (WP6), herramientas de prueba y CI (WP7).

#### 5.2.4 Asignación de presupuesto

No hay presupuesto monetario. El costo del proyecto es el esfuerzo del equipo.

| Tipo de recurso | Esfuerzo o costo |
| --- | --- |
| Personal | 353 h-persona estimadas; 430 h-persona reales estimadas, sin costo monetario |
| Viajes | 0. Las reuniones y el trabajo son remotos o en las instalaciones del CINVESTAV |
| Cómputo y hosting | 0. Equipos personales, servidor con plan gratuito y dominio DuckDNS |
| Herramientas de software | 0. Herramientas gratuitas o de código abierto |
| Correo | 0. Cuenta de Gmail |
| Pruebas y simulación | 0 |
| Apoyo administrativo | 0 |

La capacidad total era de 336 a 448 horas. Las 430 horas reales caben en ella. Un dominio de pago para producción no tiene presupuesto y queda fuera del alcance (1.1.1).

### 5.3 Plan de control

Los elementos de este plan son coherentes con las políticas del proyecto y con las fechas comprometidas con el cliente.

#### 5.3.1 Plan de control de requisitos

- **Medición e informe de cambios:** cada cambio de requisito se registra como una solicitud en GitHub Projects y se presenta en la siguiente reunión con el cliente. Los cambios de alcance se anotan también en 1.2 y en el historial del SRS.
- **Evaluación de impacto:** la especialista en requerimientos y el Project Manager evalúan el efecto sobre el alcance, la calidad, el calendario, el esfuerzo y los riesgos antes de aceptarlo. Los cambios con efecto en la arquitectura se registran además como ADR.
- **Control de cambios:** un comité formado por el equipo y el contacto del cliente aprueba los cambios de alcance. Los cambios de contrato de la API pasan además por el control de compatibilidad (oasdiff) en CI.
- **Técnicas:** trazabilidad entre requisitos, diseño y pruebas (SDD 7, MTP anexo A), prototipos y revisiones con el cliente.
- **Resultado:** el SRS tuvo tres revisiones después de la línea base (9/nov, 25/nov y 9/dic). Lo que no cupo en el calendario se declaró como alcance diferido (1.1.1).

#### 5.3.2 Plan de control del calendario

El progreso se mide en los hitos mayores (documentos y software) y en los menores (cierre de cada sprint). El Project Manager compara lo planificado con lo hecho en la revisión semanal, con datos de GitHub Projects. Si el avance no cumple lo planificado, el equipo decide una acción correctiva: reasignar tareas, simplificar alcance según las prioridades de 5.4, o renegociar con el cliente. Los hitos se juzgan por criterios objetivos de producto terminado.

**Acciones correctivas aplicadas.** Se pospuso el MTP para emitirlo con evidencia completa; se difirió el alcance marcado «Previsto» en el SRS 3.1; se sustituyó el despliegue en producción por un entorno de demostración desplegado a mano, y se pospuso la automatización del despliegue (subpaquete 6.2).

#### 5.3.3 Plan de control del presupuesto

Como el costo es esfuerzo, se controla en horas. El Project Manager compara cada semana el avance con lo planificado, con un seguimiento simplificado de valor ganado: horas planificadas de las tareas terminadas frente a horas planificadas a la fecha. El umbral de acción es una desviación del 10 %.

**Resultado.** La desviación final estimada es de 21.8 % (430 h frente a 353 h), por encima del umbral. Las acciones correctivas fueron las de 5.3.2. El registro de horas gastadas por tarea no se llevó de forma sistemática (ver 7.8).

#### 5.3.4 Plan de control de la calidad

La calidad de los procesos y productos se controla con revisión por pares obligatoria, integración continua que verifica el contrato, los tipos, el linter y las pruebas automáticas, revisiones de sprint y revisiones con el cliente. Los detalles están en 7.2 y 7.4.

**Resultado al 10/dic (MTP, anexos B a D).** 954 casos de prueba en 102 archivos, todos en verde. Cobertura de la API de 98.05 % en sentencias y de la web de 92.24 % en sus módulos de lógica. Nueve anomalías encontradas en la línea base, todas corregidas con prueba de regresión. Cero violaciones de accesibilidad (WCAG 2.1 AA) en 14 páginas. Tiempo de carga del mapa con 4G de 2.5 s, dentro de la meta de 3 s.

#### 5.3.5 Plan de informes

| Mecanismo | Frecuencia | Destino |
| --- | --- | --- |
| Reunión diaria | Diaria | Equipo |
| Revisión de sprint con estado de avance, horas y riesgos | Semanal | Equipo |
| Reunión de avance y validación con el CINVESTAV | Aproximadamente cada dos semanas hasta el 25/nov; lunes y miércoles desde el 25/nov | Cliente |
| Tablero de GitHub Projects | Continuo | Equipo y cliente |
| Informe maestro de pruebas (MTP 2.4) | 11/dic/2026 | Cliente |
| Informe final | 11/dic/2026 | Cliente |

#### 5.3.6 Plan de recolección de métricas

| Métrica | Frecuencia | Validación y uso | Aplicación |
| --- | --- | --- | --- |
| Horas por tarea y por paquete | Semanal | Control del presupuesto y reestimación | Parcial: estimación a posteriori (5.2.3) |
| Tareas terminadas por sprint | Semanal | Control del calendario | Aplicada |
| Defectos abiertos y cerrados por criticidad | Semanal | Calidad y resolución de problemas | Aplicada (MTP 2.3.1) |
| Cobertura de pruebas | Cada pull request | Calidad | Aplicada desde el 10/dic, con umbrales en CI |
| Tiempo de revisión de cada pull request | Semanal | Mejora del proceso | No aplicada |
| Fallas de CI por incompatibilidad de contrato | Semanal | Calidad del contrato | Aplicada |
| Cambios de requisitos solicitados | Por reunión con el cliente | Control de requisitos | Aplicada (historial del SRS) |

Los datos salen de GitHub y GitHub Projects. El Project Manager los valida, los analiza y los incluye en la revisión de sprint.

### 5.4 Plan de gestión de riesgos

**Proceso.** Los riesgos se identifican, analizan y priorizan en la revisión de cada sprint. Cada riesgo tiene responsable, mitigación y contingencia. Se vigila el cambio de su nivel y se registra la respuesta. El Project Manager comunica el estado de los riesgos al cliente en las reuniones. Como no hay subcontratistas, la comunicación entre adquirente y proveedor es directa. Los valores de probabilidad e impacto son estimaciones del equipo. Los riesgos de diseño RD1 a RD12 están en el SDD 3.0, sección 8.3, y se suman a esta lista.

**Prioridades si el tiempo aprieta.** Son innegociables: la fecha, una versión estable, los fenómenos configurables, los avisos y la calidad de la documentación. Se simplifica primero el número de canales de aviso, el refinamiento visual y las funciones adicionales. Estas prioridades se aplicaron: un solo canal de aviso (correo) y el alcance diferido de 1.1.1.

| ID | Riesgo | Categoría | Prob. | Impacto | Mitigación | Contingencia | Estado al 10/dic |
| --- | --- | --- | --- | --- | --- | --- | --- |
| R1 | **Falsos negativos por falta de reportes.** El índice depende de los reportes registrados. Si la población no conoce la plataforma, el mapa pinta de verde colonias que sí tienen problemas | Relación adquirente-proveedor, aceptación | Alta | Alto | Aclarar en la interfaz que el color refleja los reportes recibidos. Promover la participación de especialistas | Volver a proponer una indicación de sin datos | Mitigado: el cliente aceptó mostrar en gris con rayas las colonias sin índice (9/nov). El SRS excluye garantizar que una colonia en verde sea segura |
| R2 | **Falta de experiencia en despliegue y DevOps.** Se desconoce hasta dónde llegan los planes gratuitos | Entornos de desarrollo y destino | Alta | Alto | Elegir hosting antes del 13/nov. Despliegue de prueba temprano. Automatizar desde GitHub | Hosting alternativo o ejecución local con instrucciones | Materializado: no hay despliegue en producción. Se aplicó una variante de la contingencia: despliegue manual el 10/dic en un plan gratuito limitado, solo para la presentación final |
| R3 | **Equipo nuevo sin prácticas consolidadas** | Personal | Media | Alto | Daily, revisión por pares, sprints semanales, responsabilidades claras, ADR | El Project Manager replantea responsabilidades | Cerrado: el proceso de 6.1 se sostuvo hasta la entrega |
| R4 | **Aprendizaje de tecnologías desde cero** | Tecnología | Alta | Medio | Tiempo de aprendizaje en cada sprint, prototipos pequeños y conocimiento compartido | Simplificar la solución técnica | Cerrado (5.1.4) |
| R5 | **Tiempo limitado** de unas cinco semanas, con otras obligaciones | Calendario y presupuesto | Alta | Alto | Priorizar y planificar solo lo que cabe en cada sprint | Reducir alcance de menor prioridad | Materializado: se aplicó la contingencia (alcance diferido, 1.1.1) |
| R6 | **Datos sintéticos poco realistas** | Tecnología, aceptación | Media | Medio | Diseñarlos con estudiantes de perfil medioambiental y documentar su generación | Declarar la limitación al cliente | Abierto: la limitación se declara en el SRS 1.3 y en la entrega |
| R7 | **Servicio de mapas sin definir** o con límites en su plan gratuito | Tecnología | Media | Medio | Evaluar opciones gratuitas de código abierto | Cambiar de proveedor. La URL del estilo es configurable | Parcial: MapLibre elegido; mapa base OpenFreeMap sin acuerdo de servicio (SDD, D3). Con teselas reales, el margen de 0.5 s del NFR5 puede no alcanzar |
| R8 | **Obtención de los límites de las colonias** | Tecnología | Media | Alto | Buscar fuentes oficiales o abiertas | Fuente alternativa o simplificar polígonos | Cerrado: INEGI e IMEPLAN (ADR 0010). Riesgo residual de licencia (RD2) |
| R9 | **Cambios de requisitos** | Contractual, relación con el adquirente | Media | Medio | Validar con el cliente en cada reunión. Actualizar el SPMP | Renegociar el alcance | Materializado: cambios el 9/nov, 25/nov y entre el 30/nov y el 4/dic. Impidió el congelamiento del 27/nov |
| R10 | **Indisponibilidad de un integrante** | Personal | Media | Alto | Revisión por pares y decisiones documentadas en ADR | Reasignar tareas | Cerrado: no ocurrió |
| R11 | **Canales de notificación con costos o límites** en planes gratuitos | Tecnología | Media | Medio | Probar cada canal pronto y mantener los módulos desacoplados | Entregar con un solo canal | Cerrado con la contingencia: solo correo, por SMTP de Gmail. Riesgo residual: el límite diario de envío de Gmail |
| R12 | **Tamaño y complejidad del producto** respecto del equipo y el tiempo | Tamaño y complejidad | Media | Alto | Contrato primero y tareas pequeñas integradas con frecuencia | Reducir alcance según prioridades | Materializado: el sprint 6 concentró la mayor parte de la implementación. Se aplicó la contingencia |
| R13 | **Hosting gratuito limitado y dominio gratuito.** El servidor puede quedarse sin recursos o suspenderse, y el dominio DuckDNS no da garantías de servicio | Entornos de destino | Media | Alto | Probar el entorno de demostración antes de la presentación. Manual técnico para levantarlo en local | Demostrar en un entorno local | Abierto hasta la presentación del 11/dic |
| R14 | **Operación de Keycloak** por el equipo: actualizaciones, respaldos y memoria | Tecnología | Media | Medio | Contenedor y base propios (SDD, RD1) | Proveedor OIDC administrado | Abierto; pasa al CINVESTAV con la entrega |

### 5.5 Plan de cierre del proyecto

- **Reasignación del personal:** al entregar el 11/dic/2026 los integrantes vuelven a sus actividades académicas. No hay reasignación a otros proyectos ni mantenimiento previsto (ver 8).
- **Archivo de materiales:** se etiqueta la versión entregada en los tres repositorios, y los documentos, el contrato, los ADR y la herramienta de datos sintéticos quedan en los repositorios entregados al CINVESTAV.
- **Aceptación:** demostración y aceptación del cliente el 11/dic según 6.4, con el informe maestro de pruebas del MTP.
- **Revisión posterior al proyecto:** retrospectiva final del equipo el 11/dic, después de la entrega. Sus conclusiones se incluyen en el informe final.
- **Informe final:** el Project Manager lo entrega el 11/dic, con las lecciones aprendidas (7.8), el análisis de objetivos logrados frente a 1.1.1 y el trabajo futuro recomendado (8).

## 6. Planes del proceso técnico

Esta cláusula especifica el modelo de proceso, los métodos, herramientas y técnicas, la infraestructura y la aceptación del producto.

### 6.1 Modelo de proceso

El proyecto usa una **metodología ágil** con un ciclo de vida iterativo e incremental. Scrum es el marco de gestión del trabajo y Extreme Programming (XP) aporta las prácticas de ingeniería. A ambos se suma el enfoque de contrato primero para la API.

**Justificación.** Se eligió una metodología ágil porque:

- Los requisitos cambiaron de forma importante en las reuniones del 14/oct y del 28/oct (ver 1.2), y se esperaba que siguieran ajustándose con la retroalimentación del cliente. Así ocurrió: el SRS tuvo cuatro versiones.
- El cliente revisa el avance con frecuencia, lo que permite validar incrementos funcionando en lugar de documentos aislados.
- El equipo es pequeño (cuatro personas), con dedicación parcial y una fecha de entrega fija, por lo que conviene planificar en ciclos cortos y ajustar el alcance según la prioridad (ver 5.4).
- El equipo aprende tecnologías nuevas (R4), y los ciclos cortos permiten detectar pronto los problemas técnicos.

#### 6.1.1 Metodología ágil

**Roles de Scrum.**

| Rol | Quién | Responsabilidades |
| --- | --- | --- |
| Product Owner | Alejandro Labourdette | Mantiene y prioriza el product backlog. Traduce los acuerdos con el cliente y los requisitos del SRS en elementos del backlog con criterios de aceptación. Acepta o rechaza el trabajo terminado en la revisión del sprint |
| Scrum Master | Alejandro Labourdette | Facilita los eventos de Scrum, elimina impedimentos y vigila que el equipo siga el proceso y la definición de terminado |
| Equipo de desarrollo | Los cuatro integrantes | Se autoorganiza para entregar el incremento de cada sprint. Cada integrante conserva la autoridad de su área según 4.2 y 4.3 |
| Interesados | CINVESTAV (Mario Siller y sus estudiantes) | Validan los incrementos y los cambios de alcance en las reuniones con el cliente |

**Adaptación de los roles.** Por el tamaño del equipo, una misma persona asume los roles de Product Owner y Scrum Master, además de Project Manager. Para equilibrar esa concentración, las prioridades del backlog se revisan con todo el equipo en cada revisión de sprint y se validan con el cliente en cada reunión con el CINVESTAV.

**Eventos de Scrum.**

| Evento | Cuándo | Duración aproximada | Propósito |
| --- | --- | --- | --- |
| Sprint | Una semana, de lunes a viernes | 5 días | Contenedor de los demás eventos. Al terminar produce un incremento integrado y verificado |
| Planificación del sprint | Lunes, al inicio del sprint | 1 hora | El equipo elige del product backlog los elementos que caben en el sprint, los estima en horas y forma el sprint backlog |
| Reunión diaria | Cada día del sprint | 15 minutos | Cada integrante comparte qué hizo, qué hará y qué le impide avanzar |
| Revisión del sprint | Viernes, al cierre del sprint | 1 hora | Se revisa lo terminado frente a lo planificado, el esfuerzo y los riesgos (ver 5.3.5). El Product Owner acepta el trabajo terminado y reordena el backlog |
| Retrospectiva | Viernes, después de la revisión | 30 minutos | El equipo evalúa su forma de trabajar y acuerda acciones de mejora para el sprint siguiente (ver 7.8) |
| Reunión con el cliente | Aproximadamente cada dos semanas hasta el 25/nov; lunes y miércoles desde el 25/nov | 1 a 2 horas | Revisión ampliada con los interesados: demostración de los incrementos y validación de requisitos y cambios de alcance (ver 5.3.1) |

**Artefactos de Scrum.**

| Artefacto | Dónde se mantiene | Descripción |
| --- | --- | --- |
| Product backlog | GitHub Project «Phenomena Atlas» de la organización | Todo el trabajo pendiente, ordenado por prioridad. Sus elementos salen de los requisitos del SRS, de los acuerdos con el cliente, de los paquetes de trabajo de 5.2.1 y de los defectos registrados (ver 7.6) |
| Sprint backlog | El mismo GitHub Project, filtrado por sprint | Elementos comprometidos en el sprint, cada uno con responsable, prioridad, estimación en horas y criterios de aceptación |
| Incremento | Rama `develop` y, en cada liberación, rama `main` | Funcionalidad y documentación terminadas según la definición de terminado |

**Definición de terminado.** Un elemento del backlog está terminado cuando:

1. Cumple sus criterios de aceptación.
2. Su código, sus pruebas y, si aplica, su documentación y su ADR están en una rama propia integrada a `develop` mediante pull request.
3. Otro integrante revisó y aprobó el pull request.
4. La integración continua pasa: compatibilidad del contrato, tipos, linter y pruebas automáticas.
5. El Product Owner lo aceptó en la revisión del sprint.

**Prácticas de XP.**

| Práctica | Cómo se aplica en el proyecto |
| --- | --- |
| Integración continua | Cada cambio se integra con frecuencia a `develop`, y GitHub Actions verifica en cada pull request el contrato (oasdiff), los tipos, el linter, la compilación y las pruebas automáticas |
| Revisión por pares y propiedad colectiva del código | Ningún cambio se integra sin la revisión y aprobación de otro integrante. Cualquier integrante puede modificar cualquier parte del código, respetando la autoridad de cada área para las decisiones de diseño |
| Pruebas primero (TDD) | Las reglas de dominio y los endpoints se desarrollan escribiendo primero la prueba unitaria o de contrato y luego el código que la satisface. Una corrección de defecto empieza por reproducirlo en una prueba (ver 7.2) |
| Entregas pequeñas | Las tareas se dividen para que quepan en un sprint y se integran en ramas cortas, de modo que cada sprint entrega un incremento utilizable |

**Contrato primero.** Antes de implementar un endpoint se define en el contrato TypeSpec, que la API implementa y la web consume (ver 6.2).

**Relación con los elementos planificados de este plan.** La metodología ágil convive con los compromisos fijos del proyecto:

- Los paquetes de trabajo de 5.2.1 funcionan como épicas del product backlog, y sus subpaquetes se dividen en tareas de sprint.
- Los documentos entregables (SRS, SDD, MTP y manuales) son elementos del backlog con fecha comprometida, y se planifican en el sprint que corresponde a su hito (ver 5.2.2).
- El calendario de 5.2.2 fija los objetivos de cada sprint. El contenido detallado de cada sprint se decide en su planificación.
- El esfuerzo restante se reestima en cada revisión de sprint (ver 5.1.1).
- El congelamiento de funcionalidades propuesto para el 27/nov no se aplicó (ver 5.2.2).

#### 6.1.2 Ciclo de vida del proyecto

- **Inicio del proyecto:** reunión de inicio con el cliente el 5/oct/2026 y análisis de requerimientos. El primer sprint oficial empezó el 26/oct/2026.
- **Flujo de trabajo:** cada tarea sale de un elemento del product backlog, se implementa en una rama propia, pasa por revisión de otro integrante y por integración continua, se integra a `develop` y, al liberar una versión, pasa a `main`.
- **Flujo de información:** el contrato TypeSpec fija los endpoints que la API implementa y la web consume. De él se genera el OpenAPI, que se publica como paquete y se usa para validar respuestas y pruebas.
- **Ritmo:** sprints semanales con los eventos de Scrum de 6.1.1.
- **Revisiones:** revisión por pares en cada cambio, revisión y retrospectiva de cada sprint y reuniones con el cliente (ver 6.1.1 y 7.5).
- **Hitos y líneas base:** SPMP 4/nov, SRS 6/nov, SDD 11/nov, MTP 10/dic y entrega 11/dic. Cada documento entregado queda como línea base y sus versiones posteriores se registran en su historial.
- **Aprobaciones:** el cliente aprueba el alcance y la aceptación final (ver 6.4). Los cambios de contrato pasan por el control de compatibilidad.
- **Terminación del proyecto:** entrega el 11/dic/2026 y cierre según 5.5.

No se modifica ningún modelo de proceso estándar de una organización: el equipo adapta Scrum y XP a su tamaño y a los compromisos del proyecto, como se describe en 6.1.1.

### 6.2 Métodos, herramientas y técnicas

El sistema son tres repositorios, unidos por un contrato escrito en TypeSpec, del que se genera la definición OpenAPI (ADR 0001 a 0003): el repositorio del sistema (contrato, documentación, ADR y pruebas de sistema), la API y la aplicación web. La API es el único componente con acceso a la base de datos, queda expuesta a terceros y permitirá una futura aplicación móvil. El detalle de la arquitectura está en el SDD 3.0 y las versiones exactas en el manual técnico (3.4).

| Componente | Tecnología | Decisión |
| --- | --- | --- |
| API (backend) | NestJS, arquitectura hexagonal con CQRS, Kysely | ADR 0006 |
| Trabajos en segundo plano | pg-boss dentro de la API (recálculo, historial, avisos y correo) | ADR 0018; sustituye al ADR 0017 |
| Aplicación web | Next.js con React y TypeScript; Auth.js para la sesión | ADR 0007 |
| Mapas | MapLibre GL JS; mapa base configurable (OpenFreeMap en desarrollo) | ADR 0007 |
| Base de datos | PostgreSQL con PostGIS | ADR 0006 |
| Identidad | Keycloak; la API verifica los tokens y aplica los roles | ADR 0008 y 0009 |
| Correo | SMTP: Mailpit en local y Gmail en despliegue | ADR 0027 |
| Contrato de la API | TypeSpec, OpenAPI generado, publicado como paquete en GitHub Packages | ADR 0002 a 0004 |
| Entorno de ejecución | Node.js 26 y Bun como gestor de paquetes | Manual técnico 3.2 |
| Control de versiones | Git y GitHub | Elegido |
| Gestión de tareas | GitHub Projects | Elegida |
| Integración continua | GitHub Actions | Activa |
| Pruebas de la API | Vitest, Testcontainers, express-openapi-validator y Schemathesis | MTP 1.5.6 |
| Pruebas de la web | Vitest, Playwright y axe | MTP 1.5.6 |
| Compatibilidad del contrato | oasdiff, en CI | Activa |
| Reglas de arquitectura | Revisión de cada pull request y ADR. dependency-cruiser no se automatizó en CI | Desviación registrada en MTP 2.3.3 |

**Estrategia de ramas (Gitflow, ADR 0005).**

| Rama | Propósito |
| --- | --- |
| `main` | Código en producción. Solo recibe versiones liberadas desde `develop` o correcciones `hotfix/*` mediante pull request |
| `develop` | Integra las funcionalidades terminadas |
| Rama por tarea | Una por tarea, creada desde `develop` e integrada a ella mediante pull request |
| `hotfix/*` | Corrección urgente sobre `main`, que se fusiona de vuelta en `develop` |

`main` y `develop` están protegidas en los tres repositorios: solo reciben cambios por pull request con una aprobación, no se pueden borrar ni reescribir, y el check `source-branch` rechaza en `main` lo que no venga de `develop` o `hotfix/*`. Un cambio que cruza componentes se hace en tres pull requests en orden fijo: contrato, API y web (manual técnico 9.2).

**Técnicas de diseño.** El diseño se documenta en el SDD con el modelo 4+1 en diagramas Mermaid: arquitectura por capas y módulos, despliegue, modelo de datos, ciclo de vida y diagramas de secuencia de los flujos principales. Las decisiones se registran como ADR con su contexto, decisión y consecuencias.

**Normas técnicas, políticas y procedimientos.** El contrato primero, la revisión por pares obligatoria, el control de compatibilidad del contrato, los ADR y el análisis estático sin advertencias son las políticas técnicas del proyecto. Las convenciones de código están en el manual técnico (9.5) y en el `AGENTS.md` de cada repositorio: todo el texto de los repositorios en inglés y commits con el formato `tipo(ámbito): descripción`.

### 6.3 Plan de infraestructura

| Elemento | Plan |
| --- | --- |
| Entorno de desarrollo | Equipos personales con Linux o macOS, Docker, Node.js 26 y Bun. PostgreSQL con PostGIS, Keycloak y Mailpit en contenedores (manual técnico 3 y 4) |
| Repositorios | Tres repositorios públicos de GitHub: `QuetzalSoft/phenomena-atlas`, `QuetzalSoft/phenomena-atlas-api` y `QuetzalSoft/phenomena-atlas-web` |
| Integración continua | GitHub Actions, con verificación del contrato, tipos, linter, compilación y pruebas, y publicación del paquete del contrato |
| Entorno de destino | No hay entorno de producción. Para la presentación final se desplegó a mano un entorno de demostración en un servidor con plan gratuito limitado, publicado en `phenomena-atlas.duckdns.org` desde el 10/dic, para mostrar de forma interactiva el proceso y todas las funcionalidades. Un despliegue en producción con dominio de pago queda fuera del alcance por falta de presupuesto |
| Herramientas de gestión y de análisis | GitHub Projects y las herramientas de 6.2 |
| Seguridad física | Corresponde a cada integrante sobre su equipo. No hay oficinas del proyecto |
| Administración y servicios | No aplican |

La infraestructura de desarrollo se estableció en los sprints 1 a 3 y el entorno de destino en el sprint 7. La mantiene Carolina Chi como responsable técnica.

### 6.4 Plan de aceptación del producto

El cliente acepta los entregables con criterios objetivos. Los criterios no se firmaron antes del 25/nov como estaba previsto: se acuerdan y firman con el CINVESTAV en la demostración del 11/dic, con la evidencia del MTP.

| Criterio | Método | Evidencia |
| --- | --- | --- |
| Hay un mapa por fenómeno, con las colonias de la ZMG coloreadas según su índice y las colonias sin índice en gris con rayas; la categoría Agua tiene Calidad y Disponibilidad | Demostración | Pruebas de la web y de sistema (MTP, anexo A) |
| Se pueden crear categorías y fenómenos, configurar sus características, su función de ponderación, sus puntos de color, su intervalo de recálculo y su regla de aviso | Demostración y prueba | Pruebas de la API y de la web |
| El índice se recalcula automáticamente con el intervalo de cada fenómeno, con ponderación por antigüedad, y la barra temporal recorre su historial | Prueba y análisis | Pruebas de integración de la API |
| Los usuarios con cuenta registran quejas y los analistas cargan reportes por CSV asociados a una colonia | Prueba end-to-end | Pruebas de sistema |
| Se envía un correo a los suscriptores cuando el índice de una colonia empeora | Demostración | Pruebas de sistema; medición del NFR6 (MTP, anexo D) |
| Las pruebas de contrato y de aceptación pasan en CI | Revisión de resultados | MTP, anexo B |
| El sistema funciona desplegado y todas sus funcionalidades se pueden mostrar de forma interactiva | Demostración | Entorno de demostración `phenomena-atlas.duckdns.org` |
| Todos los documentos de 1.1.3 están entregados | Inspección | Repositorio del sistema |

Los procesos, métodos y herramientas necesarios para la aceptación son los de 6.2 y se detallan en el MTP.

## 7. Planes de procesos de apoyo

Estos procesos abarcan todo el proyecto y los ejecuta el propio equipo. El plan de gestión de subcontratistas se omite con justificación en 7.7. Los demás planes están presentes.

### 7.1 Plan de gestión de la configuración

- **Identificación:** el código, el contrato, los documentos, los ADR y la herramienta de datos sintéticos se guardan en los tres repositorios de GitHub. Cada versión liberada se etiqueta con un número. El contrato se versiona como paquete: `X.Y.Z-dev.N` al integrarse a `develop` y `X.Y.Z` al liberarse en `main` (manual técnico 9.3).
- **Línea base inicial:** un producto de trabajo es línea base cuando se integra a `develop` por pull request aprobado, y una versión liberada lo es cuando pasa a `main`. Los documentos entregados al cliente son línea base desde su entrega; sus versiones posteriores se registran en su historial y las anteriores se conservan.
- **Control de cambios:** cada cambio se pide como tarea o solicitud en GitHub Projects, se implementa en una rama propia y se integra solo tras la revisión y aprobación de otro integrante y el paso de la integración continua. El comité de cambios de 5.3.1 decide los cambios de alcance. Los cambios del contrato pasan por oasdiff.
- **Registro y análisis de solicitudes de cambio:** se registran en GitHub Projects y se analizan en la revisión de sprint.
- **Estado y evaluación:** el historial de Git y el tablero de GitHub Projects dan el estado. La integración continua evalúa la conformidad.
- **Liberación:** la responsable de la configuración coordina el pull request de `develop` a `main`, en el orden contrato, API y web.
- **Notificación de líneas base:** al fijar o cambiar una línea base se avisa al equipo, y al cliente en la siguiente reunión.
- **Herramienta automatizada:** Git, GitHub, GitHub Actions y GitHub Packages.
- **Responsable:** Carolina Chi, con apoyo del Project Manager.

### 7.2 Plan de verificación y validación

**Alcance y responsabilidades.** Verifica que el producto cumpla el contrato, los requisitos y el diseño, y valida que sirva al propósito del cliente. Lo conduce Alejandro Labourdette como especialista de pruebas, con participación de todo el equipo. El detalle está en el MTP 1.1.

**Independencia.** El equipo es pequeño, de modo que la independencia se logra separando funciones: quien implementa un cambio no lo aprueba, y las pruebas formales las conduce el especialista de pruebas.

| Actividad | Técnica | Herramienta |
| --- | --- | --- |
| Verificación | Trazabilidad entre requisitos, diseño y pruebas, revisiones de sprint, revisiones por pares y prototipos | GitHub, revisiones de pull request, MTP anexo A |
| Verificación del contrato | Validación de cada respuesta en las pruebas, solicitudes generadas desde OpenAPI y comparación de versiones | express-openapi-validator, Schemathesis, oasdiff |
| Verificación de arquitectura | Revisión de cada pull request contra los ADR | Revisión por pares |
| Pruebas unitarias | Reglas de dominio sin levantar NestJS ni la base de datos | Vitest |
| Pruebas de integración y end-to-end de la API | Llamadas HTTP contra PostgreSQL con PostGIS, Keycloak y Mailpit reales | Vitest con Testcontainers |
| Pruebas end-to-end de la web | Flujos de usuario completos, accesibilidad y adaptabilidad | Playwright y axe |
| Pruebas de sistema | Los tres componentes juntos | Playwright en `system-tests/` |
| Validación | Demostración al cliente y pruebas de aceptación de 6.4 | Reuniones con el CINVESTAV |

Las pruebas unitarias y de contrato corrieron desde el sprint 1. Las pruebas formales se completaron el 9 y 10/dic (MTP, anexos B a D) y la corrida final es el 11/dic.

### 7.3 Plan de documentación

Todos los documentos entregables y no entregables, con responsable y revisor.

| Documento | Entregable | Plantilla o norma | Autor | Revisor | Línea base | Versión vigente | Distribución |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SPMP | Sí | IEEE Std 1058-1998 | Alejandro Labourdette | Dulce Navarro | 4/nov | 1.2 (10/dic) | Equipo y CINVESTAV |
| SRS | Sí | IEEE Std 830-1998 | Dulce Navarro | Edgar Torres | 6/nov | 3.1 (9/dic) | Equipo y CINVESTAV |
| SDD | Sí | IEEE Std 1016-1998 | Edgar Torres | Carolina Chi | 11/nov | 3.0 (9/dic) | Equipo y CINVESTAV |
| MTP | Sí | IEEE Std 829-2008, cláusula 8 | Alejandro Labourdette | Carolina Chi | 10/dic | 1.1 (10/dic) | Equipo y CINVESTAV |
| Manual de usuario | Sí | Formato propio por tipo de usuario | Dulce Navarro | Alejandro Labourdette | 9/dic | 9/dic | CINVESTAV y usuarios |
| Manual técnico | Sí | Formato propio | Carolina Chi | Edgar Torres | 9/dic | 9/dic | CINVESTAV |
| Documentación de la API | Sí | OpenAPI generado desde TypeSpec | Carolina Chi | Edgar Torres | Continua | Versión del paquete del contrato | CINVESTAV y terceros |
| Informe final | Sí | Formato propio | Alejandro Labourdette | Dulce Navarro | 11/dic | 11/dic | CINVESTAV |
| Código fuente, contrato y repositorios | Sí | Convenciones de 6.2 | Equipo | Otro integrante, por pull request | 11/dic | Versión etiquetada | CINVESTAV |
| ADR | No | Formato de `docs/adr/README.md` | Equipo | Otro integrante, por pull request | Continua | 0001 a 0033 | Equipo y CINVESTAV |
| Actas de reuniones, informes de sprint y revisiones | No | Libre | Alejandro Labourdette | Equipo | Continua | Continua | Equipo |

### 7.4 Plan de aseguramiento de la calidad

Garantiza que el proyecto cumple sus compromisos con el proceso y con el producto especificados en el SRS, este plan y las normas y procedimientos aplicables.

- **Procedimientos:** revisión por pares de todo cambio, inspección de los documentos antes de entregarlos, revisiones de sprint y auditoría interna de cumplimiento del proceso en las retrospectivas.
- **Resultado:** la revisión por pares y la CI se aplicaron en todos los cambios, porque las ramas protegidas no admiten otra vía. Las auditorías cada dos sprints no se hicieron como evento aparte; el cumplimiento del proceso se revisó en las retrospectivas.
- **Responsable:** Alejandro Labourdette.
- **Relaciones:** el aseguramiento de la calidad se apoya en la verificación y validación (7.2), las revisiones y auditorías (7.5), la gestión de la configuración (7.1) y las evaluaciones del proceso (7.8).

### 7.5 Plan de revisiones y auditorías

| Tipo | Frecuencia o fecha | Participantes | Método |
| --- | --- | --- | --- |
| Revisiones conjuntas adquirente-proveedor | 5/oct, 14/oct y 28/oct; retroalimentación sobre el SRS el 9/nov; lunes y miércoles desde el 25/nov; demostración y aceptación el 11/dic | Equipo y CINVESTAV | Presentación, demostración y validación |
| Revisión de avance de gestión | Semanal, al fin del sprint | Equipo | Comparación con el plan y revisión de riesgos |
| Revisión por pares | Cada pull request | Dos integrantes | Revisión de código, documentos y ADR |
| Auditoría de calidad | En cada retrospectiva | Responsable de calidad y equipo | Revisión del cumplimiento del proceso |
| Revisiones y auditorías del adquirente | Cuando el cliente lo pida | CINVESTAV | Acceso a los repositorios públicos y documentos |

Agencias externas que aprueban o regulan algún producto del proyecto: ninguna. La protección de los datos personales se trata en el SRS 3.1 (NFR8 a NFR10): las quejas se publican de forma anónima, solo las cifras agregadas salen por la API pública y los datos de esta etapa son sintéticos.

### 7.6 Plan de resolución de problemas

- **Reporte:** los defectos y problemas se registran como issues de GitHub en el repositorio del componente afectado, con la etiqueta `bug` o `accessibility`, descripción, criticidad y responsable. Una prueba inestable es un defecto.
- **Análisis y prioridad:** se clasifican por criticidad según IEEE 1044-2009 (MTP 2.3.1) y se priorizan en la revisión de cada sprint.
- **Proceso:** se reproducen con una prueba automatizada, se corrigen en una rama propia con revisión por pares, y la prueba queda como regresión.
- **Roles:** el desarrollo corrige, la gestión de la configuración integra y el especialista de pruebas verifica la corrección. El comité de cambios decide los problemas que implican cambio de alcance.
- **Resultado:** nueve anomalías en la línea base de pruebas, todas corregidas (MTP, anexo C). Los problemas de desarrollo y su solución están en el manual técnico (12, Post mortem).

### 7.7 Plan de gestión de subcontratistas

Se omite este plan. **Justificación:** el proyecto no tiene subcontratistas. Todo el trabajo lo hacen los cuatro integrantes. Los servicios de hosting, dominio, mapa base, correo y GitHub son servicios de terceros contratados como usuario y no aportan productos de trabajo al proyecto.

### 7.8 Plan de mejora del proceso

- **Evaluación periódica:** en la retrospectiva al cierre de cada sprint (ver 6.1.1) el equipo evalúa qué funcionó y qué mejorar, y registra acciones.
- **Relación con la resolución de problemas:** si un defecto o fallo se repite, se analiza su causa raíz para cambiar el proceso.
- **Aplicación:** las mejoras que no alteran el trabajo en curso se aplican al sprint siguiente. Lo que exige cambios de fondo se anota para el informe final.
- **Lecciones aprendidas registradas para el informe final:**
  - Registrar las horas por tarea desde el primer sprint; sin ese dato el control del presupuesto dependió de una estimación a posteriori.
  - Decidir y probar el hosting en el primer sprint. Esperar a tener el sistema completo dejó el despliegue para la última semana.
  - Con reuniones frecuentes con el cliente, un congelamiento de funcionalidades debe acordarse con el cliente, no solo dentro del equipo.
  - Medir la cobertura en CI desde el inicio; se empezó a medir el 10/dic.
  - Registrar las decisiones como ADR funcionó: permitió alinear SRS, SDD y manuales con lo construido.
- **Responsable:** Alejandro Labourdette.

## 8. Planes adicionales

Estos planes responden a los requisitos del producto y a los acuerdos con el cliente.

| Plan | Tratamiento |
| --- | --- |
| Seguridad y privacidad | Definido en el SRS 3.1 (NFR8 a NFR10) y el SDD 3.0 (6.1 y 6.7): identidad en Keycloak, roles aplicados por la API, quejas anónimas y API pública solo con cifras agregadas. El cifrado del correo y las preferencias (NFR9) quedó diferido |
| Instalación y transición del sistema | El manual técnico cubre la instalación local. El sistema se entrega con los repositorios; el entorno `phenomena-atlas.duckdns.org` es solo de demostración para la presentación final y no tiene garantías de servicio. La instalación en un servidor de producción con dominio propio no está documentada y queda como trabajo futuro |
| Conversión de datos | Se cargan datos sintéticos para los dos fenómenos de Agua y para Violencia de género por la carga CSV. Cargar datos reales queda fuera de esta etapa |
| Capacitación de usuarios | Se cubre con el manual de usuario. No se prevén sesiones de capacitación |
| Mantenimiento y soporte del producto | No se contempla en este proyecto. El código y la documentación se entregan al CINVESTAV |
| Trabajo futuro recomendado | No comprometido: alcance diferido de 1.1.1; despliegue en producción con pipeline automático y dominio de pago; proveedor del mapa base de producción; las tareas restantes del MTP 2.5.5 (sesiones de usabilidad, prueba de volumen, pruebas en Firefox y Safari, auditoría de dependencias, reglas de arquitectura en CI, monitoreo de disponibilidad) |
| Seguridad física (safety) | No aplica |
| Equipos o instalaciones especiales | No aplica |

## 9. Anexos e índice

**Índice de términos.** La lista siguiente remite cada término clave a las cláusulas donde se trata. Los acrónimos están definidos en la cláusula 3.

| Término | Cláusulas |
| --- | --- |
| Aceptación del producto | 5.5, 6.4 |
| ADR | 3, 4.2, 6.2, 7.3 |
| Alcance diferido | 1.1.1, 5.4, 8 |
| Alerta temprana | 1.1.1 |
| Analista o especialista | 1.1.1, 3, 4.1, 4.3 |
| Auditorías | 7.4, 7.5 |
| Avisos por correo | 1.1.1, 5.1.3, 6.2, 6.4 |
| Calendario y sprints | 1.1.4, 5.2.2, 6.1.1 |
| Carga CSV | 1.1.1, 3, 6.4 |
| Categorías de fenómenos | 1.1.1, 3, 6.4 |
| CI (integración continua) | 6.1.1, 6.2, 6.3, 7.1 |
| Cierre del proyecto | 5.5 |
| Colonia o región | 1.1.1, 3 |
| Congelamiento de funcionalidades | 5.2.2, 6.1.1, 7.8 |
| Contrato de la API (TypeSpec y OpenAPI) | 1.1.2, 6.1, 6.2, 7.1, 7.2 |
| Control de cambios | 5.3.1, 7.1 |
| Datos sintéticos | 1.1.1, 5.4, 8 |
| Definición de terminado | 3, 6.1.1 |
| Denuncia formal | 1.1.1, 3 |
| Despliegue y hosting | 5.1.3, 5.4, 6.3, 8 |
| Documentación y entregables | 1.1.3, 7.3 |
| Estimación | 5.1.1, 5.2.3 |
| Fenómeno | 1.1.1, 3 |
| Formación del personal | 5.1.4 |
| Gestión de la configuración | 6.2, 7.1 |
| Índice de la colonia y su ponderación | 1.1.1, 3, 5.2.1, 6.4 |
| Infraestructura | 6.3 |
| Keycloak | 3, 5.1.3, 5.4, 6.2 |
| Lecciones aprendidas | 7.8 |
| Metodología ágil (Scrum y XP) | 3, 4.2, 6.1 |
| Métricas | 5.3.6 |
| Personal y roles | 4.3, 5.1.2, 5.2.3 |
| pg-boss | 3, 6.2 |
| Presupuesto | 1.1.4, 5.2.4, 5.3.3 |
| Product backlog y sprint backlog | 3, 6.1.1 |
| Product Owner y Scrum Master | 3, 4.3, 6.1.1 |
| Pruebas | 5.3.4, 6.2, 7.2 |
| Quejas | 1.1.1, 3 |
| Retrospectiva | 3, 5.5, 6.1.1, 7.8 |
| Revisión por pares | 6.1.1, 6.2, 7.4, 7.5 |
| Riesgos | 5.4 |
| Subcontratistas | 7.7 |
| Telegram (excluido) | 1.1.1, 1.2 |
| Verificación y validación | 7.2 |
