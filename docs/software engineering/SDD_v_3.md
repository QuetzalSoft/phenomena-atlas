![QuetzalSoft](media/quetzalsoft-logo.png)

**DESCRIPCIÓN DE DISEÑO DEL SOFTWARE**

**Phenomena Atlas**

Sistema de Alerta Temprana del Área Metropolitana de Guadalajara

Conforme a IEEE Std 1016-1998

**Quetzal Soft**

Alejandro Labourdette

Carolina Chi

Dulce Navarro

Edgar Torres

Cliente: CINVESTAV Unidad Guadalajara (IPN)

Última actualización 9 de diciembre de 2026

**Revisiones**

| Fecha      | Nombre del archivo | Baseline                                                              | Evaluadores |
|------------|--------------------|-----------------------------------------------------------------------|-------------|
| 11/11/2026 | SDD_v_1.md         | v1.0, línea base inicial                                              | Por asignar |
| 28/11/2026 | SDD_v_2.md         | v2.0, alineada con lo implementado y los ADR 0001 a 0017              | Por asignar |
| 09/12/2026 | SDD_v_3.md         | v3.0, alineada con lo implementado, los ADR 0001 a 0033 y el SRS 3.1  | Por asignar |

Las versiones 1.0 y 2.0 se conservan sin cambios en `SDD_v_1.md` y
`SDD_v_2.md`. Esta versión reemplaza como referencia vigente a la 2.0.

**Índice**

- [1. Introducción](#1-introducción)
  - [1.1 Propósito](#11-propósito)
  - [1.2 Alcance](#12-alcance)
  - [1.3 Acrónimos y definiciones](#13-acrónimos-y-definiciones)
- [2. Referencias](#2-referencias)
- [3. Descripción de la descomposición](#3-descripción-de-la-descomposición)
  - [3.1 Visión general y estilos de arquitectura](#31-visión-general-y-estilos-de-arquitectura)
  - [3.2 Descomposición en módulos](#32-descomposición-en-módulos)
  - [3.3 Despliegue](#33-despliegue)
  - [3.4 Modelo de datos](#34-modelo-de-datos)
  - [3.5 Componentes por requisito de comportamiento](#35-componentes-por-requisito-de-comportamiento)
  - [3.6 Casos de uso](#36-casos-de-uso)
- [4. Descripción de dependencias](#4-descripción-de-dependencias)
  - [4.1 Dependencias entre módulos](#41-dependencias-entre-módulos)
  - [4.2 Dependencias entre procesos](#42-dependencias-entre-procesos)
  - [4.3 Dependencias de datos](#43-dependencias-de-datos)
- [5. Descripción de interfaces](#5-descripción-de-interfaces)
  - [5.1 API REST](#51-api-rest)
  - [5.2 Puertos internos del dominio](#52-puertos-internos-del-dominio)
  - [5.3 Interfaces externas](#53-interfaces-externas)
- [6. Diseño detallado](#6-diseño-detallado)
  - [6.1 Autenticación y autorización (Implementado)](#61-autenticación-y-autorización-implementado)
  - [6.2 Edición de datos de la cuenta (Implementado, ADR 0014)](#62-edición-de-datos-de-la-cuenta-implementado-adr-0014)
  - [6.3 Partición de regiones (Implementado, ADR 0010 y 0011)](#63-partición-de-regiones-implementado-adr-0010-y-0011)
  - [6.4 Fenómenos, categorías y función de ponderación (Implementado, ADR 0012, 0020 a 0022 y 0030)](#64-fenómenos-categorías-y-función-de-ponderación-implementado-adr-0012-0020-a-0022-y-0030)
  - [6.5 Cálculo del índice (Implementado, ADR 0016, 0018, 0021 y 0024)](#65-cálculo-del-índice-implementado-adr-0016-0018-0021-y-0024)
  - [6.6 Reportes de incidentes (Implementado, ADR 0013, 0030 y 0031)](#66-reportes-de-incidentes-implementado-adr-0013-0030-y-0031)
  - [6.7 Seguridad y privacidad](#67-seguridad-y-privacidad)
  - [6.8 Degradación y manejo de fallos](#68-degradación-y-manejo-de-fallos)
- [7. Trazabilidad con el SRS](#7-trazabilidad-con-el-srs)
- [8. Decisiones abiertas y riesgos de diseño](#8-decisiones-abiertas-y-riesgos-de-diseño)
  - [8.1 Decisiones cerradas desde la versión 2.0](#81-decisiones-cerradas-desde-la-versión-20)
  - [8.2 Decisiones abiertas](#82-decisiones-abiertas)
  - [8.3 Riesgos de diseño](#83-riesgos-de-diseño)
- [Anexo A. Modelo 4+1 y diagramas](#anexo-a-modelo-41-y-diagramas)
- [Anexo B. Cambios respecto de la versión 2.0](#anexo-b-cambios-respecto-de-la-versión-20)

**Lista de figuras**

- Figura 1. Arquitectura por capas y módulos (sección 3.1)
- Figura 2. Despliegue (sección 3.3)
- Figura 3. Modelo de datos (sección 3.4)
- Figura 4. Estados de un fenómeno (sección 3.5.1)
- Figura 5. Secuencia del cómputo del índice (sección 3.5.3)
- Figura 6. Secuencia de avisos por correo (sección 3.5.4)
- Figura 7. Secuencia de carga masiva y reconstrucción (sección 3.5.5)
- Figura 8. Casos de uso (sección 3.6)
- Figura 9. Secuencia de inicio de sesión y primera petición (sección 6.1)
- Figura 10. Secuencia de edición del perfil (sección 6.2)
- Figura 11. Secuencia de guardar una versión de la partición (sección 6.3)

## 1. Introducción

### 1.1 Propósito

Este documento describe el diseño de Phenomena Atlas: qué piezas lo
forman, cómo se relacionan y por qué se decidió así. Lo leen los cuatro
integrantes del equipo, el cliente y quien evalúe el proyecto.

La versión 3.0 distingue tres estados para cada elemento del diseño:

- **Implementado**: existe en el código de `api/`, `web/` o `contracts/` y tiene pruebas.
- **Parcial**: existe una parte; el texto dice cuál.
- **Previsto**: está decidido o pedido por el SRS, pero todavía no existe en el código.

El estado se refiere a la rama `develop` de los tres repositorios al 9 de
diciembre de 2026. Donde el texto dice "no verificado", la pieza no se
pudo comprobar leyendo el código y no se afirma que exista.

### 1.2 Alcance

Phenomena Atlas pinta, sobre un mapa del área metropolitana de
Guadalajara (Guadalajara, Zapopan, San Pedro Tlaquepaque y Tonalá), un
índice por región para cada fenómeno (por ejemplo, violencia de género o
calidad del agua). Los fenómenos se agrupan en categorías. El índice sale
de los reportes de incidentes que presentan las personas con cuenta o que
carga un analista desde un archivo CSV. Los administradores definen las
categorías, los fenómenos, la partición en regiones y las cuentas. El
diseño cubre:

- la API (NestJS, PostgreSQL con PostGIS) y sus trabajos en segundo plano (pg-boss);
- la aplicación web (Next.js y MapLibre GL JS);
- el contrato TypeSpec y OpenAPI que las une;
- la identidad (Keycloak), el cómputo periódico del índice y los avisos por correo.

La aplicación móvil queda fuera de esta versión; el contrato está pensado
para que pueda existir (ADR 0001).

### 1.3 Acrónimos y definiciones

El vocabulario del dominio está en `docs/domain.md` y manda sobre este
documento. El SRS y este documento usan palabras distintas para lo mismo;
la tabla las junta. Términos usados aquí:

| Término | Significado |
|---|---|
| ADR | Registro de decisión de arquitectura (`docs/adr/`) |
| Región (SRS: colonia) | Área del mapa con id entero estable, nombre y población |
| Reporte de incidente (SRS: queja o evento) | Declaración de una cuenta sobre un fenómeno en una región y una fecha |
| Fenómeno (SRS: fenómeno y capa) | Algo que el atlas mapea; se define con datos, no con código (ADR 0012). Cada fenómeno es una capa del mapa |
| Categoría | Grupo cerrado de fenómenos que el mapa muestra juntos; la gestionan los administradores (ADR 0020) |
| Característica | Campo que lleva cada reporte de un fenómeno |
| Función de ponderación | Árbol de expresión que convierte los reportes de una región en su índice |
| Índice | Valor que la función de ponderación da a cada región; puede suavizarse con su valor anterior (ADR 0021 y 0024) |
| Puntos de color | De 2 a 7 valores del índice que fija un administrador y que dan el color del mapa (ADR 0022) |
| Regla de aviso (SRS) | Umbral, ventana y piso opcionales de un fenómeno que deciden cuándo una región empeoró (ADR 0029) |
| Queja formal (SRS: mensaje de denuncia formal) | Texto y contactos que un fenómeno muestra al confirmar un reporte (ADR 0030) |
| Partición | Conjunto de regiones que cubre exactamente el área metropolitana |
| Versión de partición | Estado guardado e inmutable de la partición |
| Snapshot | Copia del índice de todas las regiones en un cómputo; forma el historial (ADR 0023) |
| Reconstrucción | Recálculo del historial del índice a partir de una fecha, tras una carga de reportes del pasado (ADR 0032 y 0033) |
| OIDC, PKCE | OpenID Connect y su extensión de código de autorización con prueba de clave |
| CQRS | Separación de comandos y consultas |

## 2. Referencias

- SRS 3.1 del 9 de diciembre de 2026 (FR1 a FR20 y NFR1 a NFR15) y SPMP 1.0.
- IEEE Std 1016-1998, *Recommended Practice for Software Design Descriptions*.
- `docs/adr/0001` a `0033` (decisiones) y `docs/architecture.md`. El ADR 0026 no existe en el repositorio.
- `docs/domain.md` (glosario), `docs/roles.md` (matriz de permisos) y `docs/release.md` (flujo de entrega).
- `contracts/main.tsp` y `contracts/generated/openapi.yaml` (contrato).
- Repositorios `api/` y `web/`, cada uno con su `docs/architecture.md`.
- Manual de usuario y manual técnico (`docs/software engineering/`).
- Fuentes de datos de regiones: INEGI (Marco Geoestadístico y Censo 2020) e IMEPLAN (ADR 0010).
- Kruchten, P. (1995). *The 4+1 View Model of Architecture*.

## 3. Descripción de la descomposición

### 3.1 Visión general y estilos de arquitectura

| Estilo | Dónde se aplica | Referencia |
|---|---|---|
| Polirrepo con contrato | Raíz (documentos y contrato), `api/` y `web/` en repositorios aparte | ADR 0001 |
| Contrato primero | `main.tsp` se escribe antes del código y se publica como `@quetzalsoft/phenomena-atlas-contract` (`0.1.0-dev.20` en la API y la web) | ADR 0002 y 0003 |
| Arquitectura hexagonal con dominio al centro (domain-driven hexagon) | API: cortes verticales por caso de uso, capas hacia adentro | ADR 0006 |
| CQRS | Comandos y consultas separados dentro de cada módulo de la API | ADR 0006 |
| Cliente–servidor con servidor de presentación | Next.js (App Router) llama a la API como cualquier cliente; no tiene base de datos ni reglas de dominio | ADR 0007 |
| Identidad delegada | Keycloak autentica; la API solo verifica tokens y decide permisos | ADR 0008 y 0009 |
| Definición por datos | Fenómenos, características, función de ponderación, puntos de color y regla de aviso son datos | ADR 0012, 0022 y 0029 |
| Versionado inmutable | La partición de regiones solo crece por versiones nuevas | ADR 0011 |
| Trabajos en segundo plano sobre la base de datos | Cómputo del índice, historial, avisos y correo corren como trabajos de pg-boss dentro de la API | ADR 0018 |

Dos reglas atraviesan el diseño. La API es el único componente con acceso
a la base de datos. Una discrepancia entre el contrato y cualquier
implementación se corrige en la implementación.

**Figura 1. Arquitectura por capas y módulos.**

```mermaid
flowchart TB
  subgraph Cliente["Web (Next.js)"]
    P["Páginas y componentes de servidor"]
    M["Mapa (cliente, MapLibre)"]
    Q["TanStack Query + openapi-fetch"]
  end
  subgraph Contrato["Contrato (TypeSpec → OpenAPI)"]
    C["@quetzalsoft/phenomena-atlas-contract"]
  end
  subgraph API["API (NestJS, hexagonal, CQRS)"]
    CT["Controladores"]
    AU["libs/auth + autorización por rol"]
    ACC["account"]
    REG["region"]
    CAT["category"]
    PHE["phenomenon"]
    REP["incident-report"]
    NOT["notification"]
    HEA["health"]
    JOB["libs/jobs (pg-boss)"]
    MAIL["libs/mail"]
    ID["libs/identity"]
    DB["libs/db (Kysely)"]
  end
  KC["Keycloak"]
  SMTP["Servidor SMTP"]
  PG[("PostgreSQL + PostGIS")]
  P --> Q
  M --> Q
  Q -->|HTTP con token| CT
  C -.tipos y validación.-> Q
  C -.validación.-> CT
  CT --> AU
  AU --> ACC
  CT --> ACC
  CT --> REG
  CT --> CAT
  CT --> PHE
  CT --> REP
  CT --> NOT
  CT --> HEA
  REP --> PHE
  REP --> REG
  REP --> ACC
  NOT --> PHE
  NOT --> REG
  NOT --> ACC
  PHE --> REG
  PHE --> CAT
  PHE --> ACC
  REG --> ACC
  PHE --> JOB
  NOT --> JOB
  NOT --> MAIL
  MAIL --> SMTP
  ACC --> ID
  ID -->|Admin REST| KC
  AU -->|claves públicas| KC
  JOB --> DB
  ACC --> DB
  REG --> DB
  PHE --> DB
  DB --> PG
```

### 3.2 Descomposición en módulos

#### 3.2.1 Subsistema de la API (Implementado)

Cada módulo sigue la estructura `commands`, `queries`, `domain`,
`database` y su archivo de módulo de NestJS. Un módulo solo usa a otro
por eventos o por su fachada `*.public.ts`.

| Módulo / carpeta | Responsabilidad | Depende de | Estado |
|---|---|---|---|
| `libs/auth` | Verifica el token (firma, emisor, vigencia, audiencia `phenomena-atlas-api`) y arma la identidad de la petición | Claves públicas de Keycloak | Implementado |
| `libs/identity` | Cliente de la API de administración de Keycloak (cuenta de servicio) | Keycloak | Implementado |
| `libs/api` | Filtro de errores con la forma `Error` del contrato; validación con `express-openapi-validator` | Contrato | Implementado |
| `libs/db` | Conexión y tipos de Kysely | PostgreSQL | Implementado |
| `libs/jobs` | Instancia de pg-boss, colas y calendarios (ADR 0018) | PostgreSQL | Implementado |
| `libs/mail` | Envío por SMTP, con límite diario por cuenta (ADR 0027) | Servidor SMTP | Implementado |
| `libs/csv` | Lectura del archivo CSV de cargas (ADR 0031) | Ninguna | Implementado |
| `libs/locale` | Idioma de la cuenta para la web y el correo (ADR 0025) | Ninguna | Implementado |
| `modules/account` | Cuentas, roles, guarda de autorización (`x-minimum-role`), edición de perfil, idioma, listado con filtros | `libs/*` | Implementado |
| `modules/region` | Municipios, partición vigente, versiones, validación espacial con PostGIS, carga inicial | `libs/db` | Implementado |
| `modules/category` | Categorías de fenómenos: alta, edición, baja y unicidad de nombre (ADR 0020) | `libs/db` | Implementado |
| `modules/phenomenon` | Definición de fenómenos, características, función de ponderación, suavizado, puntos de color, regla de aviso, queja formal, estados y revisión; cómputo del índice, historial y reconstrucción | `libs/db`, `libs/jobs`, `region`, `category`, `incident-report` (lectura, ADR 0016) | Implementado |
| `modules/incident-report` | Alta, listado, retiro y carga masiva de reportes; plantilla del archivo | `phenomenon`, `region`, `account` | Implementado |
| `modules/notification` | Suscripciones, detección de empeoramiento, entrega por correo e historial de avisos | `phenomenon`, `region`, `account`, `libs/mail` | Implementado |
| `modules/health` | Sonda de vida `GET /health` | Ninguna | Implementado |

Trabajos de pg-boss (ADR 0018, 0023, 0029 y 0032):

| Cola | Qué hace |
|---|---|
| `phenomenon-index` | Una computación del índice de un fenómeno; a lo más una en espera y una en curso por fenómeno |
| `phenomenon-index-fan-out` | Al cambiar la partición, encola una computación por fenómeno publicado |
| `phenomenon-index-snapshot-saved` | Señal de que se guardó un snapshot |
| `phenomenon-index-history-thinning` | Diario: conserva siete días de snapshots y después el último de cada día |
| `phenomenon-index-rebuild` | Reconstrucción del historial tras una carga del pasado |
| `index-alert-check` | Compara un snapshot con la regla de aviso de su fenómeno y anota las regiones que empeoraron |
| `notification-delivery` | Arma un correo por cuenta y chequeo, y lo reserva |
| `mail` | Envía el correo por SMTP |

Los candados de asesoría de PostgreSQL evitan carreras: uno para el
cómputo del índice (4 203 312), otro para los avisos (4 203 313) y otro
para el límite diario de correo (4 203 314).

Comandos de línea (sin arrancar NestJS completo): `migrate`, `set-role`
(para sembrar al primer administrador) y `load-regions` (carga inicial de
la partición, ADR 0010).

#### 3.2.2 Subsistema web (Next.js)

| Pieza | Responsabilidad | Estado |
|---|---|---|
| `app/` rutas públicas | `/` y `/dashboard` (mapa por categoría y fenómeno); `/unsubscribe` (baja desde el correo) | Implementado |
| `app/` rutas con sesión | `/account`; `/notifications` (historial de avisos y suscripciones); `/reports`, `/reports/new` y `/reports/mine` | Implementado |
| `app/` rutas de analista | `/reports/load` (carga CSV, plantilla y estado de la reconstrucción) | Implementado |
| `app/` rutas de administrador | `/admin/accounts`; `/admin/categories`; `/admin/phenomena` y `/admin/phenomena/[id]`; `/admin/regions` y `/admin/regions/history` | Implementado |
| `app/auth` y `app/api/auth` | `/auth/sign-in`, `/sign-out`, `/sign-up`, `/refresh`, `/change-email`, `/error`; Auth.js en `/api/auth` | Implementado |
| `features/map` | Mapa con MapLibre GL JS, siempre en el cliente | Implementado |
| `features/index-map` | Índice pintado por región, leyenda, rayado de "sin índice", barra de historial | Implementado |
| `features/category` | Selector de categoría y administración de categorías | Implementado |
| `features/phenomenon` | Editor de características, de la función de ponderación, de puntos de color, del suavizado, de la regla de aviso y de la queja formal | Implementado |
| `features/region` | Editor de la partición: dividir con una línea, fusionar vecinas y reasignar un área; historial de versiones | Implementado |
| `features/incident-report` | Formulario de reporte, confirmación con la queja formal, mis reportes, carga CSV | Implementado |
| `features/notification` | Seguir un fenómeno, elegir regiones, mis suscripciones, historial de avisos, baja | Implementado |
| `features/account` | Menú de cuenta, edición del perfil propio, tabla de cuentas con filtros (rol, texto y fecha de creación), cambio de rol, definición de roles | Implementado |
| `features/system-status` | Tarjetas de salud del servidor y del navegador | Implementado |

El cliente llama a la API solo con `openapi-fetch` y los tipos generados
del contrato; el servidor de Next.js no expone acciones de servidor y
reutiliza el token del usuario (ADR 0007). Los datos del servidor se
cachean con TanStack Query. El estado del mapa vive en la URL con `nuqs`.
El texto de la interfaz está en `next-intl`, en español e inglés con las
mismas claves (ADR 0025).

#### 3.2.3 Subsistema de identidad

Keycloak 26 (contenedor propio y base de datos propia, ADR 0008) emite
tokens OIDC. El reino se importa de un archivo; solo se aplica al crear el
contenedor. Hay dos clientes: el de la web (código de autorización con
PKCE) y la cuenta de servicio de la API, que usa `client_credentials` para
editar datos de usuarios (ADR 0014). El registro de personas nuevas lo
hace Keycloak con su pantalla de autorregistro. Un cambio de correo lo
confirma Keycloak antes de reemplazar al anterior (ADR 0028), y la
confirmación del correo al crear la cuenta también es de Keycloak.

### 3.3 Despliegue

| Elemento | Local (Implementado) | Producción |
|---|---|---|
| API y trabajos | Node.js 26 con `bun` como gestor de paquetes; pg-boss corre dentro de la API (`JOB_WORKERS=false` crea un proceso que encola sin trabajar) | Por definir |
| Web | `next dev` o `next start` | Por definir (necesita un servidor Node) |
| PostgreSQL con PostGIS | Contenedor en `compose.yaml`; pg-boss usa su propio esquema, instalado por migraciones | Por definir |
| Keycloak y su base de datos | Contenedor | Contenedor con dominio propio `auth.<dominio>` (previsto) |
| Correo | Mailpit | SMTP de Gmail (ADR 0027) |

El hosting sigue sin decidirse (sección 8). Las ramas son `main`
(producción) y `develop` (integración del sprint, ADR 0005). El contrato
se publica primero, luego la API y al final los clientes
(`docs/release.md`). El ADR 0017 (EventBridge y Lambda) quedó sustituido
por el ADR 0018.

**Figura 2. Despliegue.**

```mermaid
flowchart LR
  U["Navegador"]
  subgraph Local["Entorno local (implementado)"]
    W["Web: next dev / start"]
    A["API + trabajos pg-boss: Node 26"]
    K["Keycloak (contenedor)"]
    KDB[("DB de Keycloak")]
    D[("PostgreSQL + PostGIS")]
    MP["Mailpit"]
  end
  subgraph Prod["Producción (hosting por definir)"]
    GM["SMTP de Gmail"]
  end
  U --> W
  U -->|inicio de sesión| K
  W --> A
  A --> D
  A --> K
  K --> KDB
  A --> MP
  A -.-> GM
```

### 3.4 Modelo de datos

Tablas de la API (migraciones en `api/database/migrations`).

| Tabla | Contenido | Estado |
|---|---|---|
| `account` | `id` uuid, `subject` (único, id de Keycloak), `username`, `name`, `first_name`, `last_name`, `email`, `role`, `locale`, `created_at`, `profile_updated_at` | Implementado |
| `municipality` | `code` de cinco dígitos (clave INEGI), `name`, `geometry` MultiPolygon 4326 | Implementado |
| `partition_version` | `number`, `created_at`, `author_account_id` | Implementado |
| `region` | `id` entero estable, `municipality_code`, `created_in`, `retired_in` | Implementado |
| `region_state` | Estado de una región entre `valid_from` y `valid_to`: `name`, `population`, `geometry` | Implementado |
| `category` | `id`, `name`, `name_key` (único), `description`, fechas | Implementado |
| `phenomenon` | `id`, `name`, `description`, `status`, `category_id`, `characteristics` y `weighting_function` (jsonb), `revision`, `refresh_interval_minutes`, suavizado, `index_color_stops`, `notification_threshold`, `notification_window_minutes`, `notification_floor_stop`, `formal_complaint` (jsonb), `map_revision`, `map_changed_at`, fechas | Implementado |
| `incident_report` | Reporte: fenómeno, región, autor, `occurred_on`, `description` opcional, `characteristic_values` (jsonb), `created_at`, `load_id` si vino de una carga | Implementado |
| `incident_report_load` | Una carga: fenómeno, cuenta, `file_hash`, `report_count`, fecha | Implementado |
| `phenomenon_index`, `phenomenon_index_computation` | Último índice por fenómeno y región; una fila por fenómeno con `computed_at`, revisión y versión de partición usadas | Implementado |
| `phenomenon_index_snapshot` | Snapshot: fenómeno, `computed_at`, revisión, versión de partición, `weighting_key`, `region_ids` e `index_values` como arreglos alineados | Implementado |
| `phenomenon_index_rebuild_request` | Solicitud de reconstrucción: fenómeno, `from_date`, `requested_at`, `started_at`, `rebuilt` | Implementado |
| `notification_subscription`, `notification_subscription_region` | Un fenómeno seguido por una cuenta, `all_regions`, `nonce` de la baja y las regiones elegidas | Implementado |
| `region_alert_state` | Por fenómeno y región: último valor avisado, fecha, versión de partición y `weighting_key` | Implementado |
| `snapshot_alert_check`, `snapshot_alert` | Un chequeo por snapshot y las regiones que empeoraron con su valor anterior y nuevo | Implementado |
| `notification_delivery`, `notification_delivery_region` | Un correo por cuenta y chequeo, reservado y enviado, con hasta diez regiones | Implementado |

Decisiones de modelo que conviene tener a la vista:

- Los valores de los reportes se guardan por clave de característica, sin una columna por característica; la API valida los tipos (ADR 0012).
- Un reporte guarda una región y una fecha, nunca un punto ni una hora (ADR 0013).
- Una región conserva su id para siempre; leer la versión N es una consulta, no una reproducción de cambios (ADR 0011).
- El índice se guarda como el último cómputo y como snapshots. Los snapshots se conservan siete días y después uno por día (ADR 0023). Esto sustituye a la decisión del ADR 0016 de no guardar historial.
- Un cambio que solo toca la queja formal sube la revisión, pero no `map_revision`: no recalcula el índice (ADR 0030).
- Borrar una cuenta borra en cascada sus suscripciones y sus avisos (ADR 0029). Ninguna operación del contrato la dispara hoy.

**Figura 3. Modelo de datos.**

```mermaid
erDiagram
  direction LR
  ACCOUNT {
    uuid id PK
    text subject UK
    text role
    text locale
    text email
    timestamptz profile_updated_at
  }
  MUNICIPALITY {
    text code PK
    text name
    geometry geometry
  }
  PARTITION_VERSION {
    int number PK
    timestamptz created_at
    uuid author_account_id FK
  }
  REGION {
    int id PK
    text municipality_code FK
    int created_in FK
    int retired_in FK
  }
  REGION_STATE {
    int region_id FK
    int valid_from FK
    int valid_to FK
    text name
    int population
    geometry geometry
  }
  CATEGORY {
    int id PK
    text name
    text name_key UK
  }
  PHENOMENON {
    int id PK
    int category_id FK
    text name
    text status
    jsonb characteristics
    jsonb weighting_function
    int revision
    int refresh_interval_minutes
    jsonb formal_complaint
    int map_revision
  }
  INCIDENT_REPORT_LOAD {
    int id PK
    int phenomenon_id FK
    uuid account_id FK
    text file_hash
    int report_count
  }
  INCIDENT_REPORT {
    int id PK
    int phenomenon_id FK
    int region_id FK
    uuid author_account_id FK
    int load_id FK
    date occurred_on
    jsonb characteristic_values
  }
  PHENOMENON_INDEX {
    int phenomenon_id FK
    int region_id FK
    float value
  }
  PHENOMENON_INDEX_COMPUTATION {
    int phenomenon_id PK
    timestamptz computed_at
    int phenomenon_revision
    int partition_version
  }
  PHENOMENON_INDEX_SNAPSHOT {
    int id PK
    int phenomenon_id FK
    timestamptz computed_at
    int partition_version
    text weighting_key
  }
  NOTIFICATION_SUBSCRIPTION {
    int id PK
    uuid account_id FK
    int phenomenon_id FK
    bool all_regions
    text nonce
  }
  NOTIFICATION_DELIVERY {
    int id PK
    uuid account_id FK
    int phenomenon_id FK
    int snapshot_id
    timestamptz sent_at
  }
  ACCOUNT ||--o{ PARTITION_VERSION : guarda
  MUNICIPALITY ||--o{ REGION : contiene
  REGION ||--o{ REGION_STATE : tiene
  PARTITION_VERSION ||--o{ REGION_STATE : inicia
  CATEGORY ||--o{ PHENOMENON : agrupa
  PHENOMENON ||--o{ INCIDENT_REPORT : recibe
  PHENOMENON ||--o{ INCIDENT_REPORT_LOAD : recibe
  INCIDENT_REPORT_LOAD ||--o{ INCIDENT_REPORT : contiene
  REGION ||--o{ INCIDENT_REPORT : ubica
  ACCOUNT ||--o{ INCIDENT_REPORT : presenta
  PHENOMENON ||--o{ PHENOMENON_INDEX : produce
  REGION ||--o{ PHENOMENON_INDEX : recibe
  PHENOMENON ||--|| PHENOMENON_INDEX_COMPUTATION : registra
  PHENOMENON ||--o{ PHENOMENON_INDEX_SNAPSHOT : guarda
  ACCOUNT ||--o{ NOTIFICATION_SUBSCRIPTION : sigue
  PHENOMENON ||--o{ NOTIFICATION_SUBSCRIPTION : tiene
  ACCOUNT ||--o{ NOTIFICATION_DELIVERY : recibe
```

Las tablas `phenomenon_index_rebuild_request`, `notification_subscription_region`,
`region_alert_state`, `snapshot_alert_check`, `snapshot_alert` y
`notification_delivery_region` se omiten del diagrama para mantenerlo
legible; están descritas en la sección 3.4.

### 3.5 Componentes por requisito de comportamiento

#### 3.5.1 Ciclo de vida de un fenómeno

Un borrador solo lo ven los administradores y no admite reportes. Un
fenómeno publicado es público, debe tener una función completa y una
categoría, y admite reportes. Uno archivado se oculta a todos menos a los
administradores y conserva sus reportes. Nada vuelve a borrador y solo un
borrador se elimina. Cada cambio, incluido el de estado, aumenta la
revisión (Figura 4).

**Figura 4. Estados de un fenómeno.**

```mermaid
stateDiagram-v2
  [*] --> Borrador: crear
  Borrador --> Publicado: publicar (función completa)
  Borrador --> [*]: eliminar
  Publicado --> Archivado: archivar
  Archivado --> Publicado: publicar de nuevo
```

#### 3.5.2 Concurrencia optimista

Guardar una definición envía la revisión de partida; guardar una versión de
partición envía el número de versión de partida. Si otro guardado ocurrió
antes, la API responde 409 y no cambia nada.

#### 3.5.3 Cómputo del índice (Implementado, ADR 0016, 0018, 0021 y 0024)

Cada fenómeno publicado tiene un calendario de pg-boss con su intervalo de
recálculo. Cada vencimiento encola un trabajo en `phenomenon-index`, con
el id del fenómeno como llave única, de modo que una ráfaga de cambios
encola un solo cómputo. Un trabajo fallido se reintenta tres veces. Cada
cómputo es una transacción con el candado de asesoría del índice: evalúa la
función de ponderación en SQL, escribe los valores y guarda un snapshot. Si
el fenómeno está suavizado, solo evalúa los reportes nuevos y los mezcla con
el valor anterior, que decae con una vida media hacia un valor de reposo.
Calcula todo de cero cuando cambia la partición, la función de
ponderación o su llave. Cambiar la partición encola un cómputo por
fenómeno (Figura 5).

**Figura 5. Secuencia del cómputo del índice.**

```mermaid
sequenceDiagram
  participant S as Calendario (pg-boss)
  participant W as Trabajo phenomenon-index
  participant PG as PostgreSQL
  participant AL as index-alert-check
  S->>W: vence el intervalo del fenómeno
  W->>PG: toma el candado del índice
  alt candado libre
    W->>PG: BEGIN
    W->>PG: evalúa la función en SQL (todo o solo lo nuevo, con suavizado)
    W->>PG: reemplaza phenomenon_index y registra el cómputo
    W->>PG: guarda un snapshot si algún valor cambió
    W->>PG: COMMIT
    W->>AL: snapshot guardado
  else candado tomado
    W-->>W: espera o reintenta
  end
```

#### 3.5.4 Avisos por correo (Implementado, ADR 0029)

Tras cada snapshot, `index-alert-check` compara cada región con el mejor
valor que tuvo dentro de la ventana del fenómeno. Avisa si empeora al
menos el umbral y, si hay piso, llega a ese punto de color. Una región ya
avisada no vuelve a avisarse por el mismo empeoramiento: solo si empeora
otro umbral más o pasa una ventana completa y sigue peor. Después se arma un
solo correo por cuenta y chequeo, con hasta diez regiones, se reserva en
`notification_delivery` y se envía. Una cuenta tiene a lo más una
suscripción por fenómeno, en todas sus regiones o en las que elija. El
enlace de baja lleva un token firmado con HMAC y no pide iniciar sesión.
Una reconstrucción del historial nunca produce avisos (Figura 6).

**Figura 6. Secuencia de avisos por correo.**

```mermaid
sequenceDiagram
  participant W as Cómputo del índice
  participant AC as index-alert-check
  participant PG as PostgreSQL
  participant ND as notification-delivery
  participant M as Cola mail
  participant S as Servidor SMTP
  W->>AC: snapshot guardado
  AC->>PG: toma el candado de avisos
  AC->>PG: compara cada región con el mejor valor de la ventana
  AC->>PG: guarda snapshot_alert y actualiza region_alert_state
  alt hay regiones que empeoraron
    AC->>ND: encola la entrega
    ND->>PG: arma un correo por cuenta suscrita (hasta diez regiones)
    ND->>PG: reserva notification_delivery (límite diario)
    ND->>M: encola el correo
    M->>S: envía con enlace al mapa, al historial y de baja
    M->>PG: marca sent_at
  else ninguna empeoró
    AC-->>AC: no hay aviso
  end
```

#### 3.5.5 Carga masiva y reconstrucción (Implementado, ADR 0031 a 0033)

El analista descarga la plantilla de un fenómeno publicado y sube un CSV
UTF-8 de hasta 5 MiB y 10 000 filas. La carga es de todo o nada: se valida
el archivo completo con las mismas reglas que un reporte individual, y si
una fila falla no se guarda ninguna. Se rechaza el mismo archivo para el
mismo fenómeno. Si alguna fila es de una fecha pasada, se solicita una
reconstrucción del historial desde esa fecha: continúa desde el snapshot
anterior a esa fecha, solo si el fenómeno está suavizado; si no, empieza de
cero. El analista consulta el estado en `getIndexHistoryRebuild` (Figura 7).

**Figura 7. Secuencia de carga masiva y reconstrucción.**

```mermaid
sequenceDiagram
  actor An as Analista
  participant W as Web (/reports/load)
  participant A as API
  participant DB as PostgreSQL
  participant R as Trabajo phenomenon-index-rebuild
  An->>W: descarga la plantilla y sube el CSV
  W->>A: POST /phenomena/{id}/incident-report-loads
  A->>DB: BEGIN, candado compartido del fenómeno
  A->>A: valida todas las filas y el hash del archivo
  alt alguna fila inválida o archivo repetido
    A->>DB: ROLLBACK
    A-->>W: 400 o 409 con las filas y columnas que fallaron
  else todo válido
    A->>DB: inserta los reportes y registra la carga
    alt hay fechas pasadas
      A->>DB: guarda la solicitud de reconstrucción desde la fecha más antigua
    end
    A->>DB: COMMIT
    A-->>W: 201 con el número de reportes
    R->>DB: reconstruye el historial desde el día anterior
    W->>A: GET history-rebuild
    A-->>W: estado de la reconstrucción
  end
```

### 3.6 Casos de uso

Los códigos son los del SRS 3.1 (Tabla 43).

| Id | Caso de uso | Actor | Estado |
|---|---|---|---|
| C1 | Consultar mapa de calor | Usuario | Implementado |
| C2 | Elegir categoría y fenómeno | Usuario | Implementado |
| C3 | Cambiar de capa | Usuario | Implementado |
| C4 | Recorrer el historial | Usuario | Parcial: barra y recoloreo; falta el conteo de regiones que subieron, bajaron o siguieron igual |
| C5 | Ver detalle de colonia | Usuario | Parcial: ventana al pasar el cursor con nombre, municipio e índice; falta el cambio frente al día anterior y la fecha |
| C6 | Consultar historial de avisos | Usuario | Implementado |
| C7 | Suscribirse por correo | Usuario | Implementado |
| C8 | Darse de baja | Usuario | Implementado |
| C9 | Cargar datos | Analista | Implementado |
| C10 | Descargar plantilla de carga | Analista | Implementado |
| C11 | Agregar fenómeno | Administrador | Implementado |
| C12 | Gestionar cuentas | Administrador | Implementado: asignar rol, editar datos, buscar por rol, texto y fecha de creación. Previsto: desactivar cuentas y registrar los cambios de rol |
| C13 | Recalcular niveles | Sistema | Implementado |
| C14 | Generar los datos | Equipo | Fuera del producto: herramienta de pruebas, ver sección 7 |
| C15 | Configurar la ponderación | Administrador | Parcial: sin historial de versiones del método |
| C16 | Enviar queja | Usuario | Parcial: se presenta como reporte; el administrador no puede decidir por fenómeno si admite quejas |
| C17 | Crear cuenta | Usuario | Implementado (Keycloak) |
| C18 | Editar colonias | Administrador | Implementado |

**Figura 8. Casos de uso.**

```mermaid
flowchart LR
  V(["Visitante anónimo"])
  U(["Usuario"])
  AN(["Analista"])
  AD(["Administrador"])
  subgraph Atlas["Phenomena Atlas"]
    C1["C1 a C5 Consultar mapa, categoría, capa, historial y detalle"]
    C17["C17 Crear cuenta"]
    C6["C6 Historial de avisos"]
    C7["C7 Suscribirse por correo"]
    C8["C8 Darse de baja"]
    C16["C16 Enviar queja"]
    C9["C9 Cargar datos"]
    C10["C10 Descargar plantilla"]
    C11["C11 Agregar fenómeno"]
    C12["C12 Gestionar cuentas"]
    C15["C15 Configurar la ponderación"]
    C18["C18 Editar colonias"]
  end
  V --> C1
  V --> C17
  V --> C8
  U --> C6
  U --> C7
  U --> C16
  AN --> C9
  AN --> C10
  AD --> C11
  AD --> C12
  AD --> C15
  AD --> C18
  U -. incluye .-> V
  AN -. incluye .-> U
  AD -. incluye .-> AN
```

## 4. Descripción de dependencias

Las dependencias van hacia adentro: presentación, aplicación, dominio. Se
comprueban en CI con `dependency-cruiser` (en la API) y con reglas de
ESLint (en la web).

### 4.1 Dependencias entre módulos

1. Un controlador llama a comandos y consultas de su módulo, nunca al repositorio.
2. El dominio no importa NestJS, Kysely ni proveedores externos; define puertos (por ejemplo, `IdentityProvider`).
3. Un módulo usa a otro solo por eventos o por su `*.public.ts`. Excepción registrada: el cómputo del índice lee las tablas de reportes y regiones en una consulta de solo lectura (ADR 0016).
4. Una operación del contrato que exige token y no declara `x-minimum-role` es un error de contrato y la API se niega a servirla.
5. En la web, el código de servidor no accede a base de datos, no define acciones de servidor y no usa `fetch` a mano (ADR 0007).
6. Las dependencias reales entre módulos de la API son: `incident-report` usa `phenomenon`, `region` y `account`; `notification` usa `phenomenon`, `region` y `account`; `phenomenon` usa `region`, `category` y `account`; `region` usa `account`.

### 4.2 Dependencias entre procesos

| Proceso | Necesita de | Si no está disponible |
|---|---|---|
| Inicio de sesión | Keycloak | Nadie inicia sesión en ningún cliente; la lectura pública sigue funcionando |
| Verificación de tokens | Claves públicas de Keycloak | El verificador informa su propia falla (503) sin culpar a quien llama |
| Edición de perfil | Keycloak (API de administración) | 503 `account_update_unavailable`; no se cambia la fila local (ADR 0014) |
| Cómputo del índice | PostgreSQL (pg-boss vive en ella) | Un fallo se reintenta; el mapa conserva el último índice |
| Envío de avisos | Servidor SMTP | El correo reservado se reintenta; el índice no se afecta |
| Carga inicial de regiones | INEGI e IMEPLAN en línea | Falla; una vez cargada, la partición ya no depende de ellos |
| Cliente web | API | El servidor de Next.js muestra el estado de error de la API |

### 4.3 Dependencias de datos

| Tabla | Escribe | Lee |
|---|---|---|
| `account` | Módulo `account` (primer token válido, edición de perfil, idioma, cambio de rol, `set-role`) | `account`, guarda de autorización, `partition_version` (autor), `notification` |
| `municipality` | Carga inicial | `region` (validación espacial), consultas públicas |
| `partition_version`, `region`, `region_state` | Comando `save-partition-version`, carga inicial | Consultas públicas y de administración, cómputo del índice |
| `category` | Comandos de categoría (administrador) | `phenomenon`, selector de la web |
| `phenomenon` | Comandos de fenómeno (administrador) | Consultas, cómputo, avisos |
| `incident_report`, `incident_report_load` | Módulo `incident-report` | Consultas, cómputo del índice, reconstrucción |
| `phenomenon_index*`, `phenomenon_index_snapshot` | Trabajos de cómputo, adelgazamiento y reconstrucción | Consultas públicas, chequeo de avisos |
| `notification_*`, `region_alert_state`, `snapshot_alert*` | Módulo `notification` y sus trabajos | Consultas de la propia cuenta |

## 5. Descripción de interfaces

Hay cuatro interfaces: la API REST, los puertos internos del dominio, las
conexiones externas y la interfaz de identidad. La fuente de verdad es
`contracts/main.tsp`; cualquier diferencia se corrige aquí.

### 5.1 API REST

Convenciones: HTTPS, JSON en UTF-8, rutas en inglés sin prefijo de versión
(la versión es la del paquete del contrato), identificadores enteros para
regiones, categorías y fenómenos, uuid para cuentas, fechas de día como
AAAA-MM-DD y errores con la forma `Error` del contrato (`code` y
`message`). Cada operación protegida declara su rol mínimo con
`x-minimum-role`; los roles forman una jerarquía `admin` ⊇ `analyst` ⊇
`user` (ADR 0009). El contrato tiene 38 operaciones.

#### 5.1.1 Operaciones públicas

| Método | Ruta | Salida |
|---|---|---|
| GET | `/health` | Estado del servicio |
| GET | `/municipalities` | Los cuatro municipios con su límite |
| GET | `/region-partition` | Partición vigente (regiones y versión); 404 si no hay |
| GET | `/region-partition/reference` | Regiones de referencia de la partición |
| GET | `/categories` | Lista de categorías |
| GET | `/phenomena` | Fenómenos publicados; un administrador puede filtrar por estado |
| GET | `/phenomena/{phenomenonId}` | Un fenómeno; borradores y archivados solo para administradores |
| GET | `/phenomena/{phenomenonId}/index` | Índice por región del último cómputo |
| GET | `/phenomena/{phenomenonId}/index/history` | Historial: la lista de snapshots disponibles |
| GET | `/phenomena/{phenomenonId}/index/history/{snapshotId}` | Un snapshot, en la forma del índice |
| POST | `/subscriptions/unsubscribe` | Baja con el token de un correo, sin sesión |

#### 5.1.2 Operaciones con sesión

| Método | Ruta | Rol mínimo | Propósito |
|---|---|---|---|
| GET | `/accounts/me` | user | Mi cuenta |
| PUT | `/accounts/me/profile` | user | Edita mi nombre, apellido y correo |
| PUT | `/accounts/me/locale` | user | Cambia mi idioma |
| GET | `/accounts` | admin | Lista cuentas con búsqueda y filtros de rol y de fecha de creación |
| PUT | `/accounts/{accountId}/role` | admin | Cambia el rol de otra cuenta (nunca el propio) |
| PUT | `/accounts/{accountId}/profile` | admin | Edita los datos de otra cuenta |
| POST | `/categories` | admin | Crea una categoría |
| PUT | `/categories/{categoryId}` | admin | Edita una categoría |
| DELETE | `/categories/{categoryId}` | admin | Elimina una categoría sin fenómenos |
| POST | `/phenomena` | admin | Crea un fenómeno en borrador |
| PUT | `/phenomena/{phenomenonId}` | admin | Guarda la definición completa con la revisión de partida |
| PUT | `/phenomena/{phenomenonId}/status` | admin | Publica, archiva o vuelve a publicar |
| DELETE | `/phenomena/{phenomenonId}` | admin | Elimina un borrador |
| GET | `/region-partition/versions` | admin | Historial de versiones |
| GET | `/region-partition/versions/{number}` | admin | Una versión pasada |
| POST | `/region-partition/versions` | admin | Guarda un cambio completo como versión nueva |
| POST | `/phenomena/{phenomenonId}/incident-reports` | user | Presenta un reporte |
| GET | `/accounts/me/incident-reports` | user | Mis reportes |
| GET | `/phenomena/{phenomenonId}/incident-reports` | analyst | Lista reportes sin autor, con filtros y cursor |
| GET | `/phenomena/{phenomenonId}/incident-report-loads/template` | analyst | Plantilla del archivo CSV |
| POST | `/phenomena/{phenomenonId}/incident-report-loads` | analyst | Carga un CSV de todo o nada |
| GET | `/phenomena/{phenomenonId}/index/history-rebuild` | analyst | Estado de la reconstrucción del historial |
| DELETE | `/incident-reports/{incidentReportId}` | admin | Retira un reporte |
| PUT | `/accounts/me/subscriptions/{phenomenonId}` | user | Sigue un fenómeno en todas sus regiones o en las que elija |
| GET | `/accounts/me/subscriptions` | user | Mis suscripciones |
| DELETE | `/accounts/me/subscriptions/{phenomenonId}` | user | Dejo de seguir un fenómeno |
| GET | `/accounts/me/notifications` | user | Historial de los avisos que recibí |

Códigos de error documentados en el contrato (los más usados):

| Situación | Respuesta |
|---|---|
| Petición inválida | 400 `invalid_request` |
| Datos de cuenta inválidos | 400 `invalid_account_details` |
| Correo ya en uso | 409 `email_already_in_use` |
| Keycloak no disponible al editar un perfil | 503 `account_update_unavailable` |
| Revisión o versión de partida desactualizada | 409 |
| Fenómeno inexistente u oculto | 404 `phenomenon_not_found` |
| Fenómeno sin categoría al publicar | 400 `phenomenon_without_category` |
| Nombre de categoría repetido | 409 `category_name_taken` |
| Rango de fechas inválido | 400 `invalid_date_range` |
| Archivo de carga repetido | 409 `incident_report_load_duplicate` |
| Ventana de aviso menor que el intervalo | 400 `notification_window_too_short` |
| Sin token o token inválido | 401 |
| Rol insuficiente | 403 `forbidden` |

#### 5.1.3 Formatos de ejemplo

Edición del propio perfil (`PUT /accounts/me/profile`):

```json
{ "firstName": "Ana", "lastName": "Pérez", "email": "ana@example.org" }
```

Función de ponderación (árbol; `population` y las agregaciones son hojas):

```json
{
  "type": "divide",
  "left":  { "type": "count" },
  "right": { "type": "population" }
}
```

Los nombres de los nodos son ilustrativos de la forma; el esquema exacto
está en `main.tsp`. Una función admite constantes, la población de la
región, agregados (`count`, `sum`, `mean`, `min`, `max`) y las cuatro
operaciones aritméticas, con un máximo de 100 nodos y 20 niveles.

Regla de aviso de un fenómeno (del ADR 0029): un umbral mayor que cero en
las unidades del índice, una ventana de 5 a 10 080 minutos que no sea menor
que el intervalo de recálculo, y un piso opcional que es la posición de un
punto de color. Sin umbral y ventana, el fenómeno no avisa a nadie.

### 5.2 Puertos internos del dominio

| Puerto | Propósito | Adaptador | Estado |
|---|---|---|---|
| `IdentityProvider` | Leer y actualizar nombre, apellido y correo de un usuario | Cliente de Keycloak Admin REST (GET, luego PUT con mezcla) | Implementado |
| Repositorios (`account.repository.port`, `subscription.repository.port`, etc.) | Aislar a Kysely del dominio | Repositorios Kysely | Implementado |
| Servicio de correo | Envío de avisos y de cambios de correo | Cliente SMTP en `libs/mail` | Implementado |

### 5.3 Interfaces externas

| Servicio | Interfaz | Estado | Aislamiento |
|---|---|---|---|
| Keycloak | OIDC (código con PKCE para la web) y Admin REST con `client_credentials` | Implementado | Puerto `IdentityProvider`; tokens con emisor fijo |
| INEGI | Marco Geoestadístico 2020 (`14mun`, `14m`) y Censo 2020 por manzana | Implementado | Se descarga al cargar; nada derivado se versiona |
| IMEPLAN | WFS `sigmetro:ColoniaJalisco` | Implementado | Igual; licencia no declarada (riesgo RD2) |
| Servidor SMTP | Mailpit en local; Gmail en los despliegues (ADR 0027) | Implementado | `libs/mail`; límite diario por cuenta |
| Mapa base | URL de estilo configurable que usa MapLibre | Proveedor sin decidir | Variable de entorno; la API no depende de él |

## 6. Diseño detallado

### 6.1 Autenticación y autorización (Implementado)

La persona inicia sesión en las páginas de Keycloak. La web recibe un token
de acceso y lo reenvía a la API en cada petición. La API verifica firma,
emisor, vigencia y audiencia; busca la cuenta por `subject` y la crea con
rol `user` si es la primera vez. El rol se lee de la base de datos de la
API, no del token (Figura 9).

```
FUNCIÓN autorizar(petición):
1. operación ← la del contrato que corresponde a método y ruta
2. SI la operación es pública y no hay token: continuar sin cuenta
3. SI hay token: verificarlo; si falla, RETORNAR 401
4. cuenta ← buscar o crear por subject (rol user si es nueva)
5. SI la operación tiene x-minimum-role y rol(cuenta) < ese rol: RETORNAR 403
6. continuar con la cuenta
```

Una ruta que el contrato no declara responde 404 aunque exista un
controlador. El primer administrador se siembra con `set-role` desde la
configuración de despliegue. Un administrador no cambia su propio rol.

**Figura 9. Secuencia de inicio de sesión y primera petición.**

```mermaid
sequenceDiagram
  actor P as Persona
  participant W as Web (Next.js)
  participant K as Keycloak
  participant A as API
  participant DB as PostgreSQL
  P->>W: abre /auth/sign-in
  W->>K: autorización con PKCE
  K-->>P: pantalla de inicio de sesión o registro
  P->>K: credenciales
  K-->>W: código y después token de acceso
  W->>A: petición con Bearer
  A->>K: claves públicas (en caché)
  A->>A: verifica firma, emisor, vigencia, audiencia
  A->>DB: busca cuenta por subject
  alt primera vez
    A->>DB: crea cuenta con rol user
  end
  A->>A: compara rol con x-minimum-role
  A-->>W: respuesta
```

### 6.2 Edición de datos de la cuenta (Implementado, ADR 0014)

La API escribe primero en Keycloak y luego en la fila local. Se hace un
GET del usuario y un PUT con la mezcla, de modo que no se pierden atributos
ajenos. Un token ya emitido no deshace una edición: la fila guarda
`profile_updated_at` y la API ignora los datos de perfil de un token
emitido antes de esa marca. Quien cambia su propio correo no lo hace por
esta operación: la API responde `email_change_needs_confirmation` y la web
lo envía a Keycloak (`/auth/change-email`), que confirma el correo nuevo
antes de reemplazar al anterior (ADR 0028). El pseudocódigo describe la
edición de nombre y apellido, y la de otra cuenta por un administrador.
Ver Figura 10.

```
FUNCIÓN actualizarPerfil(cuentaObjetivo, datos):
1. VALIDAR nombre y apellido (1 a 100 caracteres) y correo; si falla, 400
2. SI otra cuenta usa el correo: RETORNAR 409 email_already_in_use
3. GET usuario en Keycloak; mezclar datos; PUT
   SI Keycloak no responde: RETORNAR 503 account_update_unavailable
4. actualizar la fila local con profile_updated_at = ahora
5. RETORNAR 200 con la cuenta
```

Cualquier usuario edita su propia cuenta; solo un administrador edita las
ajenas.

**Figura 10. Secuencia de edición del perfil.**

```mermaid
sequenceDiagram
  actor P as Persona
  participant W as Web
  participant A as API
  participant K as Keycloak (Admin REST)
  participant DB as PostgreSQL
  P->>W: guarda nombre y apellido
  W->>A: PUT /accounts/me/profile
  A->>A: valida datos
  A->>K: GET usuario
  A->>K: PUT usuario mezclado
  alt Keycloak responde
    A->>DB: actualiza fila y profile_updated_at
    A-->>W: 200 con la cuenta
  else Keycloak no disponible
    A-->>W: 503 account_update_unavailable
  end
  Note over P,K: Cambiar el correo no pasa por la API: la web lo envía a<br/>Keycloak (/auth/change-email), que confirma el correo nuevo<br/>antes de reemplazar al anterior (ADR 0028).
```

### 6.3 Partición de regiones (Implementado, ADR 0010 y 0011)

La carga inicial (`load-regions`) construye la versión 1: transforma a
EPSG:4326, recorta cada colonia al municipio con el que más se traslapa,
cede el traslape a la colonia menor, convierte el área sin cubrir en
regiones "fuera de colonias" (las piezas menores de una hectárea pasan al
vecino con el borde más largo) y suma la población de las manzanas
censales con `ST_PointOnSurface`. Se niega a correr si ya hay una
partición.

Guardar un cambio es una sola operación sobre toda la partición:

```
FUNCIÓN guardarVersion(cambio, versionDePartida):
1. EXIGIR rol admin
2. SI versionDePartida ≠ versión vigente: RETORNAR 409
3. TRANSACCIÓN:
   aplicar regiones nuevas, cambiadas y retiradas
   validar con PostGIS: sin traslapes ni huecos mayores a 1 m²,
     cada región dentro de un solo municipio
   SI falla una regla: revertir y RETORNAR 400 con el código de la regla
   crear partition_version(n + 1, autor, ahora)
4. RETORNAR 201
```

Un guardado inválido nunca se conserva. No hay operación de restauración:
volver atrás es guardar de nuevo la forma antigua. La web ofrece solo tres
operaciones que conservan la partición: dividir con una línea, fusionar
vecinas del mismo municipio y reasignar un área dibujada. La API valida
igual todo lo que reciba, lo produzca o no la web.


**Figura 11. Secuencia de guardar una versión de la partición.**

```mermaid
sequenceDiagram
  actor Ad as Administrador
  participant W as Web (editor)
  participant A as API
  participant DB as PostgreSQL + PostGIS
  Ad->>W: divide, fusiona o reasigna un área
  W->>A: POST /region-partition/versions con la versión de partida
  A->>DB: BEGIN
  A->>DB: compara versión de partida con la vigente
  alt versión desactualizada
    A-->>W: 409
  else vigente
    A->>DB: aplica regiones nuevas, cambiadas y retiradas
    A->>DB: valida traslapes, huecos y municipios
    alt alguna regla falla
      A->>DB: ROLLBACK
      A-->>W: 400 con el código de la regla
    else todo válido
      A->>DB: crea partition_version n+1
      A->>DB: COMMIT
      A-->>W: 201
    end
  end
```

### 6.4 Fenómenos, categorías y función de ponderación (Implementado, ADR 0012, 0020 a 0022 y 0030)

Una característica tiene clave, etiqueta, descripción, obligatoriedad,
retiro y tipo (número, sí/no, opción, texto o fecha). Una definición solo
crece: la clave y el tipo no cambian; lo que se retira no se borra. Los
pesos de las opciones sí cambian y cambian el índice de reportes ya
presentados (así se ajusta el mapa). La función se valida entera: un
árbol no puede tener errores de sintaxis y cada error señala un nodo.

Cada fenómeno pertenece a una categoría y la elige un administrador de la
lista cerrada que él mismo gestiona. Un borrador puede no tenerla; uno
publicado, no. El color del mapa sale de entre dos y siete puntos de color
que fija el administrador sobre una rampa verde, amarillo y rojo que no
puede cambiar; si un índice más alto es mejor, los puntos van de mayor a
menor. Un fenómeno también guarda su queja formal (hasta 2 000 caracteres
y diez contactos) y su regla de aviso.

```
FUNCIÓN guardarFenomeno(id, definicion, revisionDePartida):
1. EXIGIR rol admin
2. SI revisionDePartida ≠ revisión actual: RETORNAR 409
3. VALIDAR características (claves únicas, tipos, límites) y función
   (≤ 100 nodos, ≤ 20 niveles, solo características de tipo usable)
4. VALIDAR puntos de color (2 a 7, estrictamente monótonos), regla de
   aviso (ventana ≥ intervalo de recálculo; piso = posición de un punto)
   y queja formal
5. SI el estado es publicado: EXIGIR función sin espacios en blanco y
   categoría
6. guardar y aumentar la revisión
7. SI cambió algo que no sea solo la queja formal: aumentar la revisión
   del mapa y programar un cómputo
```

### 6.5 Cálculo del índice (Implementado, ADR 0016, 0018, 0021 y 0024)

El índice se calcula en SQL: cada nodo del árbol se traduce a un fragmento
fijo con parámetros y ningún texto de la petición llega a SQL.
`count` cuenta todos los reportes de la región; `sum` usa `coalesce(…, 0)`;
`mean`, `min` y `max` dan NULL sobre cero valores; la división usa
`NULLIF(divisor, 0)`. NULL significa "sin índice", distinto de 0, y se pinta
distinto: gris con rayas. Los reportes de una región retirada cuentan en la
región vigente que más se traslapa con ella; los empates los gana el id menor.

```
CADA vencimiento del calendario de un fenómeno publicado (pg-boss):
1. encolar trabajo en phenomenon-index con el id como llave única
   (a lo más uno en espera y uno en curso por fenómeno)
2. TRABAJO(fenómeno):
   SI el candado de asesoría del índice está tomado: esperar
   TRANSACCIÓN:
     SI no hay suavizado, o cambió la partición, o cambió la llave de
        la función, o nunca se calculó:
        evaluar todos los reportes
     SI NO:
        evaluar solo los reportes nuevos y mezclar con el valor
        anterior (decae con la vida media hacia el valor de reposo)
     reemplazar phenomenon_index y registrar computed_at, revisión,
        versión de partición y llave de la función
     SI cambió algún valor: guardar un snapshot
   ANTE ERROR: revertir; reintentar 3 veces desde 30 s, duplicando, hasta 10 min;
     el cómputo anterior sigue siendo el visible
3. señal de snapshot guardado → index-alert-check (sección 3.5.4)
```

Tras una caída, un solo trabajo cubre los vencimientos perdidos. Cambiar la
partición encola un cómputo por fenómeno publicado, de modo que durante unos
minutos algunos mapas muestran la partición anterior. Intervalo de
recálculo: de 5 a 43 200 minutos (30 días), 60 por omisión.

### 6.6 Reportes de incidentes (Implementado, ADR 0013, 0030 y 0031)

Cualquier cuenta con sesión presenta un reporte sobre un fenómeno
publicado. El reporte no pasa por revisión y es inmutable. Registra la
región (de la partición vigente), la fecha del incidente (no puede ser
posterior a hoy; sin hora), una descripción opcional y un valor por
característica activa. Nunca se envían ni se guardan coordenadas. El
autor solo lo ve el propio autor; analistas y administradores leen los
reportes sin autor. Un administrador puede retirar un reporte, y es la
única forma de que deje de contar. Antes de confirmar, la web muestra el
resumen del reporte y la queja formal del fenómeno (el texto y los
contactos), si la tiene.

```
FUNCIÓN presentarReporte(fenomenoId, solicitud):
1. EXIGIR rol user; el fenómeno debe estar publicado (404 si no)
2. VALIDAR que la región pertenece a la partición vigente
3. VALIDAR la fecha: ≤ hoy en America/Mexico_City
4. PARA CADA característica activa: validar tipo y límites (400 con el
   valor que falla); las obligatorias deben venir; las retiradas se rechazan
5. GUARDAR con autor y fecha de alta
6. RETORNAR 201 sin el autor
```

La carga masiva (sección 3.5.5) aplica las mismas reglas a cada fila,
con una regla más: el archivo se rechaza completo si una fila falla.

### 6.7 Seguridad y privacidad

| Tema | Diseño | Estado |
|---|---|---|
| Autenticación | Keycloak, OIDC con PKCE, tokens firmados; la API no guarda contraseñas | Implementado |
| Autorización | Rol por cuenta en la base de la API; una comparación contra `x-minimum-role`; lo no declarado se niega | Implementado |
| Edición de cuentas | Keycloak se escribe primero; una cuenta de servicio con permisos mínimos | Implementado |
| Transporte | HTTPS en producción; el emisor del token es el hostname propio de Keycloak | Previsto con el hosting |
| Reportes | Solo región y fecha; descripción opcional; autor oculto salvo para su dueño | Implementado |
| Suscripciones | Una por cuenta y fenómeno; la baja desde el correo usa un token firmado con HMAC y un `nonce` por suscripción; borrar la cuenta borra todo | Implementado |
| API pública | Solo definiciones publicadas, regiones, índice e historial; nunca datos de personas | Implementado |
| Validación de contrato | `express-openapi-validator` en solicitudes siempre y en respuestas durante las pruebas; Schemathesis | Implementado |
| Datos en el contrato | Una respuesta no incluye campos que no estén mapeados de forma explícita; depende de la revisión de código | Implementado |

### 6.8 Degradación y manejo de fallos

| Falla | Comportamiento | Estado |
|---|---|---|
| Keycloak caído | Nadie inicia sesión; la lectura pública sigue; las ediciones de perfil responden 503 | Implementado |
| Claves de Keycloak inalcanzables | El verificador informa su propia falla | Implementado |
| Guardado concurrente de partición o fenómeno | 409; el cliente recarga | Implementado |
| Partición inválida | Se revierte la transacción; nada se conserva | Implementado |
| Recálculo del índice falla | Se revierte; se reintenta; el mapa muestra el cómputo anterior completo | Implementado |
| Cambia la partición | Todos los fenómenos publicados se recalculan; durante unos minutos algunos mapas muestran la partición anterior | Implementado |
| Carga con una fila inválida | No se guarda ninguna; la respuesta dice qué filas y columnas fallaron | Implementado |
| Servidor SMTP caído | El correo reservado se reintenta; el índice no se afecta | Implementado |
| Región retirada por una partición nueva | La suscripción la conserva y deja de producir avisos sin avisar al suscriptor | Implementado, con el riesgo RD10 |
| Proveedor de mapa base no responde | La web avisa que no puede dibujar el fondo | Previsto con el mapa final |

## 7. Trazabilidad con el SRS

Los requisitos son los del SRS 3.1. La columna "Estado" dice si el diseño
y el código los cubren. Lo que no existe se declara como Previsto.

El SRS 3.1 pide un generador de datos sintéticos (FR16, C14). En el diseño
no es un componente del producto: es una herramienta de pruebas del equipo.
Los datos sintéticos entran al sistema por la misma carga CSV que usa el
analista (sección 3.5.5), con las mismas reglas y el mismo historial de
cargas. Por eso FR16 no aparece como módulo de la API.

| Requisito | Componentes de diseño | Sección | Estado | Nota |
|---|---|---|---|---|
| FR1 Mapa de los cuatro municipios | `municipality`, `GET /municipalities`, `GET /region-partition`, `features/map` | 3.2, 5.1.1 | Implementado | Las regiones son las colonias |
| FR2 Mapa de calor | Índice por región, puntos de color, leyenda, rayado de "sin índice" | 6.4, 6.5 | Parcial | Falta el aviso fijo «Datos de prueba: no representan hechos reales» |
| FR3 Elegir categoría y fenómeno | `category`, `GET /categories`, `GET /phenomena`, selector web | 3.2, 5.1.1 | Implementado | |
| FR4 Cambiar de capa | Un fenómeno es una capa | 1.3, 3.2.2 | Implementado | |
| FR5 Agregar fenómenos | Módulo `phenomenon`, administración de categorías, editores web | 6.4 | Implementado | Sin código nuevo por fenómeno; la queja formal y la categoría se registran ahí |
| FR6 Violencia de género | Función de ponderación sobre la población de la región | 6.4, 6.5 | Parcial | La función divide por la población total; el modelo no tiene población de mujeres ni filtro por tipo de violencia |
| FR7 Calidad del agua | Función sobre reportes con características | 6.4, 6.5 | Implementado | |
| FR8 Disponibilidad de agua | Función y puntos de color sobre reportes | 6.4 | Parcial | El estado por conteo se expresa con la función y los puntos de color; no hay estados con nombre |
| FR9 Barra temporal | `phenomenon_index_snapshot`, historial, `features/index-map` | 3.5.3, 6.5 | Parcial | Falta el conteo de regiones que subieron, bajaron o siguieron igual |
| FR10 Detalle de colonia | Ventana del mapa con nombre, municipio e índice | 3.2.2 | Parcial | Falta el cambio frente al día anterior y la fecha del cálculo |
| FR11 Historial de avisos | `GET /accounts/me/notifications`, `/notifications` | 3.5.4 | Implementado | Sin avisos emergentes: solo por correo |
| FR12 Notificaciones por correo | Módulo `notification`, ADR 0029 | 3.5.4 | Implementado | La regla de aviso es umbral, ventana y piso; el piso es un punto de color |
| FR13 Carga de datos | `loadIncidentReports`, plantilla, ADR 0031 | 3.5.5, 6.6 | Implementado | Sin aprobación; todo o nada; 5 MiB y 10 000 filas |
| FR14 Roles y cuentas | Módulo `account`, Keycloak | 3.2.1, 6.1, 6.2 | Implementado | Excepciones Previstas: desactivar cuentas y registrar los cambios de rol. Implementado: asignar rol, editar datos, buscar por rol, texto y fecha de creación, y confirmar el correo |
| FR15 API pública agregada | `GET /phenomena/{id}/index` y su historial | 5.1.1 | Implementado | |
| FR16 Datos sintéticos | Carga CSV | 7 | Fuera del producto | Herramienta de pruebas del equipo |
| FR17 Configuración de ponderación | Función de ponderación, suavizado, puntos de color, intervalo, regla de aviso | 6.4, 6.5 | Parcial | La antigüedad se expresa con el suavizado por vida media; el cambio guarda la revisión y la fecha, pero no conserva versiones anteriores del método ni quién lo cambió |
| FR18 Buzón de quejas | Reporte de incidente, queja formal | 6.6 | Parcial | Anónimo, con "mis reportes", retiro por el administrador y queja formal al confirmar; falta que el administrador decida por fenómeno si admite quejas |
| FR19 Telegram | — | — | Eliminado en el SRS | |
| FR20 Editar las colonias | Partición versionada | 6.3 | Implementado | Cada snapshot y cómputo guarda la versión de partición con que se calculó |
| NFR1 Usabilidad: mapa y leyenda | Leyenda y fecha de cómputo del índice | 3.2.2 | No verificado | No se midió con usuarios |
| NFR2 Dos clics por cambio | Selector de categoría y barra | 3.2.2 | No verificado | |
| NFR3 Color no es la única señal | Rayado de "sin índice", leyenda | 6.5 | Parcial | El rayado existe; falta comprobar WCAG 2.1 AA |
| NFR4 Desde 360 px | Web Next.js | 3.2.2 | No verificado | |
| NFR5 Desempeño del mapa y la barra | Mapa en cliente; snapshots como arreglos | 3.2.2 | No verificado | Sin medición de 3 s y 500 ms |
| NFR6 Correo en 15 minutos | `index-alert-check`, `notification-delivery`, `mail` | 3.5.4 | Implementado | Cada etapa es un trabajo encolado; no hay medición |
| NFR7 Extensibilidad | Fenómenos definidos por datos | 6.4 | Implementado | |
| NFR8 Sin datos que identifiquen | Región y fecha sin hora; autor oculto | 6.6, 6.7 | Implementado | |
| NFR9 Suscriptores: correo y preferencias | `notification_subscription`; borrado en cascada | 6.7 | Parcial | La baja y el borrado de la cuenta eliminan los datos; el cifrado no está documentado |
| NFR10 Acceso protegido | Keycloak, `x-minimum-role` | 6.1, 6.7 | Parcial | Roles implementados; HTTPS depende del hosting |
| NFR11 Origen de la cifra y fecha | `computed_at` en el índice | 3.4 | Parcial | La fecha existe; el tipo de dato de origen no |
| NFR12 Cálculos reproducibles | `phenomenon_revision`, `partition_version`, `weighting_key` en cada snapshot | 3.4, 6.5 | Parcial | No se conservan las versiones anteriores de la función |
| NFR13 Disponibilidad | `/health`, reintentos, índice anterior conservado | 6.8 | Parcial | Sin hosting; no se mide el 99 % |
| NFR14 Mantenibilidad | Contrato, CI, ADR, pruebas, manuales | 3.1 | Implementado | |
| NFR15 Origen de cada registro | — | — | Previsto | Un reporte guarda su autor y, si vino de una carga, `load_id`; no hay un campo de origen (sintético, captura o queja) |

Pruebas: Vitest con Keycloak y PostgreSQL reales en Testcontainers en la
API, y Playwright contra una API simulada en la web. Dos pruebas son
intermitentes y están anotadas, sin resolver: una de Playwright en
`account-filters.spec.ts` y una de la API sobre el redondeo del índice en
`phenomenon-index.e2e-spec.ts`.

## 8. Decisiones abiertas y riesgos de diseño

### 8.1 Decisiones cerradas desde la versión 2.0

| Id | Tema | Cierre |
|---|---|---|
| D2 | Proveedor de correo y su límite | SMTP: Mailpit en local y Gmail en los despliegues (ADR 0027) |
| D5 | Qué es una "zona" | Deja de aplicar: el SRS 3.1 ya no usa RP3 |
| D6 | Suscriptor con varias zonas | Un correo por cuenta y chequeo, con hasta diez regiones (ADR 0029) |
| D8 | Parpadeo de nivel cerca de un umbral | Se compara con el mejor valor de la ventana y no se avisa dos veces por el mismo empeoramiento (ADR 0029) |
| D10 | Retención de reportes y del índice | Los reportes se conservan; los snapshots, siete días y después el último de cada día (ADR 0023) |
| D13 | Reverificación del correo | Lo confirma Keycloak antes de reemplazarlo (ADR 0028) |
| D14 | Forma de la operación pública del índice | Una operación por fenómeno con un valor por región, más el historial |
| — | Cómputo con EventBridge y Lambda | Sustituido por pg-boss (ADR 0018); el ADR 0017 quedó superseded |

### 8.2 Decisiones abiertas

| Id | Decisión | Valor por defecto del diseño | Responsable | Estado |
|---|---|---|---|---|
| D1 | Hosting de la API, la web, la base y Keycloak | El servicio web necesita un proceso Node; la API necesita PostgreSQL con PostGIS y trabajos continuos | Equipo | Abierta |
| D3 | Proveedor del mapa base | URL de estilo en una variable de entorno | Equipo | Abierta |
| D15 | Desactivar cuentas y registrar los cambios de rol (FR14) | Previsto; hoy el cambio de rol no deja registro | Equipo | Abierta |
| D16 | Que el administrador decida por fenómeno si admite quejas (FR5, FR18) | Hoy cualquier fenómeno publicado admite reportes | Equipo | Abierta |
| D17 | Origen de cada registro y aviso «Datos de prueba» (NFR11, NFR15, FR2, FR12) | Previsto | Equipo | Abierta |
| D18 | ADR 0030 sigue como `proposed` aunque está implementado | Pasarlo a `accepted` | Equipo | Abierta |

### 8.3 Riesgos de diseño

Se suman a R1 a R12 del SPMP.

| Id | Riesgo | Mitigación | Contingencia |
|---|---|---|---|
| RD1 | El equipo opera Keycloak: actualizaciones, respaldos y memoria de la JVM | Contenedor y base propios; hostname propio | Pasar a un proveedor OIDC administrado y migrar usuarios |
| RD2 | Licencia de IMEPLAN no declarada (ADR 0010) | Nada derivado se versiona; se descarga al cargar | Pedir permiso o sustituir por las colonias del INE |
| RD3 | Los reportes no se revisan y pueden usarse de mala fe | La función de ponderación debe resistirlo; retiro por un administrador | Revisión previa o límite por cuenta, con un ADR nuevo |
| RD4 | Cambiar la función o un peso cambia el mapa de reportes pasados | El historial solo se muestra desde el último cambio del mapa (ADR 0023) | Reconstruir el historial con una carga (ADR 0032) |
| RD5 | Dependencias que bloquean TypeScript 7 (`dependency-cruiser`, `typescript-eslint`) | Fijar la versión 6 | Sustituir la herramienta |
| RD8 | `express-openapi-validator` es punto único de conformidad (último release anterior a NestJS 12) | Schemathesis como segunda defensa | Cambiar el validador |
| RD9 | Rotar el secreto que firma el token de baja inutiliza los enlaces de todos los correos ya enviados | Documentado en el ADR 0029 | Esas personas inician sesión para darse de baja |
| RD10 | Una partición nueva puede retirar la región que alguien sigue y esa suscripción calla | Documentado en el ADR 0029 | Avisar al suscriptor en una versión posterior |
| RD11 | pg-boss vive en la misma base que los datos y su carga compite con ella | Colas con una sola ejecución por fenómeno y candados de asesoría | Mover los trabajos a su propia base |
| RD12 | Dos pruebas intermitentes pueden ocultar fallos reales | Están anotadas y aisladas | Corregirlas en un issue aparte |

## Anexo A. Modelo 4+1 y diagramas

Los diagramas están en la sección que los explica. Las figuras usan
Mermaid, que GitHub y VS Code (con la extensión correspondiente) dibujan
sin archivos de imagen. Esta tabla dice dónde está cada vista.

| Vista | Figuras | Propósito |
|---|---|---|
| Desarrollo | Figura 1 (sección 3.1) | Cómo se organiza el código |
| Lógica | Figura 3 (sección 3.4) y Figura 4 (sección 3.5.1) | Entidades y ciclo de vida |
| Proceso | Figuras 5, 6 y 7 (sección 3.5) y Figuras 9, 10 y 11 (sección 6) | Cómo se comporta en ejecución |
| Física | Figura 2 (sección 3.3) | Dónde corre cada pieza |
| Escenarios | Figura 8 (sección 3.6) | Qué hace cada actor |

## Anexo B. Cambios respecto de la versión 2.0

| Tema | Versión 2.0 | Versión 3.0 |
|---|---|---|
| Referencia de requisitos | SRS 1.0 (FR1 a FR18, NFR1 a NFR15, RP1 a RP4) | SRS 3.1 (FR1 a FR20, NFR1 a NFR15); sin RP |
| Casos de uso | C1 a C12 propios | C1 a C18 del SRS |
| Agrupación de fenómenos | Sin categorías | Categorías cerradas gestionadas por administradores (ADR 0020) |
| Planificación del cómputo | EventBridge y Lambda, previsto | pg-boss dentro de la API, implementado (ADR 0018) |
| Índice | Solo el último cómputo, previsto | Índice con suavizado por vida media, puntos de color y snapshots (ADR 0021 a 0024) |
| Historial | Descartado (ADR 0016) | Snapshots de siete días y después uno por día; mapa y barra de historial (ADR 0023) |
| Reportes | Contrato listo; API prevista | Implementados; carga masiva y reconstrucción (ADR 0031 a 0033) |
| Queja formal | No existía | Por fenómeno, mostrada al confirmar un reporte (ADR 0030) |
| Avisos y correo | Previsto | Implementados: suscripciones, regla de aviso, entrega por SMTP e historial (ADR 0027 a 0029) |
| Idioma | No existía | Por cuenta, en la web y en el correo (ADR 0025) |
| Correo de la cuenta | Sin reverificación (D13) | Lo confirma Keycloak (ADR 0028) |
| Operaciones del contrato | 21, de ellas 4 con la API prevista | 38, todas implementadas |
| Datos sintéticos | Previsto como generador | Herramienta de pruebas que usa la carga CSV |
| Decisiones abiertas | D1 a D14 | D1, D3 y D15 a D18; las demás cerradas |
| Diagramas | Figuras 1 a 9, todas en el Anexo A | Once figuras, cada una en la sección que la explica; actualizadas la arquitectura, el despliegue, el modelo de datos, los casos de uso, el cómputo del índice y la edición del perfil; nuevas las de avisos y carga masiva |
