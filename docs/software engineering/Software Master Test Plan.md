# Software Master Test Plan

**Phenomena Atlas**

Conforme a IEEE Std 829-2008, cláusula 8 (Master Test Plan)

## Portada

| Campo | Valor |
| --- | --- |
| Proyecto | Phenomena Atlas |
| Fecha de emisión | 10 de diciembre de 2026 |
| Identificador único | MTP-PA, versión 1.1 (línea base: versión 1.0 del 10/dic/2026) |
| Organización emisora | Quetzal Soft, equipo de desarrollo de Phenomena Atlas |
| Cliente | CINVESTAV Unidad Guadalajara (IPN) |
| Documentos relacionados | SPMP-PA versión 1.1, SRS versión 3.1, SDD versión 3 |

## Página de firmas

Las siguientes personas aprueban este plan.

| Nombre | Rol | Firma | Fecha |
| --- | --- | --- | --- |
| Alejandro Labourdette | Project Manager, Product Owner, Scrum Master y especialista de pruebas (responsable del plan) |  |  |
| Carolina Chi | Especialista en implementación |  |  |
| Dulce Navarro | Especialista en requerimientos |  |  |
| Edgar Torres | Especialista en diseño de software |  |  |
| Mario Siller | Profesor-investigador del CINVESTAV, contacto principal del cliente |  |  |

## Historial de cambios

| Proyecto | Versión | Fecha de liberación | Páginas modificadas | Naturaleza de los cambios |
| --- | --- | --- | --- | --- |
| Phenomena Atlas | 1.0 | 10/dic/2026 | Todas | Primera versión formal según IEEE Std 829-2008. Resuelve la referencia «MTP-PA, versión por asignar» del SPMP. Fija la línea base de pruebas con las suites, la cobertura y las mediciones de las corridas del 9 y 10/dic/2026 (anexos B, C y D) |
| Phenomena Atlas | 1.1 | 10/dic/2026 | Contenido, 1.2.3, 1.5.1, 2.2, 2.5 y anexos E y F | Se agregan los temas que IEEE 829-2008 asigna al plan de cada nivel y que este plan asume (1.2.3): criterios de aprobación y rechazo, de suspensión y reanudación, personal y entrenamiento, riesgos y contingencias y tareas restantes (2.5). Se agregan las técnicas de diseño con ejemplos del proyecto (anexo E) y la especificación de los casos clave con identificador (anexo F) |

## Prefacio

**Alcance y contexto.** Este plan define cómo se prueba Phenomena Atlas: qué niveles de prueba hay, qué verifica cada uno, con qué herramientas, quién los conduce, cómo se registran y resuelven las anomalías y cómo se informan los resultados. Desarrolla las cláusulas 6.4 (aceptación del producto) y 7.2 (verificación y validación) del SPMP, que remiten a este documento. Es un único plan maestro: los planes de cada nivel (LTP) no se emiten como documentos separados, sino como secciones de este plan (ver 1.2.3).

**Audiencia.** El equipo de desarrollo, que lo usa para saber qué pruebas escribir y correr en cada cambio, y los interesados del CINVESTAV, que lo usan para conocer cómo se verifica el producto y con qué evidencia se acepta.

## Contenido

| Cláusula | Subcláusulas |
| --- | --- |
| 1. Introducción | 1.1 Identificador del documento; 1.2 Alcance (1.2.1 Inclusiones; 1.2.2 Exclusiones; 1.2.3 Adaptación del estándar); 1.3 Referencias (1.3.1 Externas; 1.3.2 Internas); 1.4 Visión general del sistema y sus características clave; 1.5 Visión general de las pruebas (1.5.1 Organización; 1.5.2 Calendario maestro; 1.5.3 Esquema de niveles de integridad; 1.5.4 Resumen de recursos; 1.5.5 Responsabilidades; 1.5.6 Herramientas, técnicas, métodos y métricas) |
| 2. Detalle del plan maestro | 2.1 Procesos de prueba y niveles (2.1.1 Gestión; 2.1.2 Adquisición; 2.1.3 Suministro; 2.1.4 Desarrollo; 2.1.5 Operación; 2.1.6 Mantenimiento); 2.2 Requisitos de documentación de pruebas; 2.3 Administración de las pruebas (2.3.1 Resolución de anomalías y su informe; 2.3.2 Política de iteración de tareas; 2.3.3 Política de desviaciones; 2.3.4 Procedimientos de control; 2.3.5 Estándares, prácticas y convenciones); 2.4 Requisitos de informes de prueba; 2.5 Contenido de los planes de nivel (2.5.1 Criterios de aprobación y rechazo; 2.5.2 Criterios de suspensión y requisitos de reanudación; 2.5.3 Personal y entrenamiento; 2.5.4 Riesgos y contingencias; 2.5.5 Tareas de prueba restantes) |
| 3. General | 3.1 Glosario; 3.2 Procedimientos de cambio e historial |
| Anexos | A. Matriz de trazabilidad; B. Inventario de pruebas y cobertura; C. Anomalías de la línea base; D. Mediciones no funcionales; E. Técnicas de diseño de pruebas con ejemplos; F. Especificación de los casos clave |

Las tablas no llevan numeración propia: se identifican por la subcláusula donde aparecen.

## 1. Introducción

### 1.1 Identificador del documento

MTP-PA, versión 1.0, emitido el 10/dic/2026 por Quetzal Soft. Responsable: Alejandro Labourdette, especialista de pruebas. El documento vive en el repositorio del sistema, en `docs/software engineering/Software Master Test Plan.md`, bajo la gestión de la configuración de SPMP 7.1: cada cambio pasa por un pull request y queda en el historial de git y en la tabla de historial de cambios de este documento.

### 1.2 Alcance

El plan cubre el software de Phenomena Atlas en sus tres repositorios y en su integración:

| Componente | Repositorio | Qué contiene |
| --- | --- | --- |
| Sistema | `QuetzalSoft/phenomena-atlas` | Contrato de la API en TypeSpec y su OpenAPI generado, documentación, ADR y las pruebas de sistema (`system-tests/`) |
| API | `QuetzalSoft/phenomena-atlas-api` | NestJS sobre PostgreSQL con PostGIS; Keycloak para la identidad; pg-boss para los trabajos de recálculo y de avisos; correo por SMTP |
| Web | `QuetzalSoft/phenomena-atlas-web` | Next.js con MapLibre; inicio de sesión con Auth.js contra Keycloak |

#### 1.2.1 Inclusiones

- Todos los requisitos funcionales del SRS 3.1 que están construidos (FR1 a FR18 y FR20), en las partes que no están marcadas como «Previsto».
- Los requisitos no funcionales verificables con pruebas automatizadas: accesibilidad (NFR3), adaptabilidad (NFR4), desempeño (NFR5 y NFR6), extensibilidad (NFR7), privacidad y acceso (NFR8 a NFR10), trazabilidad (NFR11 y NFR12) y mantenimiento (NFR14).
- La conformidad de la API con su contrato y la ausencia de cambios incompatibles en el contrato.
- La migración de la base de datos en ambos sentidos.
- La aceptación del producto según los criterios de SPMP 6.4.

#### 1.2.2 Exclusiones

| Elemento excluido | Motivo |
| --- | --- |
| Partes del SRS marcadas «Previsto»: tendencia en el detalle de colonia (FR10), fenómenos que no admiten quejas (FR6, FR18), cifrado del correo y las preferencias (NFR9), origen del dato en cada cifra y registro (NFR11, NFR15), versiones anteriores de la función de ponderación (NFR12) | No están construidas. Se probarán cuando se construyan, con el nivel de integridad de su componente |
| FR19, publicación en grupos de Telegram | Eliminado del SRS (versión 2.0) |
| La herramienta que produce los datos sintéticos (FR16) | No forma parte del producto (SRS FR16). Lo que sí se prueba es su entrada al producto: la carga CSV (FR13) |
| NFR13, disponibilidad del 99 % mensual | El hosting y los ambientes no están decididos (`docs/architecture.md`). Se medirá en operación; ver 2.1.5 |
| HTTPS en producción (parte de NFR10) | Depende del despliegue. Se verificará en la prueba de instalación (2.1.4) cuando exista el ambiente |
| La app móvil | Su repositorio no existe todavía |
| El mapa base de teselas | Es un servicio externo (OpenFreeMap en desarrollo). Las pruebas usan un mapa base en blanco; el riesgo se trata en 2.1.4 |
| Keycloak, PostgreSQL, PostGIS, pg-boss y Mailpit como productos | Son componentes de terceros. Se prueban solo en su integración con Phenomena Atlas, con las mismas imágenes y versiones que el desarrollo |

#### 1.2.3 Adaptación del estándar

IEEE 829-2008 permite adaptar el contenido y el número de documentos al nivel de integridad y al tamaño del proyecto. Este plan adapta lo siguiente:

- **Un solo documento de planeación.** Este MTP hace también de plan de cada nivel (LTP): la subcláusula 2.1.4 describe cada nivel con los temas que pide el estándar, y 2.5 reúne los temas que la cláusula 9 asigna al LTP y que no tienen lugar en la cláusula 8: criterios de aprobación y de suspensión, personal y entrenamiento, riesgos y contingencias y tareas restantes.
- **Las pruebas son el diseño, los casos y los procedimientos.** El diseño de pruebas de cada nivel (LTD) es la estructura de bloques `describe` de cada archivo de prueba; cada caso (LTC) es un bloque `it` o `test`, escrito como una oración que dice lo que se espera; y el procedimiento (LTPr) es el comando y la configuración que los corre. No se redactan aparte, porque se desactualizarían respecto del código (ver 2.2). Como muestra de esa especificación, el anexo F da los casos clave de los componentes de nivel de integridad 3 con identificador, entradas y resultado esperado, cada uno enlazado al caso automatizado que lo ejecuta.
- **Pruebas continuas por sprint.** El proyecto es iterativo (Scrum con prácticas de XP, SPMP 6.1.1). Las pruebas de componente, integración y sistema se escriben junto con cada cambio y corren en cada pull request; no hay una fase de pruebas única al final. Las pruebas formales de SPMP 7.2 (26/nov al 11/dic) son la ejecución completa de todos los niveles y la aceptación.
- **Procesos de adquisición y suministro.** No se adquiere software a terceros, y el suministro es la entrega al CINVESTAV: 2.1.2 y 2.1.3 se reducen a lo que aplica.

### 1.3 Referencias

#### 1.3.1 Referencias externas

| Referencia | Uso en este plan |
| --- | --- |
| IEEE Std 829-2008, *Standard for Software and System Test Documentation* | Estructura de este plan y de la documentación de pruebas |
| IEEE Std 1058-1998, *Standard for Software Project Management Plans* | Estructura del SPMP al que este plan responde |
| IEEE Std 1044-2009, *Standard Classification for Software Anomalies* | Clasificación y criticidad de las anomalías (2.3.1) |
| IEEE Std 1012-2004, *Standard for Software Verification and Validation* | Origen del esquema de niveles de integridad que retoma IEEE 829 (1.5.3) |
| W3C, *Web Content Accessibility Guidelines (WCAG) 2.1*, nivel AA | Criterio de la prueba de accesibilidad (NFR3) |
| OpenAPI Specification 3.x | Formato del contrato que verifican las pruebas de contrato |

#### 1.3.2 Referencias internas

| Referencia | Ubicación |
| --- | --- |
| Software Project Management Plan (SPMP-PA 1.1) | `docs/software engineering/Software Project Management Plan.md` |
| Especificación de requerimientos (SRS 3.1) | `docs/software engineering/SRS Final.md` |
| Descripción del diseño (SDD 3) | `docs/software engineering/SDD_v_3.md` |
| Arquitectura del sistema | `docs/architecture.md` |
| Roles y matriz de permisos | `docs/roles.md` |
| Decisiones de arquitectura (ADR 0001 a 0033) | `docs/adr/` |
| Contrato de la API | `contracts/main.tsp` y `contracts/generated/openapi.yaml` |
| Guía de cada componente | `AGENTS.md` del sistema, de la API y de la web |
| Pruebas de sistema | `system-tests/README.md` |

### 1.4 Visión general del sistema y sus características clave

Phenomena Atlas es un sistema de alerta temprana y de información pública para la Zona Metropolitana de Guadalajara. Muestra en un mapa de calor por colonia el índice de fenómenos sociales y ambientales, que un administrador define sin cambiar código (FR5, NFR7). Los usuarios registran quejas y los analistas cargan reportes desde CSV; el índice de cada colonia se recalcula con la función de ponderación de cada fenómeno, se guarda en un historial que la barra temporal recorre, y quienes siguen un fenómeno reciben un correo cuando una colonia empeora según la regla que fija el administrador.

Las características que más pesan en la estrategia de pruebas son:

| Característica | Consecuencia para las pruebas |
| --- | --- |
| Contrato primero (ADR 0002): la API implementa un OpenAPI escrito antes, que la web consume con tipos generados | La conformidad con el contrato se verifica en tres puntos: cada respuesta de las pruebas de la API se valida contra el contrato, Schemathesis genera solicitudes desde él, y `oasdiff` detecta cambios incompatibles |
| Polirepositorio (ADR 0001): la API y la web se despliegan por separado | Cada componente tiene su suite completa; las pruebas de sistema, en el repositorio del sistema, son las únicas que juntan las tres partes |
| Índice calculado en SQL sobre PostGIS, con suavizado e historial (ADR 0016, 0021, 0023) | Se prueba contra PostgreSQL real, nunca con una base simulada |
| Trabajos asíncronos con pg-boss (ADR 0018): recálculo, reconstrucción del historial, avisos | Las pruebas de sistema corren la API con los trabajadores encendidos y esperan el efecto observable |
| Identidad en Keycloak (ADR 0008) y roles jerárquicos aplicados por la API (ADR 0009) | Keycloak real en todos los niveles que lo usan; cada operación se prueba con el rol mínimo y con uno insuficiente |
| Privacidad de quien reporta (NFR8) | Pruebas explícitas de qué datos guarda un reporte y quién ve a su autor |

### 1.5 Visión general de las pruebas

#### 1.5.1 Organización

Las pruebas se organizan en cuatro niveles, más pruebas transversales que se aplican en varios niveles.

```mermaid
flowchart TB
  subgraph Componente
    U1["Unitarias API<br/>Vitest"]
    U2["Unitarias web<br/>Vitest"]
  end
  subgraph Integracion["Integración de componentes"]
    I1["E2E HTTP de la API<br/>Vitest + supertest + Testcontainers"]
    I2["E2E de la web<br/>Playwright + API simulada + Keycloak real"]
    C1["Contrato<br/>TypeSpec, oasdiff, Schemathesis"]
  end
  subgraph Sistema
    S1["Pruebas de sistema<br/>Playwright, todo real"]
  end
  subgraph Aceptacion["Aceptación"]
    A1["Criterios de SPMP 6.4<br/>demostración, prueba y revisión"]
  end
  U1 --> I1 --> S1
  U2 --> I2 --> S1
  C1 --> S1
  S1 --> A1
```

| Nivel | Qué verifica | Dónde vive | Cuándo corre |
| --- | --- | --- | --- |
| Componente | Reglas de dominio y lógica pura de cada componente, sin red ni base de datos | API: `src/**/*.spec.ts`; web: `src/**/*.test.ts` | En cada pull request y push, con medición de cobertura |
| Integración de componentes | La API completa por HTTP contra PostGIS, Keycloak y Mailpit reales; la web completa en un navegador contra una API simulada que sigue el contrato, con Keycloak y Mailpit reales; la conformidad con el contrato | API: `tests/*.e2e-spec.ts`, `tests/contract-fuzz/`; web: `tests/e2e/`; sistema: `.github/workflows/contract.yml` | En cada pull request y push |
| Sistema | El sistema completo, sin simular nada: la web y la API desde sus repositorios, con los trabajos de recálculo y de avisos activos | Sistema: `system-tests/` | En cada pull request y push del repositorio del sistema, y a diario contra la rama `develop` de los componentes |
| Aceptación | Que el producto cumple los criterios de SPMP 6.4 ante el cliente | Este plan, la demostración y los resultados de CI | En la revisión de sprint 7 y en la entrega del 11/dic |

Los niveles cubren las dos preguntas de la verificación y validación de SPMP 7.2. Los niveles de componente, integración y sistema **verifican** que se construye el producto correctamente: que cumple el contrato, el diseño y los requisitos. El nivel de aceptación **valida** que se construyó el producto correcto: que sirve al CINVESTAV y a la población, lo que incluye las sesiones de usabilidad con personas.

Las pruebas transversales son: **contrato** (componente e integración), **accesibilidad** (WCAG 2.1 AA, en la web), **desempeño** (NFR5 en la web, NFR6 en el sistema), **adaptabilidad** (360 px, tableta y escritorio), **migraciones** (subida y bajada de cada migración) y **regresión** (toda la suite corre en cada cambio).

#### 1.5.2 Calendario maestro

El calendario sigue los sprints de SPMP 5.2.2. Las pruebas de componente e integración se escribieron con cada historia desde el sprint 1 (26/oct).

| Fecha | Evento de pruebas | Hito asociado |
| --- | --- | --- |
| 26/oct en adelante | Pruebas de componente e integración junto con cada historia; CI del contrato activo | Sprint 1 |
| 23 al 27/nov | Integración de todo; congelamiento de funcionalidades | Sprint 5, congelamiento 27/nov |
| 30/nov al 4/dic | Pruebas formales de cada nivel y correcciones | Sprint 6 |
| 9 y 10/dic | Se completan las suites faltantes (cobertura, migraciones, accesibilidad, desempeño, adaptabilidad, fuzzing de contrato y sistema); corrida completa de la línea base (anexos B a D); emisión de este plan | Sprint 7 |
| 11/dic | Corrida final en CI de todas las suites; demostración y aceptación ante el cliente; informe maestro de pruebas (ver 2.4) | Entrega final |
| Después del 11/dic | Corrida diaria de las pruebas de sistema; pruebas de operación y mantenimiento (2.1.5 y 2.1.6) | Operación |

El MTP estaba previsto para el 25/nov (SPMP 5.2.2). Se emite el 10/dic, con la línea base de pruebas completa; el retraso se registra como desviación en 2.3.3.

#### 1.5.3 Esquema de niveles de integridad

Se usa el esquema de cuatro niveles de IEEE 829-2008 (anexo B, tomado de IEEE 1012). El nivel de un componente resulta de la consecuencia de que falle y de la probabilidad de que la falla ocurra en uso. Ningún componente alcanza el nivel 4: Phenomena Atlas informa y avisa, pero no sustituye a los servicios de emergencia ni actúa sobre el mundo; una falla no pone vidas en riesgo de forma directa.

| Nivel | Consecuencia de una falla | Componentes y requisitos |
| --- | --- | --- |
| 4, alto | Catastrófica: pérdida de vidas, daño grave | Ninguno |
| 3, mayor | Información de riesgo falsa para el público, exposición de datos de personas, acciones fuera del rol | Cálculo del índice, suavizado e historial (FR2, FR6 a FR9, FR17); avisos por correo (FR12); autorización por rol (FR14, NFR10); privacidad de reportes y suscripciones (NFR8, NFR9); contrato entre la API y sus clientes |
| 2, moderado | Una función no está disponible o se comporta mal, con rodeo posible | Carga CSV y reconstrucción del historial (FR13); quejas (FR18); edición de colonias (FR20); mapa, selector y detalle de colonia (FR1, FR3, FR4, FR10); historial de avisos (FR11); API pública (FR15); accesibilidad y adaptabilidad (NFR3, NFR4); migraciones |
| 1, bajo | Molestia menor, sin efecto en la información | Idioma (ADR 0025); página de estado del sistema; perfil de la cuenta |

El nivel fija la intensidad mínima de las pruebas:

| Tarea | Nivel 3 | Nivel 2 | Nivel 1 |
| --- | --- | --- | --- |
| Pruebas unitarias de las reglas de dominio | Obligatorias | Cuando hay lógica propia | Opcionales |
| Pruebas de integración por HTTP con base de datos real, con el rol mínimo y uno insuficiente | Obligatorias | Obligatorias | Obligatorias si hay API |
| Validación de cada respuesta contra el contrato | Obligatoria | Obligatoria | Obligatoria |
| Prueba de la web en navegador | Obligatoria | Obligatoria | Al menos un caso |
| Prueba de sistema de extremo a extremo | Obligatoria para el flujo principal | Cuando cruza componentes | No |
| Revisión del pull request por alguien distinto del autor (SPMP 7.2) | Obligatoria | Obligatoria | Obligatoria |
| Prueba de regresión antes de cerrar una anomalía (2.3.1) | Obligatoria | Obligatoria | Recomendada |

#### 1.5.4 Resumen de recursos

| Recurso | Detalle |
| --- | --- |
| Personas | Los cuatro integrantes del equipo (1.5.5); el paquete de trabajo WP7 «Pruebas y calidad» del SPMP asigna 70 h |
| Integración continua | GitHub Actions en los tres repositorios, en `ubuntu-latest`, con Docker para Testcontainers y Docker Compose |
| Ambiente local | macOS o Linux con Docker, Node (versión de `.node-version`), Bun 1.4.4 y uv (para Schemathesis) |
| Servicios de prueba | Las mismas imágenes que el desarrollo: `postgis/postgis:18-3.6`, `quay.io/keycloak/keycloak:26.8.1`, `axllent/mailpit:v1.33.1`; levantadas por Testcontainers (API), por Playwright (web) o por Docker Compose (sistema), en puertos que no chocan con el ambiente de desarrollo |
| Datos de prueba | Cada suite crea los suyos: base de datos aislada por archivo de prueba en la API, API simulada reiniciada por caso en la web, partición de tres colonias en el sistema (`system-tests/scripts/seed.sql`), usuarios de prueba importados en el realm de Keycloak |
| Navegador | Chromium de Playwright |

#### 1.5.5 Responsabilidades

Las responsabilidades derivan de SPMP 4.3 y 7.2. La independencia se logra separando funciones: quien implementa un cambio no aprueba su pull request.

| Persona | Responsabilidad en las pruebas |
| --- | --- |
| Alejandro Labourdette | Especialista de pruebas: autor y responsable de este plan; dirige las pruebas formales y la aceptación; mantiene las suites de sistema, contrato y no funcionales; clasifica las anomalías; emite los informes |
| Carolina Chi | Escribe las pruebas de componente e integración de lo que implementa; corrige las anomalías que se le asignan con su prueba de regresión |
| Dulce Navarro | Mantiene la trazabilidad entre el SRS y las pruebas (anexo A); revisa que los casos de prueba expresen los requisitos; prepara las sesiones de usabilidad de NFR1 y NFR2 |
| Edgar Torres | Revisa que las pruebas respeten el diseño (SDD, ADR); revisa la conformidad con el contrato y los cambios en él |
| Mario Siller (CINVESTAV) | Participa en la demostración de aceptación y firma los criterios de SPMP 6.4 |

#### 1.5.6 Herramientas, técnicas, métodos y métricas

**Herramientas.** Las versiones están fijadas en los `package.json` y en los workflows de cada repositorio.

| Herramienta | Versión | Uso |
| --- | --- | --- |
| Vitest con SWC | 5.1.0 | Pruebas unitarias y de integración de la API; unitarias de la web. Sustituye a Jest, que el SPMP dejó en evaluación |
| `@vitest/coverage-v8` | 5.1.0 | Cobertura de sentencias, ramas, funciones y líneas, con umbrales mínimos |
| supertest | (API) | Llamadas HTTP a la API en proceso |
| Testcontainers | (API) | PostGIS, Keycloak y Mailpit por corrida |
| express-openapi-validator | (API) | Valida cada solicitud y, en pruebas, cada respuesta contra el contrato |
| Schemathesis | 4.34.2 | Pruebas basadas en propiedades generadas desde el contrato |
| TypeSpec y oasdiff | 1.17.0 y 1.34.1 | Compilar el contrato, comprobar que el OpenAPI generado está al día y detectar cambios incompatibles |
| Playwright | 1.65.0 | Pruebas de la web y de sistema en Chromium |
| `@axe-core/playwright` | 4.14.1 | Accesibilidad WCAG 2.1 A y AA |
| Mailpit | 1.33.1 | Captura el correo que envían Keycloak y la API |
| ESLint y TypeScript | (cada repo) | Análisis estático: tipado estricto y reglas sin advertencias |

**Técnicas y métodos.**

| Técnica | Dónde se aplica |
| --- | --- |
| Partición de equivalencia y valores límite | Validaciones de dominio (fechas, umbrales, intervalos de 5 a 43,200 minutos, archivos de hasta 5 MiB y 10,000 filas) |
| Pruebas basadas en propiedades | Schemathesis sobre las 38 operaciones del contrato, con datos válidos e inválidos, con y sin token |
| Pruebas basadas en el contrato | Validación de respuestas en todas las pruebas de la API; tipos generados en la web |
| Pruebas de transición de estados | Ciclo de vida del fenómeno (borrador, publicado, archivado), suscripciones, reconstrucción del historial |
| Pruebas de autorización por rol | Cada operación con su rol mínimo y con uno menor (`contract-roles.spec.ts`, `authorization.guard.spec.ts` y cada e2e) |
| Simulación de servicios solo en la frontera | La web se prueba contra una API simulada que cumple el contrato; la API nunca simula su base de datos |
| Pruebas de esquema de base de datos | Cada migración se baja y se vuelve a subir, y el catálogo resultante debe ser idéntico |
| Inspección visual | Capturas de pantalla de cada página en 360 px, tableta y escritorio (`test-results/screens/`) |
| Demostración | Criterios de aceptación de SPMP 6.4 marcados como tal |

**Métricas.**

| Métrica | Meta | Cómo se mide |
| --- | --- | --- |
| Casos que pasan | 100 % en cada nivel antes de integrar a `develop` | CI de cada repositorio |
| Cobertura de la API (sentencias, ramas, funciones, líneas) | No bajar de 97, 92, 97 y 97 % | `bun run test:coverage`; el umbral sube cuando la cobertura sube (trinquete) |
| Cobertura de la web (las cuatro) | No bajar de 91 % | Igual que la API |
| Requisitos construidos con al menos una prueba | 100 % | Anexo A |
| Violaciones de accesibilidad automatizables | 0 en todas las páginas, en ambos idiomas | `accessibility.spec.ts` |
| Pruebas inestables | 0: una prueba inestable es una anomalía (2.3.1) | Corridas repetidas; reintentos desactivados en todas las suites |
| Anomalías abiertas de criticidad crítica o alta | 0 en la entrega | Issues de GitHub con etiqueta `bug` |
| Tiempo de mapa y de paso de la barra | Menos de 3 s y de 500 ms (NFR5) | `performance.spec.ts` |

## 2. Detalle del plan maestro

### 2.1 Procesos de prueba y niveles

IEEE 829-2008 organiza las tareas de prueba por proceso del ciclo de vida. Para cada actividad que aplica se dan los ocho temas del estándar: tareas, métodos, entradas, salidas, calendario, recursos, riesgos y supuestos, y roles.

#### 2.1.1 Proceso de gestión

| Tema | Contenido |
| --- | --- |
| Tareas | Emitir y mantener este plan; asignar niveles de integridad (1.5.3); revisar en cada sprint la trazabilidad y el estado de las anomalías; decidir la aceptación de cada nivel; emitir los informes de 2.4 |
| Métodos | Revisión de sprint de Scrum; revisión de los checks de CI de cada pull request; tablero de issues |
| Entradas | SPMP, SRS, SDD, ADR, resultados de CI, issues abiertos |
| Salidas | Este plan y sus revisiones; decisiones de aceptación por nivel; informe maestro de pruebas |
| Calendario | Revisión al cierre de cada sprint (viernes); emisión del MTP el 10/dic; informe maestro el 11/dic |
| Recursos | Especialista de pruebas; GitHub |
| Riesgos y supuestos | El equipo es de cuatro personas con varios roles cada una; se supone que los checks de CI son la fuente de verdad del estado de las pruebas. Riesgo: que la presión del calendario lleve a integrar con checks en rojo; se mitiga con checks requeridos en `develop` y `main` |
| Roles | Alejandro Labourdette dirige; el equipo participa en las revisiones |

#### 2.1.2 Proceso de adquisición

No aplica. El proyecto no adquiere software a la medida. Los componentes de terceros (Keycloak, PostgreSQL, PostGIS, pg-boss, MapLibre, Next.js, NestJS) se eligen en los ADR y se verifican solo en su integración (1.2.2), fijando versiones exactas y probando con las mismas imágenes que se usan en desarrollo.

#### 2.1.3 Proceso de suministro

Se reduce a la entrega al CINVESTAV y su aceptación.

| Tema | Contenido |
| --- | --- |
| Tareas | Preparar la evidencia de los criterios de SPMP 6.4; conducir la demostración; recabar la firma de aceptación |
| Métodos | Demostración, prueba, análisis, revisión de resultados e inspección, según el método que SPMP 6.4 asigna a cada criterio (ver 2.1.4, nivel de aceptación) |
| Entradas | Criterios de SPMP 6.4; resultados de todas las suites en CI; manuales de usuario y técnico |
| Salidas | Acta de aceptación firmada; informe maestro de pruebas |
| Calendario | 11/dic/2026 |
| Recursos | Ambiente desplegado o, si aún no existe, el ambiente de pruebas de sistema; datos sintéticos cargados por CSV |
| Riesgos y supuestos | Supuesto: el cliente acepta resultados de CI como evidencia de los criterios marcados «revisión de resultados». Riesgo: el hosting sigue sin decidirse (`docs/architecture.md`), lo que impide demostrar «El sistema está desplegado y accesible»; se mitiga demostrando sobre el ambiente de pruebas de sistema y dejándolo como condición pendiente en el acta |
| Roles | Alejandro Labourdette conduce; Mario Siller acepta |

#### 2.1.4 Proceso de desarrollo

Las actividades de concepto, requerimientos y diseño se verifican con revisiones; las de implementación y prueba, con los niveles de prueba; la de instalación, con la prueba de instalación.

**Actividades de concepto, requerimientos y diseño.**

| Tema | Contenido |
| --- | --- |
| Tareas | Revisar que cada requisito del SRS sea verificable y tenga un criterio observable; mantener la matriz de trazabilidad (anexo A); revisar que el contrato (`main.tsp`) refleje el diseño antes de implementarlo |
| Métodos | Revisión por pares de los pull requests de documentación y del contrato; el check de contrato compila TypeSpec, exige que el OpenAPI generado esté al día y rechaza cambios incompatibles con `oasdiff breaking` |
| Entradas | SRS, SDD, ADR, `contracts/main.tsp` |
| Salidas | Requisitos verificables; contrato revisado; matriz de trazabilidad |
| Calendario | Desde el análisis de requerimientos (5/oct) y en cada cambio de requisito o de contrato |
| Recursos | GitHub; workflow `contract.yml` |
| Riesgos y supuestos | Riesgo: el SRS cambió a la versión 3.1 el 9/dic, después del congelamiento; se mitiga revisando la matriz contra esa versión (anexo A) |
| Roles | Dulce Navarro (requisitos) y Edgar Torres (diseño y contrato); el especialista de pruebas revisa la verificabilidad |

**Actividad de implementación: nivel de componente.**

| Tema | Contenido |
| --- | --- |
| Tareas | Escribir pruebas unitarias de cada regla de dominio y de cada módulo de lógica pura junto con el código; medir la cobertura y no bajar del umbral |
| Métodos | Vitest; partición de equivalencia y valores límite; sin red, sin base de datos y sin levantar NestJS ni Next.js |
| Entradas | Diseño del módulo; reglas de los ADR; contrato |
| Salidas | Archivos `*.spec.ts` (API) y `*.test.ts` (web); informe de cobertura como artefacto de CI |
| Calendario | Con cada historia; en cada pull request y push |
| Recursos | Workflow `test.yml` de cada componente |
| Riesgos y supuestos | Riesgo: la cobertura alta no prueba que el comportamiento sea correcto; se complementa con los niveles de integración y sistema. Los componentes de React se prueban en el navegador (nivel de integración), no con pruebas unitarias |
| Roles | Quien implementa; revisa otra persona del equipo |

**Actividad de implementación: nivel de integración de componentes.**

| Tema | Contenido |
| --- | --- |
| Tareas | API: probar cada operación del contrato por HTTP, con la aplicación completa, contra PostGIS, Keycloak y Mailpit reales, con su rol mínimo y con uno insuficiente, validando cada respuesta contra el contrato; probar cada migración hacia abajo y hacia arriba; correr Schemathesis sobre el contrato. Web: probar cada página en un navegador, con la compilación de producción, contra una API simulada que sigue el contrato, con Keycloak y Mailpit reales |
| Métodos | API: Vitest, supertest y Testcontainers, una base de datos aislada por archivo clonada de una plantilla migrada, usuarios de Keycloak propios de cada archivo; Schemathesis 4.34.2 con semilla fija 829 y 50 ejemplos por operación, como administrador y sin token. Web: Playwright contra `tests/e2e/mock-api.ts`, que cada caso reinicia y configura |
| Entradas | Contrato publicado y fijado por versión en cada componente; realm de Keycloak del repositorio de la API |
| Salidas | `tests/*.e2e-spec.ts`, `tests/contract-fuzz/` y `tests/migrations.e2e-spec.ts` (API); `tests/e2e/*.spec.ts` (web); informe JUnit de Schemathesis y trazas de Playwright como artefactos |
| Calendario | Con cada historia; en cada pull request y push |
| Recursos | Docker en el runner; uv para Schemathesis; Chromium |
| Riesgos y supuestos | Supuesto: la API simulada de la web cumple el contrato porque está tipada con él; lo que la simulación no reproduce (reglas de negocio de la API) lo cubren las pruebas de sistema. Riesgo: Schemathesis informa como «schema validation mismatch» las solicitudes válidas que una regla de negocio rechaza (una colonia inexistente, una revisión vieja); no son defectos, y el contrato no puede expresarlas |
| Roles | Quien implementa; el especialista de pruebas mantiene el fuzzing de contrato |

**Actividad de prueba: nivel de sistema.**

| Tema | Contenido |
| --- | --- |
| Tareas | Recorrer en un navegador los flujos de aceptación de SPMP 6.4 sobre el sistema completo: un administrador define y publica un fenómeno con regla de aviso y mensaje de denuncia formal; una persona se registra en Keycloak, confirma su correo, sigue el fenómeno y envía una queja; un recálculo pinta el mapa y le llega el correo de empeoramiento; un analista carga reportes pasados por CSV y el historial se reconstruye; el idioma de la cuenta la acompaña de un navegador a otro |
| Métodos | Playwright contra la web en compilación de producción y la API con sus trabajadores de pg-boss activos y validación de respuestas encendida; PostGIS, Keycloak y Mailpit en Docker Compose; los casos corren en orden y construyen uno sobre otro, como las personas de una ciudad |
| Entradas | Ramas `develop` (o `main`) de la API y la web; realm de la API adaptado a los puertos de prueba; partición de tres colonias |
| Salidas | `system-tests/tests/acceptance.spec.ts`; informe HTML y trazas de Playwright como artefactos |
| Calendario | En cada pull request y push del repositorio del sistema y a diario a las 01:00 de Guadalajara |
| Recursos | Workflow `system-tests.yml`; puertos 3300, 8300, 5532, 8290, 8225 y 1225 |
| Riesgos y supuestos | Riesgo: una falla puede venir de cualquiera de los tres repositorios; por eso no es un check requerido y su corrida diaria detecta lo que cambia en los componentes. Riesgo: el recálculo periódico tiene un intervalo mínimo de 5 minutos; las pruebas provocan el recálculo con una edición de la definición, que es lo que haría un administrador, en vez de esperar |
| Roles | Especialista de pruebas |

**Actividad de prueba: pruebas no funcionales.**

| Tema | Contenido |
| --- | --- |
| Tareas | Accesibilidad: recorrer todas las páginas públicas, de usuario y de administración en inglés y en español con axe (WCAG 2.1 A y AA). Desempeño: medir en el navegador el tiempo hasta que el mapa muestra el índice con 4G emulada, y el de cada paso de la barra temporal (NFR5); medir que el correo de aviso llega tras el recálculo (NFR6). Adaptabilidad: recorrer todas las páginas en 360x740, 768x1024 y 1024x768, sin desplazamiento horizontal y con los controles dentro de la pantalla (NFR4). Migraciones: bajar y subir cada migración y comparar el catálogo |
| Métodos | `accessibility.spec.ts`, `performance.spec.ts` y `responsive.spec.ts` en la web; `migrations.e2e-spec.ts` en la API; el correo de NFR6 en las pruebas de sistema |
| Entradas | Compilación de producción de la web; perfil «Fast 4G» de Chrome DevTools (165 ms de latencia, 9 Mbps de bajada, 1.5 Mbps de subida) |
| Salidas | Resultados en CI; capturas en `test-results/screens/responsive/`; mediciones del anexo D |
| Calendario | En cada pull request y push de la web y la API |
| Recursos | Chromium; CDP para emular la red |
| Riesgos y supuestos | axe comprueba solo la parte automatizable de WCAG; el orden de foco, los textos alternativos con sentido y la comprensión se revisan a mano en la aceptación. El mapa base en blanco deja fuera del tiempo de NFR5 la descarga de teselas; con teselas reales el margen de 0.5 s puede no bastar (anexo D). NFR1 y NFR2 (4 de 5 personas encuentran la colonia de mayor riesgo en menos de 30 s, a lo más 2 clics) requieren sesiones con personas y se tratan en el nivel de aceptación |
| Roles | Especialista de pruebas |

**Actividad de prueba: nivel de aceptación.**

| Tema | Contenido |
| --- | --- |
| Tareas | Verificar cada criterio de SPMP 6.4 con su método; conducir las sesiones de usabilidad de NFR1 y NFR2 con cinco personas; registrar el resultado de cada criterio |
| Métodos | Ver la tabla siguiente |
| Entradas | Criterios de SPMP 6.4; resultados de CI; datos sintéticos (FR16) |
| Salidas | Acta de aceptación; informe maestro de pruebas |
| Calendario | Revisión de sprint 7 y entrega del 11/dic |
| Recursos | Ambiente desplegado o ambiente de pruebas de sistema |
| Riesgos y supuestos | Ver 2.1.3 |
| Roles | Especialista de pruebas y cliente |

| Criterio de SPMP 6.4 | Método | Evidencia automatizada |
| --- | --- | --- |
| Hay un mapa por fenómeno, con las colonias coloreadas según su índice | Demostración | `home-map.spec.ts` (web); pruebas de sistema, casos 1 y 3 |
| Se configuran características, fenómenos nuevos y la ponderación | Demostración y prueba | `phenomena.e2e-spec.ts` (API); `phenomena.spec.ts` (web); pruebas de sistema, caso 1 |
| El índice se recalcula automáticamente con ponderación por antigüedad | Prueba y análisis | `phenomenon-index.e2e-spec.ts` e `index-recomputation.e2e-spec.ts` (API); pruebas de sistema, caso 3. El recálculo es por intervalo configurable desde 5 minutos (ADR 0015), no solo diario |
| Los usuarios registran quejas y los analistas eventos asociados a una colonia | Prueba de extremo a extremo | Pruebas de sistema, casos 2 y 4 |
| Se envían notificaciones de variación a usuarios suscritos por al menos un canal | Demostración | `index-alerts.e2e-spec.ts` (API); pruebas de sistema, caso 3 |
| Las pruebas de contrato y de aceptación pasan en CI | Revisión de resultados | Checks `contract`, `test`, `contract-fuzz` y `system-tests` |
| El sistema está desplegado y accesible | Demostración | Ninguna; depende del hosting (2.1.3) |
| Todos los documentos de SPMP 1.1.3 están entregados | Inspección | Ninguna |

**Actividad de instalación y verificación.**

| Tema | Contenido |
| --- | --- |
| Tareas | Verificar que el sistema se instala siguiendo la documentación (NFR14): clonar con `scripts/bootstrap.sh`, levantar los servicios, migrar, cargar las colonias, asignar el primer administrador y arrancar; en el ambiente de producción, además, HTTPS y la configuración de correo |
| Métodos | Las pruebas de sistema ejecutan esa instalación de forma automática en cada corrida (`system-tests/scripts/start-api.sh`); en producción, lista de verificación del manual técnico |
| Entradas | `README.md` y `AGENTS.md` de cada repositorio; manual técnico |
| Salidas | Pruebas de sistema en verde; lista de verificación firmada en producción |
| Calendario | En cada corrida de sistema; en el primer despliegue |
| Recursos | Ambiente de producción, cuando exista |
| Riesgos y supuestos | La carga real de colonias (`load-regions`) descarga archivos del INEGI y del IMEPLAN, por lo que las pruebas de sistema usan una partición pequeña; la carga real está probada en la API con servidores locales (`initial-partition.sources.spec.ts`) |
| Roles | Especialista de pruebas y especialista en implementación |

#### 2.1.5 Proceso de operación

| Tema | Contenido |
| --- | --- |
| Tareas | Correr a diario las pruebas de sistema contra `develop`; vigilar la disponibilidad (NFR13) y los trabajos fallidos de pg-boss cuando exista el ambiente de producción |
| Métodos | Ejecución programada de `system-tests.yml`; tablero de pg-boss (`jobs:dashboard`); monitoreo del hosting que se elija |
| Entradas | Ramas de los componentes; registros de la API |
| Salidas | Resultado diario en GitHub Actions; issues por cada falla |
| Calendario | Diario desde la entrega |
| Recursos | GitHub Actions; hosting por decidir |
| Riesgos y supuestos | El hosting y los ambientes no están decididos; hasta entonces NFR13 no se puede medir |
| Roles | Especialista de pruebas |

#### 2.1.6 Proceso de mantenimiento

| Tema | Contenido |
| --- | --- |
| Tareas | Para cada cambio: reproducir primero el defecto o el comportamiento nuevo con una prueba del nivel más cercano a como lo vive la persona usuaria; correr la suite completa (regresión); subir el umbral de cobertura cuando la cobertura sube; actualizar la matriz de trazabilidad si cambia un requisito |
| Métodos | Los mismos de 2.1.4; política de iteración de 2.3.2 |
| Entradas | Issues; cambios del SRS o del contrato |
| Salidas | Pruebas nuevas o actualizadas; nueva versión de este plan cuando cambian niveles, herramientas o criterios |
| Calendario | Continuo |
| Recursos | Los de 1.5.4 |
| Riesgos y supuestos | Las versiones de las herramientas están fijadas; actualizarlas es un cambio deliberado, con al menos dos semanas desde su publicación |
| Roles | Todo el equipo |

### 2.2 Requisitos de documentación de pruebas

La tabla relaciona los documentos de IEEE 829-2008 con su forma en este proyecto.

| Documento de IEEE 829 | Forma en el proyecto | Ubicación |
| --- | --- | --- |
| Master Test Plan (MTP) | Este documento | `docs/software engineering/` |
| Level Test Plan (LTP) | Subcláusula 2.1.4 de este documento, más la guía de pruebas de cada componente | `AGENTS.md` de la API y la web; `system-tests/README.md` |
| Level Test Design (LTD) | La estructura de cada archivo de prueba: un archivo por funcionalidad, bloques `describe` por regla o situación | Archivos del anexo B |
| Level Test Case (LTC) | Cada bloque `it` o `test`, nombrado con la oración que describe lo esperado («a region without index is never notified»); los casos clave, con identificador, en el anexo F | Archivos del anexo B; anexo F |
| Level Test Procedure (LTPr) | Los comandos y la configuración que preparan el ambiente y corren los casos | Scripts `test`, `test:coverage`, `test:contract-fuzz` y `test:e2e`; `vitest.config.ts`, `playwright.config.ts`; workflows |
| Level Test Log (LTL) | La salida de cada corrida en GitHub Actions | Pestaña Actions de cada repositorio |
| Anomaly Report (AR) | Issue de GitHub con la etiqueta `bug` (o `accessibility`), con los campos de 2.3.1 | Issues del repositorio afectado |
| Level Interim Test Status Report (LITSR) | Los checks de cada pull request | Pull requests |
| Level Test Report (LTR) | El resumen de la corrida y sus artefactos: cobertura, informe JUnit de Schemathesis, informe HTML y trazas de Playwright, guardados 30 días | Artefactos de GitHub Actions |
| Master Test Report (MTR) | Informe al cierre, con el formato del anexo B actualizado y el resultado de cada criterio de aceptación | `docs/software engineering/`, el 11/dic |

### 2.3 Administración de las pruebas

#### 2.3.1 Resolución de anomalías y su informe

Toda anomalía se registra como issue de GitHub en el repositorio del componente afectado (en el del sistema si afecta al contrato o a varios componentes), con la etiqueta `bug` o `accessibility`. Una prueba inestable es una anomalía, aunque no la cause el cambio en curso.

**Contenido del informe.** Título que describe el efecto; pasos para reproducir desde la experiencia de la persona usuaria; resultado esperado y obtenido; versión o commit; nivel de prueba que la encontró; criticidad; requisito afectado.

**Criticidad,** según IEEE 1044-2009:

| Criticidad | Definición | Atención |
| --- | --- | --- |
| Crítica | Información de riesgo falsa para el público, exposición de datos de personas, acción permitida fuera del rol, pérdida de datos | Se corrige antes de cualquier otro trabajo; bloquea la entrega |
| Alta | Una función de nivel de integridad 3 o 2 no está disponible y no hay rodeo; respuesta fuera del contrato que un cliente no puede manejar | Se corrige en el sprint; bloquea la entrega |
| Media | Función con rodeo; defecto de presentación que impide una tarea en algún dispositivo; respuesta fuera del contrato que el cliente tolera | Se corrige antes de la entrega o se acepta como riesgo conocido |
| Baja | Defecto de presentación sin efecto en las tareas; mejora | Se planifica en el backlog |

**Ciclo.** Registrar, clasificar (especialista de pruebas), reproducir con una prueba automatizada del nivel más cercano a la persona usuaria, corregir en un pull request que incluye esa prueba como regresión, verificar en CI, cerrar el issue con el enlace al pull request. El anexo C lista las anomalías de la línea base.

#### 2.3.2 Política de iteración de tareas

- Todo pull request corre la suite completa de su componente (regresión total): no hay selección de pruebas por impacto.
- Un cambio en el contrato corre además el check de contrato; después de publicarse la versión del paquete, la API y la web la fijan y corren sus suites, y las pruebas de sistema la ejercitan a diario.
- Un cambio en un componente de nivel 3 requiere que las pruebas de sistema pasen antes de integrarlo a `main`.
- Si una prueba falla por una causa ajena al cambio, se registra la anomalía y se corrige; no se reintenta ni se marca como omitida. Las suites corren sin reintentos.

#### 2.3.3 Política de desviaciones

Una desviación de este plan se aprueba en la revisión de sprint, se registra en la tabla siguiente y, si cambia niveles, herramientas o criterios, produce una nueva versión del plan.

| Desviación | Respecto de | Justificación |
| --- | --- | --- |
| Vitest en lugar de Jest | SPMP 7.2 | Vitest corre los módulos ES y la compilación con SWC que usa la API sin configuración adicional; la misma herramienta sirve a la API y a la web |
| Sin dependency-cruiser | SPMP 7.2 | Las reglas de arquitectura (módulos, puertos, sin acceso cruzado a tablas) se verifican en la revisión de cada pull request y en los ADR. Queda como mejora: automatizarlas en CI |
| El fuzzing de contrato corre como prueba de Vitest en vez de un script aparte | Plan de trabajo del MTP | Reutiliza los mismos contenedores y la misma aplicación de las demás pruebas de la API, sin un segundo mecanismo de arranque |
| MTP emitido el 10/dic en vez del 25/nov | SPMP 5.2.2 | Se emitió con la línea base de pruebas completa y medida, en lugar de un plan sin evidencia |

#### 2.3.4 Procedimientos de control

- **Ramas.** `develop` integra y `main` entrega (ADR 0005). Ningún cambio llega a ellas sin pull request.
- **Checks requeridos.** `contract` en el repositorio del sistema y `test` en la API y la web; `contract-fuzz` y `system-tests` informan sin bloquear mientras se estabilizan.
- **Revisión.** Quien implementa no aprueba su propio pull request (SPMP 7.2).
- **Versiones fijadas.** Las herramientas, imágenes de Docker y el paquete del contrato se fijan a una versión exacta; el contrato generado nunca se edita a mano.
- **Umbrales de cobertura como trinquete.** Se suben cuando la cobertura sube y nunca se bajan sin una desviación aprobada.
- **Datos de prueba aislados.** Cada archivo de prueba de la API usa su propia base de datos y sus propios usuarios; la web reinicia su API simulada por caso; las pruebas de sistema usan nombres con el identificador de la corrida y borran los servicios al terminar.

#### 2.3.5 Estándares, prácticas y convenciones

- Código, nombres de pruebas y comentarios en inglés; documentos del proyecto en español.
- Nombres de archivo: `*.spec.ts` (unitarias de la API, junto al módulo), `*.e2e-spec.ts` (integración de la API, en `tests/`), `*.test.ts` (unitarias de la web, junto al módulo), `tests/e2e/*.spec.ts` (web) y `system-tests/tests/*.spec.ts` (sistema).
- Cada caso se nombra con lo que se espera, en presente, desde el punto de vista de quien usa el sistema.
- Las pruebas de integración de la API corren en Node, no en Bun (Testcontainers no funciona en Bun).
- En la web, los selectores son por rol y nombre accesible, por etiqueta o por `data-testid`; nunca por clases de CSS.
- Una corrección de defecto empieza por reproducirlo en una prueba de extremo a extremo lo más parecida posible a como lo vive la persona usuaria.
- Análisis estático sin advertencias (`eslint --max-warnings 0`) y TypeScript estricto en todos los repositorios.

### 2.4 Requisitos de informes de prueba

| Informe | Contenido | Frecuencia | Destinatario |
| --- | --- | --- | --- |
| Estado en el pull request | Checks de cada nivel en verde o rojo, con enlace a la corrida | Cada pull request | Equipo |
| Informe de nivel | Resumen de la corrida; cobertura; informe JUnit de Schemathesis; informe HTML y trazas de Playwright | Cada corrida de CI, conservado 30 días | Equipo |
| Informe de sprint | Casos nuevos, cobertura, anomalías abiertas y cerradas por criticidad, requisitos sin prueba | Revisión de cada sprint | Equipo y cliente |
| Informe maestro de pruebas (MTR) | Resultado de cada nivel, cobertura final, anomalías abiertas con su justificación, resultado de cada criterio de aceptación y recomendación de aceptación | 11/dic/2026 | Cliente |

### 2.5 Contenido de los planes de nivel

IEEE 829-2008 asigna los temas de esta subcláusula al plan de cada nivel (cláusula 9). Como este documento hace también de plan de nivel (1.2.3), se dan aquí, para todos los niveles.

#### 2.5.1 Criterios de aprobación y rechazo

Un elemento de prueba se aprueba en un nivel cuando cumple todos los criterios de ese nivel; basta con que falle uno para rechazarlo. Un elemento rechazado no se integra a `develop` (componente e integración) ni se entrega (sistema y aceptación).

| Nivel | Criterios de aprobación |
| --- | --- |
| Componente | El 100 % de los casos pasa. La cobertura de sentencias, ramas, funciones y líneas no baja de los umbrales de `vitest.config.ts` (API: 97, 92, 97 y 97 %; web: 91 % en las cuatro). TypeScript compila sin errores y ESLint no da advertencias |
| Integración de componentes | El 100 % de los casos pasa, sin reintentos. Ninguna respuesta de la API se aparta del contrato: el validador de respuestas no rechaza ninguna. El check de contrato pasa: TypeSpec compila, el OpenAPI generado está al día y `oasdiff` no encuentra cambios incompatibles. Schemathesis no encuentra fallas en ninguna de las 38 operaciones, ni como administrador ni sin token. Cada migración se baja y se vuelve a subir dejando el esquema idéntico |
| Pruebas no funcionales | axe no encuentra violaciones de WCAG 2.1 A ni AA en ninguna página, en ninguno de los dos idiomas. Ninguna página se desplaza en horizontal en 360 px ni en tableta, y los controles principales quedan dentro de la pantalla. El mapa muestra el índice en menos de 3 s y cada paso de la barra tarda menos de 500 ms con 4G emulada |
| Sistema | Los cinco flujos de aceptación pasan en una corrida completa desde servicios vacíos, sin reintentos, contra las ramas que se van a entregar |
| Aceptación | Cada criterio de SPMP 6.4 se cumple con su método (2.1.4). En las sesiones de usabilidad, al menos 4 de 5 personas encuentran la colonia de mayor riesgo en menos de 30 s (NFR1) y cambian de fenómeno o de día en 2 clics o menos (NFR2). No queda abierta ninguna anomalía de criticidad crítica ni alta (2.3.1) |

Las anomalías de criticidad media o baja no impiden aprobar un nivel si quedan registradas y el especialista de pruebas las acepta como riesgo conocido en el informe del nivel.

#### 2.5.2 Criterios de suspensión y requisitos de reanudación

Suspender evita gastar tiempo en pruebas cuyos resultados no serían válidos. La suspensión la decide el especialista de pruebas y queda registrada en un issue.

| Se suspende cuando | Se suspende | Se reanuda cuando |
| --- | --- | --- |
| Falla el check de contrato, o el paquete del contrato no se puede instalar | Todos los niveles: sin contrato válido no hay referencia contra la que verificar | El check de contrato pasa y la versión publicada se instala en la API y la web |
| No arranca alguno de los servicios de prueba (PostGIS, Keycloak o Mailpit) o la imagen fijada no se puede descargar | Integración de la API, web y sistema | Los servicios arrancan y pasan su prueba de salud |
| Keycloak no permite iniciar sesión con los usuarios de prueba | Integración de la web, sistema y aceptación | Un inicio de sesión de prueba funciona |
| Más del 20 % de los casos de un nivel falla tras un cambio | Ese nivel y los siguientes | Se corrige la causa y la prueba de humo pasa |
| Una prueba falla de forma intermitente | Se suspende la confianza en esa suite: sus resultados no cuentan para aprobar | La causa se corrige y la suite pasa en tres corridas seguidas (2.3.1) |
| Una anomalía crítica deja inservible un flujo de aceptación | Sistema y aceptación | La anomalía se corrige con su prueba de regresión |

**Prueba de humo para reanudar.** Antes de volver a correr un nivel completo se corren, en este orden: `GET /health` de la API y la página `/dashboard` de la web, que comprueba la API desde el servidor y desde el navegador; el primer caso de las pruebas de sistema (un administrador define y publica un fenómeno y el mapa lo pinta); y la suite unitaria del componente afectado. Si la prueba de humo pasa, se corre el nivel completo; si no, la suspensión sigue.

#### 2.5.3 Personal y entrenamiento

El personal es el de 1.5.5 y no se necesita personal adicional. La dedicación estimada, dentro de las 70 h de WP7 y del tiempo de implementación de cada integrante, es:

| Persona | Dedicación a pruebas |
| --- | --- |
| Alejandro Labourdette | Alta: niveles de sistema, contrato y no funcionales, informes y aceptación |
| Carolina Chi | Media: pruebas de componente e integración de lo que implementa |
| Dulce Navarro | Baja: trazabilidad y sesiones de usabilidad |
| Edgar Torres | Baja: revisión de pruebas contra el diseño y el contrato |

Cada integrante que escriba o mantenga pruebas debe conocer lo siguiente antes de hacerlo. La formación es autodidacta, con la guía de cada repositorio, y se acompaña con revisión por pares en los primeros pull requests.

| Tema | Quién | Material |
| --- | --- | --- |
| Vitest y las pruebas de integración de la API: bases aisladas, usuarios de prueba, validación de respuestas | Quien implementa en la API | `api/AGENTS.md`; `tests/support/` |
| Playwright: selectores accesibles, API simulada, lectura de trazas (`npx playwright show-trace`) | Quien implementa en la web; especialista de pruebas | `web/AGENTS.md`; `tests/e2e/mock-api.ts` |
| Testcontainers y Docker Compose: arranque y limpieza de servicios | Quien implementa en la API; especialista de pruebas | `tests/global-setup.ts`; `system-tests/README.md` |
| El realm de Keycloak: clientes, usuarios de prueba, correo | Todo el equipo | `api/keycloak/`; ADR 0008 y 0028 |
| El contrato: TypeSpec, versiones del paquete, cambios incompatibles | Todo el equipo | `AGENTS.md` del sistema; `docs/release.md`; ADR 0002 y 0003 |
| Schemathesis: lectura de fallas y reproducción con `curl` | Especialista de pruebas | Documentación de Schemathesis; `tests/contract-fuzz/` |
| Accesibilidad: WCAG 2.1 AA y revisión manual con lector de pantalla | Especialista de pruebas; especialista en diseño | WCAG 2.1; `accessibility.spec.ts` |
| Clasificación de anomalías con IEEE 1044 | Especialista de pruebas | 2.3.1 de este plan |

#### 2.5.4 Riesgos y contingencias

Riesgos para el plan de pruebas, con su contingencia. Los riesgos del proyecto en general están en SPMP 5.4.

| Riesgo | Probabilidad | Impacto | Contingencia |
| --- | --- | --- | --- |
| El hosting no se decide antes de la entrega, y no se puede demostrar el sistema desplegado ni probar HTTPS, instalación en producción y disponibilidad | Alta | Alto | Se demuestra sobre el ambiente de pruebas de sistema, que instala todo desde la documentación; el criterio «desplegado y accesible» queda como condición pendiente en el acta, con fecha |
| Con teselas reales y la partición completa de la ZMG, el mapa tarda más de 3 s en 4G (NFR5) | Media | Medio | Se mide con la partición y el mapa base de producción en cuanto existan (2.5.5). Si no se cumple: simplificar la geometría de las colonias según el zoom, servirla como teselas vectoriales o cargar el mapa base después del índice |
| Una prueba inestable resta confianza a una suite | Media | Medio | Se trata como anomalía (2.3.1); las suites no usan reintentos, así que la inestabilidad se nota en cuanto aparece |
| Un cambio en la API o la web rompe un flujo que solo se ve integrado | Media | Alto | Pruebas de sistema diarias contra `develop`; antes de pasar a `main`, la corrida de sistema debe pasar (2.3.2) |
| La API simulada de la web se aparta del comportamiento real de la API | Media | Medio | La simulación está tipada con el contrato; las pruebas de sistema ejercitan los mismos flujos contra la API real |
| Una versión nueva de una herramienta o imagen cambia resultados | Baja | Medio | Versiones fijadas; se actualizan de forma deliberada y con al menos dos semanas desde su publicación |
| Falta tiempo antes de la entrega para todas las pruebas pendientes | Alta | Medio | Se prioriza por nivel de integridad: primero lo de nivel 3 y la aceptación; lo pendiente queda en 2.5.5 con su fecha y en el informe maestro |
| Pocas personas disponibles para las sesiones de usabilidad | Media | Medio | Se usan cinco personas ajenas al equipo, del CINVESTAV o conocidos, con una guía de tareas fija; si no se reúnen cinco, se informa con las que haya y se marca NFR1 como no concluyente |
| Las cuotas del servicio de correo (Gmail, ADR 0027) limitan las pruebas de avisos en producción | Baja | Bajo | Las pruebas usan Mailpit; en producción, el límite diario está probado (`index-alerts.e2e-spec.ts`) |

#### 2.5.5 Tareas de prueba restantes

Lo que queda por hacer después de la línea base de la versión 1.0, en orden de prioridad.

| Tarea | Motivo | Responsable | Fecha objetivo |
| --- | --- | --- | --- |
| Fijar en la API la versión del contrato que documenta el 400 de la plantilla, para que el fuzzing de contrato pase en CI | Anexo C, anomalía 8 | Especialista de pruebas | Al publicarse la versión del contrato |
| Sesiones de usabilidad con cinco personas (NFR1, NFR2) y revisión con lector de pantalla | Aceptación; axe solo cubre lo automatizable | Dulce Navarro y especialista de pruebas | 11/dic/2026 |
| Prueba de volumen: el mapa, el recálculo y la reconstrucción del historial con la partición completa de la ZMG y un CSV de 10,000 filas | Riesgo sobre NFR5 (2.5.4); hoy las pruebas usan pocas colonias | Especialista de pruebas | Sprint posterior a la entrega |
| Pruebas en WebKit (Safari) y Firefox, al menos del mapa, el reporte y el registro | NFR4 pide navegadores actuales; hoy solo se prueba Chromium | Especialista de pruebas | Sprint posterior a la entrega |
| Auditoría de dependencias y análisis estático de seguridad en CI | Seguridad (NFR8 a NFR10) | Especialista en implementación | Sprint posterior a la entrega |
| Reglas de arquitectura en CI con dependency-cruiser | Desviación de 2.3.3 | Especialista en diseño | Sprint posterior a la entrega |
| Links de OpenAPI en el contrato para las pruebas con estado de Schemathesis | Hoy la mayoría de los identificadores generados no encuentran datos | Especialista en diseño | Sprint posterior a la entrega |
| Prueba de instalación en producción, HTTPS y monitoreo de disponibilidad (NFR13) | Depende del hosting | Especialista en implementación | Primer despliegue |
| Pruebas de lo marcado «Previsto» en el SRS, al construirse | 1.2.2 | Quien lo implemente | Con cada historia |

## 3. General

### 3.1 Glosario

| Término | Definición |
| --- | --- |
| Anomalía | Cualquier condición que se aparta de lo esperado según los requisitos, el diseño, el contrato o la experiencia de uso (IEEE 1044) |
| API simulada | Servidor de pruebas de la web (`tests/e2e/mock-api.ts`) que responde como la API según el contrato, con estado que cada caso configura |
| axe | Motor de reglas de accesibilidad que comprueba la parte automatizable de WCAG |
| Contrato | El OpenAPI generado desde `contracts/main.tsp`, que la API implementa y los clientes consumen |
| Cobertura | Porcentaje de sentencias, ramas, funciones y líneas del código que ejecutan las pruebas |
| Fuzzing de contrato | Pruebas que generan solicitudes válidas e inválidas desde el contrato y comprueban cada respuesta contra él |
| Mailpit | Servidor SMTP de pruebas que captura el correo sin entregarlo y lo expone por una API |
| Nivel de integridad | Grado de importancia de un componente según la consecuencia de que falle, que fija la intensidad de sus pruebas |
| Prueba de regresión | Prueba que reproduce una anomalía corregida para que no vuelva |
| Prueba de sistema | Prueba del sistema completo, sin simular ningún componente |
| Testcontainers | Biblioteca que levanta contenedores de Docker para una corrida de pruebas |
| Trinquete | Umbral que solo sube: la cobertura mínima exigida se ajusta a la medida cuando esta sube |

Los términos del dominio (fenómeno, colonia, partición, índice, cálculo, suavizado) están en `docs/domain.md` y en SRS 1.4.

### 3.2 Procedimientos de cambio e historial

Este plan se cambia con un pull request en el repositorio del sistema que actualiza la tabla de historial de cambios. Un cambio de niveles de integridad, de niveles de prueba, de herramientas o de criterios de aceptación cambia la versión menor (1.1, 1.2...) y requiere la aprobación de quienes firman. Las correcciones de redacción no cambian la versión. Los anexos B a D se actualizan con cada informe maestro.

El historial está al inicio del documento.

## Anexo A. Matriz de trazabilidad

Requisitos del SRS 3.1 y las pruebas que los verifican. Las rutas son relativas a cada repositorio. «Sistema» se refiere a los casos de `system-tests/tests/acceptance.spec.ts`, numerados en orden.

| Requisito | Componente (unitarias) | Integración de la API | Integración de la web | Sistema y no funcionales |
| --- | --- | --- | --- | --- |
| FR1 Mapa de los cuatro municipios | web `map-view.test.ts`, `region-colors.test.ts` | `regions.e2e-spec.ts` | `home-map.spec.ts` | Sistema 1; `responsive.spec.ts` |
| FR2 Mapa de calor | web `color-scale.test.ts`, `index-color-stops.test.ts` | `phenomenon-index-reading.e2e-spec.ts` | `home-map.spec.ts` | Sistema 1 y 3 |
| FR3 Elegir categoría y fenómeno | API `category.spec.ts`; web `category-copy.test.ts` | `categories.e2e-spec.ts` | `home-map.spec.ts`, `categories.spec.ts` | Sistema 1 |
| FR4 Cambiar de capa | - | `phenomenon-index-reading.e2e-spec.ts` | `home-map.spec.ts` | - |
| FR5 Agregar fenómenos | API `phenomenon.entity.spec.ts`; web `definition-issues.test.ts`, `characteristic-draft.test.ts`, `weighting-tree.test.ts` | `phenomena.e2e-spec.ts`, `choice-characteristic-migration.e2e-spec.ts` | `phenomena.spec.ts` | Sistema 1 |
| FR6 a FR8 Fenómenos iniciales | Son datos que define el administrador con FR5 y FR17; se verifican con esos requisitos y en la demostración con datos sintéticos | | | |
| FR9 Barra temporal | API `phenomenon-index-rebuild.steps.spec.ts` | `phenomenon-index-reading.e2e-spec.ts`, `index-history-rebuild.e2e-spec.ts` | `home-map.spec.ts` | Sistema 4; `performance.spec.ts` |
| FR10 Detalle de colonia | - | `phenomenon-index-reading.e2e-spec.ts` | `home-map.spec.ts` | - |
| FR11 Historial de avisos | - | `index-alerts.e2e-spec.ts` | `notification-history.spec.ts` | - |
| FR12 Notificaciones por correo | API `index-alert-rule.spec.ts`, `index-worsened.mail.spec.ts`, `subscription.spec.ts`, `unsubscribe-token.spec.ts`, `index-alert.jobs.spec.ts`; web `notification-settings.test.ts`, `subscription-regions.test.ts`, `index-trend.test.ts` | `index-alerts.e2e-spec.ts`, `subscriptions.e2e-spec.ts`, `mail.e2e-spec.ts` | `subscriptions.spec.ts`, `phenomena.spec.ts` | Sistema 2 y 3 |
| FR13 Carga de datos | API `incident-report-csv.spec.ts`; web `load-copy.test.ts` | `incident-report-loads.e2e-spec.ts`, `index-history-rebuild.e2e-spec.ts` | `incident-report-loads.spec.ts` | Sistema 4 |
| FR14 Cuentas y roles | API `account.entity.spec.ts`, `authorization.guard.spec.ts`, `contract-roles.spec.ts`, `keycloak-identity-provider.spec.ts`, `access-token-verifier.spec.ts`; web `account-filters.test.ts`, `role.test.ts`, `tokens.test.ts`, `return-path.test.ts` | `accounts.e2e-spec.ts`, `account-profile.e2e-spec.ts`, `account-locale.e2e-spec.ts`, `set-role-by-operator.e2e-spec.ts` | `accounts.spec.ts`, `account-filters.spec.ts`, `account-profile.spec.ts`, `email.spec.ts`, `header.spec.ts` | Sistema 2 y 5 |
| FR15 API pública | - | `phenomenon-index-reading.e2e-spec.ts`; fuzzing de contrato sin token | - | - |
| FR16 Datos sintéticos | Fuera del producto (1.2.2); su entrada es FR13 | | | |
| FR17 Configuración de la ponderación | API `weighting-expression.sql.spec.ts`, `refresh-schedule.spec.ts`, `phenomenon.entity.spec.ts`; web `weighting-tree.test.ts`, `index-smoothing.test.ts`, `refresh-interval.test.ts` | `phenomenon-index.e2e-spec.ts`, `index-recomputation.e2e-spec.ts`, `index-smoothing-migration.e2e-spec.ts`, `phenomena.e2e-spec.ts` | `phenomena.spec.ts` | Sistema 1 y 3 |
| FR18 Buzón de quejas | API `incident-report.spec.ts`; web `report-draft.test.ts`, `report-copy.test.ts`, `formal-complaint.test.ts` | `incident-reports.e2e-spec.ts` | `incident-reports.spec.ts` | Sistema 2 |
| FR19 Telegram | Eliminado | | | |
| FR20 Editar las colonias | API `partition-change.spec.ts`, `initial-partition.sources.spec.ts`; web `partition-ops.test.ts`, `partition-draft.test.ts`, `region-copy.test.ts` | `regions.e2e-spec.ts` | `regions.spec.ts` | `responsive.spec.ts` |
| NFR1 y NFR2 Usabilidad | - | - | `home-map.spec.ts` (cambio de fenómeno y de día en un paso) | Sesiones con cinco personas en la aceptación |
| NFR3 Accesibilidad | - | - | `accessibility.spec.ts` (todas las páginas, ambos idiomas); `home-map.spec.ts` (rayado de «Sin dato») | - |
| NFR4 Adaptabilidad | - | - | `responsive.spec.ts` (360 px, tableta vertical y horizontal) | - |
| NFR5 Desempeño del mapa | - | - | `performance.spec.ts` | Anexo D |
| NFR6 Correo en 15 minutos | API `index-alert.jobs.spec.ts` | `index-alerts.e2e-spec.ts` | - | Sistema 3 |
| NFR7 Extensibilidad | - | `phenomena.e2e-spec.ts` | `phenomena.spec.ts` | Sistema 1 (un fenómeno nuevo sin cambio de código) |
| NFR8 Privacidad de reportes | API `incident-report.spec.ts` | `incident-reports.e2e-spec.ts`, `incident-report-loads.e2e-spec.ts` | `incident-reports.spec.ts` | - |
| NFR9 Datos de suscriptores | API `subscription.spec.ts` | `subscriptions.e2e-spec.ts` | `subscriptions.spec.ts` | - |
| NFR10 Acceso por rol | API `contract-roles.spec.ts`, `authorization.guard.spec.ts`, `bearer-auth.spec.ts` | Cada `*.e2e-spec.ts` prueba el rol mínimo y uno menor; fuzzing de contrato sin token | `phenomena.spec.ts`, `accounts.spec.ts` | - |
| NFR11 Fecha del cálculo | web `index-trend.test.ts` | `phenomenon-index-reading.e2e-spec.ts` | `home-map.spec.ts` | - |
| NFR12 Rastreo de cálculos | - | `phenomenon-index.e2e-spec.ts` | - | - |
| NFR13 Disponibilidad | Fuera de alcance hasta tener hosting (2.1.5) | | | |
| NFR14 Mantenimiento | - | `migrations.e2e-spec.ts`; check de contrato | - | Pruebas de sistema (instalación automática desde la documentación) |
| Contrato | API `contract-error.filter.spec.ts`, `reject-nul-characters.spec.ts` | Validación de respuestas en todos los `*.e2e-spec.ts`; `contract.fuzz-spec.ts` | Tipos generados del contrato | `contract.yml` (compilación, generado al día, `oasdiff breaking`) |

## Anexo B. Inventario de pruebas y cobertura

Corridas del 9 y 10/dic/2026 sobre las ramas `test/master-test-plan` de los tres repositorios, en un equipo local con Docker, con los mismos comandos que CI.

| Suite | Comando | Archivos | Casos | Resultado |
| --- | --- | --- | --- | --- |
| API, unitarias e integración | `bun run test:coverage` | 48 | 568 | 568 pasan |
| API, fuzzing de contrato | `bun run test:contract-fuzz` | 1 | 2 (8,934 solicitudes generadas sobre 38 operaciones) | Pasan con el contrato corregido (anexo C, anomalía 8), en 1 min |
| Web, unitarias | `bun run test:coverage` | 34 | 219 | 219 pasan |
| Web, navegador | `bun run test:e2e` | 18 | 160 | 160 pasan, en 3.5 min |
| Sistema | `bun run test` en `system-tests/` | 1 | 5 | 5 pasan, en 1 min más el arranque del sistema |
| Contrato | workflow `contract.yml` | - | 3 comprobaciones | Pasan |
| **Total** | | **102** | **954 casos** | **Todos pasan** |

| Componente | Sentencias | Ramas | Funciones | Líneas | Umbral (las cuatro) |
| --- | --- | --- | --- | --- | --- |
| API | 98.05 % | 93.57 % | 98.23 % | 98.37 % | 97, 92, 97 y 97 % |
| Web (módulos de lógica) | 92.24 % | 92.60 % | 92.62 % | 92.02 % | 91 % |

Antes de esta línea base la cobertura de la API era de 92.68, 87.38, 95.02 y 92.91 % y la de la web, de 64.54 % en sentencias; ninguna se medía en CI. La cobertura de la web se mide sobre los módulos de TypeScript (`src/**/*.ts`); los componentes de React se cubren con las pruebas en navegador.

## Anexo C. Anomalías de la línea base

Anomalías encontradas al completar las suites el 9 y 10/dic/2026. Todas están corregidas con su prueba de regresión.

| N.º | Anomalía | Nivel que la encontró | Criticidad | Corrección y regresión |
| --- | --- | --- | --- | --- |
| 1 | Las pruebas del suavizado del índice fallaban de forma intermitente bajo carga: medían el tiempo con el reloj del proceso y no con el de la base de datos | Integración (API) | Media (prueba inestable) | El ayudante de pruebas mide desde `clock_timestamp()`; reproducida 3 de 3 bajo carga antes y 0 de 3 después |
| 2 | Un código de error como `constructor` o `toString` mostraba el prototipo del objeto de textos en lugar del mensaje genérico | Componente (web) | Baja | Búsqueda solo en claves propias; pruebas en `report-copy`, `subscription-copy` y `phenomenon-copy` |
| 3 | En un teléfono de 360 px, la cabecera de visitante dejaba «Registrarse» sola en una tercera fila | No funcional, adaptabilidad (web) | Baja | La fila de idioma e inicio de sesión comparte renglón; caso en `responsive.spec.ts` |
| 4 | En 360 px, el correo de la cuenta quedaba cortado junto al botón «Cambiar correo» | No funcional, adaptabilidad (web) | Media | El botón pasa abajo cuando no cabe; `responsive.spec.ts` y `account-profile.spec.ts` |
| 5 | Una solicitud sin cuerpo a una operación que lo requiere respondía 415, que el contrato no documenta | Fuzzing de contrato (API) | Media | Responde 400 `invalid_request`; `categories.e2e-spec.ts` y `contract-error.filter.spec.ts` |
| 6 | El carácter NUL en un texto llegaba a PostgreSQL y respondía 500 | Fuzzing de contrato (API) | Alta | Se rechaza con 400 antes del validador; `reject-nul-characters.spec.ts` y `categories.e2e-spec.ts` |
| 7 | El 404 de la plantilla CSV se enviaba como `text/csv` en lugar del JSON de error del contrato | Fuzzing de contrato (API) | Media | Solo la plantilla es CSV; `incident-report-loads.e2e-spec.ts` |
| 8 | `getIncidentReportLoadTemplate` no documentaba el 400 de un identificador fuera de int32 | Fuzzing de contrato (contrato) | Baja | Se agrega al contrato. La API lo verifica cuando fije la versión del paquete que lo incluye |
| 9 | La ruta de regreso después de iniciar sesión aceptaba caracteres de control | Componente (web) | Baja (no explotable: Auth.js antepone el origen) | Se rechazan; `return-path.test.ts` |

**Observación sin anomalía.** Mientras corre la reconstrucción del historial tras una carga CSV, la barra temporal se oculta y vuelve con la siguiente consulta periódica del mapa, hasta un minuto después. Es el comportamiento previsto; se anota por si el cliente prefiere un aviso de «historial en reconstrucción».

## Anexo D. Mediciones no funcionales

| Requisito | Medición | Meta | Resultado |
| --- | --- | --- | --- |
| NFR5, mapa con 4G | Desde el inicio de la navegación hasta el primer cuadro en que el mapa, quieto, pinta el índice; tres corridas, caché vacía, perfil «Fast 4G», mapa base en blanco | Menos de 3,000 ms | 2,458 a 2,494 ms |
| NFR5, paso de la barra temporal | Desde la tecla hasta el cuadro con los colores del nuevo cálculo; ocho pasos, tres corridas, con 4G | Menos de 500 ms | 24 a 180 ms |
| NFR6, correo de aviso | Desde que se guarda el cambio que provoca el recálculo hasta que el correo llega a Mailpit, en las pruebas de sistema | 15 minutos o menos | Segundos |
| NFR3, accesibilidad | Violaciones de axe (WCAG 2.1 A y AA) en 14 páginas, en inglés y en español | 0 | 0 |
| NFR4, adaptabilidad | Páginas con desplazamiento horizontal o controles fuera de pantalla, en 360x740, 768x1024 y 1024x768 | 0 | 0, tras corregir las anomalías 3 y 4 |

**Riesgo sobre NFR5.** El margen del tiempo de mapa es de unos 0.5 s con el mapa base en blanco. Con teselas reales, su descarga se suma; el riesgo se revisará en cuanto se decida el mapa base de producción, midiendo con él.

## Anexo E. Técnicas de diseño de pruebas con ejemplos

Cómo se aplica cada técnica de 1.5.6 en el proyecto, con casos reales. Las rutas son de la API salvo que se indique otra cosa.

**Partición de equivalencia.** El dominio de una entrada se divide en clases que el sistema debe tratar igual, y se prueba un representante de cada una.

| Entrada | Clases | Caso |
| --- | --- | --- |
| Fecha de un incidente (FR18) | Hoy o antes (válida); mañana o después (inválida) | `incident-reports.e2e-spec.ts`: «accepts an incident that took place today, and refuses one dated tomorrow» |
| Colonias de una suscripción (FR12) | Todas; lista de colonias vigentes; lista vacía; colonia que no está en la partición vigente | `subscriptions.e2e-spec.ts`: «follows all its regions...», «refuses an empty list of regions...», «refuses a region that is not in the current partition...» |
| Quien llama a una operación (NFR10) | Sin token; token de otra audiencia; rol menor al mínimo; rol mínimo; rol mayor | Cada `*.e2e-spec.ts`; `access-token-verifier.spec.ts`; `contract-roles.spec.ts` |
| Valor de una característica de opción en el índice (FR17) | Opción vigente; opción retirada; opción desconocida; sin valor | `phenomenon-index.e2e-spec.ts`: «weighs a category option by its current weight, retired options included, and an unknown option as no value» |

**Análisis de valores límite.** Se prueban los extremos de cada rango y los valores justo fuera de él.

| Regla | Límites probados | Caso |
| --- | --- | --- |
| Intervalo de recálculo de 5 a 43,200 minutos (ADR 0015) | 4 y 43,201 se rechazan; 43,200 se acepta | `phenomena.e2e-spec.ts`: «refuses a refresh interval under 5 minutes or over 30 days»; `phenomenon.entity.spec.ts` |
| Puntos de color: de 2 a 7, estrictamente monótonos (FR2) | 1 y 8 puntos se rechazan; [0, 10, 5] se rechaza por cambiar de dirección | `phenomena.e2e-spec.ts`: «refuses index color stops that are not strictly monotonic, or fewer than 2 or more than 7» |
| Ventana de aviso al menos igual al intervalo, y a lo más 10,080 minutos (ADR 0029) | Ventana igual al intervalo se acepta; un minuto menos se rechaza | `phenomenon.entity.spec.ts`: «but accept a window equal to the interval...» |
| CSV de hasta 10,000 filas y 5 MiB (FR13) | 10,000 filas se aceptan y 10,001 se rechazan; un archivo de 6 MiB se rechaza con su propio código | `incident-report-csv.spec.ts`: «refuses more rows than a load takes, and takes exactly that many»; `incident-report-loads.e2e-spec.ts`: «refuses a file over the size limit with its own code» |
| Identificadores enteros de 32 bits en la ruta | 2,147,483,648 se rechaza con 400 | Fuzzing de contrato (anexo C, anomalía 8) |
| Suavizado: vida media de 1 minuto a un año | Menor a 1 minuto, mayor a un año o no entera se rechaza | `phenomena.e2e-spec.ts`: «refuses a half-life under 1 minute, over a year or not whole...» |

**Tabla de decisión.** La regla de aviso (FR12, ADR 0029) combina condiciones; cada columna es un caso de `index-alerts.e2e-spec.ts` o de `index-alert-rule.spec.ts`.

| Condición | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| La colonia tiene índice | Sí | No | Sí | Sí | Sí | Sí |
| Empeoró al menos el umbral frente al mejor valor de la ventana | Sí | - | No | Sí | Sí | Sí |
| Alcanza el punto de color mínimo, si hay | Sí | - | - | No | Sí | Sí |
| El cálculo anterior es comparable (misma partición y función) | Sí | - | - | - | No | Sí |
| Ya se avisó y no empeoró más el umbral ni pasó una ventana | No | - | - | - | - | Sí |
| **Se avisa** | **Sí** | No | No | No | No | No |

**Transición de estados.** El ciclo de vida del fenómeno (borrador, publicado, archivado) se prueba en cada transición permitida y prohibida: publicar sin categoría, sin función completa o sin puntos de color se rechaza; un borrador o un archivado no admite reportes ni se recalcula (`phenomena.e2e-spec.ts`, `phenomenon-index.e2e-spec.ts`: «leaves a draft or an archived phenomenon alone»). Igual se prueban la suscripción (crear, cambiar colonias, darse de baja con el enlace del correo, que después ya no sirve) y la reconstrucción del historial (en espera, en curso, al día).

**Pruebas basadas en propiedades.** Schemathesis genera solicitudes desde el contrato y comprueba propiedades que deben cumplirse para cualquier entrada: nunca un 5xx, solo códigos y tipos de contenido documentados, cuerpos conformes al esquema, rechazo de datos inválidos y del acceso sin token. Con semilla fija (829), una corrida es reproducible.

**Adivinación de errores.** Casos que nacen de la experiencia con fallas típicas: el carácter NUL en un texto (PostgreSQL no lo admite), códigos de error con nombres de propiedades de JavaScript como `constructor`, caracteres `%` y `_` en una búsqueda (comodines de SQL; `accounts.e2e-spec.ts`: «takes % and _ in the text literally»), concurrencia entre un reporte y un recálculo (`phenomenon-index.e2e-spec.ts`: «waits for a report being filed, and counts it»), y relojes desfasados entre el proceso y la base de datos (anexo C, anomalía 1).

**Pruebas estructurales.** La cobertura de ramas (anexo B) guía qué caminos faltan, por ejemplo las fallas de Keycloak (401, 403, 409 y 502 en `keycloak-identity-provider.spec.ts`) y los caminos de error del filtro de errores del contrato (`contract-error.filter.spec.ts`).

## Anexo F. Especificación de los casos clave

Casos de los componentes de nivel de integridad 3 y de los flujos de aceptación, con identificador. Cada uno lo ejecuta el caso automatizado indicado, cuyo código es el procedimiento. Prefijos: IDX, índice; AVS, avisos; AUT, autorización; PRV, privacidad; CTR, contrato; CSV, carga de datos; SIS, sistema.

| ID | Requisito | Precondición y entrada | Resultado esperado | Caso automatizado |
| --- | --- | --- | --- | --- |
| IDX-01 | FR2, FR17 | Fenómeno publicado con función `count`; colonias sin reportes | Cada colonia vigente tiene fila; el conteo y la suma son 0 y la media es nula | `phenomenon-index.e2e-spec.ts`: «gives every current region a row...» |
| IDX-02 | FR17 | Función que divide entre la población; colonia con población 0 | La colonia queda sin índice, no con un error ni un infinito | «gives no index where the function divides by a population of 0» |
| IDX-03 | FR17 | Suavizado con vida media; varios cálculos | El índice anterior conserva la mitad de su peso por vida media, sin importar cuántos cálculos hubo | «keeps half of the previous index per half-life, however many computations it took» |
| IDX-04 | NFR12 | Un cálculo | Guarda cuándo empezó, la revisión del fenómeno y la versión de las colonias | «records when the computation started, and the revision and partition version it used» |
| IDX-05 | NFR13 | Un cálculo que falla a la mitad | Se conserva el cálculo anterior completo | «keeps the previous computation when the new one fails part way» |
| IDX-06 | FR9 | Cálculos de más de 7 días | Se conservan todos los de los últimos 7 días y antes solo el último de cada día, en hora de la Ciudad de México | «keeps every snapshot of the last 7 days...» |
| IDX-07 | FR20 | Dos colonias fusionadas en una versión nueva | Los reportes de la colonia retirada cuentan en la que la absorbió | «counts the reports of a merged region in the region that absorbed it...» |
| AVS-01 | FR12 | Colonia que empeora el umbral dentro de la ventana | Se registra un aviso, con el mejor valor de la ventana como anterior, y se encola su envío | `index-alerts.e2e-spec.ts`: «records a worsening once...» |
| AVS-02 | FR12 | Colonia ya avisada que sigue mal sin empeorar más | No se vuelve a avisar hasta que empeora el umbral o pasa una ventana | «notifies the region again only once it worsens by the threshold beyond its notified value» |
| AVS-03 | FR12 | Puntos de color decrecientes | Empeorar significa bajar | «goes down when the color stops decrease» |
| AVS-04 | FR12, NFR6 | Varias cuentas suscritas a colonias avisadas | Cada cuenta recibe un solo correo, la peor colonia primero, en su idioma | «mails each account following an alerted region once, the worst first, in its language» |
| AVS-05 | FR12 | Enlace de baja del correo, sin sesión | La suscripción se borra una vez; una firma o secreto incorrecto da 404 | `subscriptions.e2e-spec.ts`: «deletes the subscription without signing in, once»; «answers 404 for a wrong signature...» |
| AUT-01 | NFR10 | Cada operación del contrato que exige token | Declara un rol mínimo conocido | `contract-roles.spec.ts`: «states a known minimum role for every operation that needs a token» |
| AUT-02 | FR14 | Administrador que intenta cambiar su propio rol | Se rechaza | `accounts.e2e-spec.ts`: «does not let an admin change their own role» |
| AUT-03 | FR13, NFR10 | Usuario con rol `user` que intenta una carga CSV | Se rechaza con 403 | `incident-report-loads.e2e-spec.ts`: «is for analysts and admins only» |
| PRV-01 | NFR8 | Una queja enviada | Se guarda tal como se envió, solo con colonia y fecha (el contrato no tiene campos de ubicación ni hora), y la respuesta no incluye autor | `incident-reports.e2e-spec.ts`: «stores the report as filed... and no author» |
| PRV-02 | NFR8 | Analista que consulta las quejas de un fenómeno | Ve todas, sin sus autores; cada persona ve solo las suyas | «shows analysts and admins every report, newest first, without their authors»; «shows only the caller's reports...» |
| PRV-03 | NFR9 | Cuenta que se borra | Se borran sus suscripciones y sus colonias | `subscriptions.e2e-spec.ts`: «takes its subscriptions and their regions with it» |
| CTR-01 | Contrato | 8,934 solicitudes generadas sobre las 38 operaciones | Ninguna respuesta 5xx ni fuera del contrato | `contract.fuzz-spec.ts` |
| CTR-02 | Contrato | Texto con el carácter NUL | 400 `invalid_request`, no 500 | `categories.e2e-spec.ts`: «with the NUL character in its text is refused...» |
| CSV-01 | FR13 | CSV con una fila incorrecta | No se guarda ninguna fila y se listan todos los problemas con su línea y columna | `incident-report-loads.e2e-spec.ts`: «loads nothing when a row is wrong, and lists every problem» |
| CSV-02 | FR13 | El mismo archivo dos veces | La segunda carga se rechaza | «refuses the same file twice» |
| SIS-01 | FR5, FR17, NFR7 | Administrador en el navegador | Define un fenómeno nuevo con característica, función, colores, regla de aviso y denuncia formal, lo publica y el mapa lo pinta en 0 | `acceptance.spec.ts`, caso 1 |
| SIS-02 | FR14, FR18, FR12 | Persona nueva en un navegador en inglés | Se registra, confirma su correo, la cuenta queda en inglés, sigue el fenómeno, envía una queja y ve dónde hacer la denuncia formal | `acceptance.spec.ts`, caso 2 |
| SIS-03 | FR2, FR12, NFR6 | Recálculo tras la queja | El mapa pinta 1 en la colonia de la queja y la persona recibe el correo de empeoramiento con su enlace de baja | `acceptance.spec.ts`, caso 3 |
| SIS-04 | FR13, FR9 | Analista carga un CSV con reportes de días pasados | Se cargan los tres reportes, se reconstruye el historial y el mapa pinta las colonias cargadas | `acceptance.spec.ts`, caso 4 |
