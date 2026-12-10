<p align="center"><img src="img/logo.png" alt="QuetzalSoft" width="100"></p>

<h1 align="center">Manual Técnico<br>Phenomena Atlas</h1>

<p align="center"><strong>Sistema de Alerta Temprana del Área Metropolitana de Guadalajara</strong></p>

<p align="center">QuetzalSoft</p>

**Integrantes del equipo**

- José Alejandro Labourdette-Lartigue Soto
- Carolina Chi Arceo
- Dulce María Navarro Medina
- Edgar Hiram Torres del Toro

---

## Índice

1. Introducción
2. Arquitectura en una página
3. Requisitos
   - 3.1 Hardware
   - 3.2 Software
   - 3.3 Puertos
   - 3.4 Versiones principales
4. Instalación paso a paso
   - 4.1 Clonar el espacio de trabajo
   - 4.2 Obtener acceso al paquete del contrato
   - 4.3 Levantar la API
   - 4.4 Levantar la web
   - 4.5 Verificar la instalación
   - 4.6 Arranque diario y actualizaciones
5. Configuración
   - 5.1 API (`api/.env`)
   - 5.2 Web (`web/.env.local`)
   - 5.3 Keycloak
6. Estructura del código
   - 6.1 Contrato (`contracts/`)
   - 6.2 API (`api/src/`)
   - 6.3 Web (`web/`)
7. Base de datos
   - 7.1 Migraciones
   - 7.2 Crear una migración nueva
   - 7.3 Datos que no van en el repositorio
   - 7.4 Reiniciar la base de datos local
8. Tareas en segundo plano
   - 8.1 Colas
   - 8.2 Configuración y observación
9. Flujo de trabajo
   - 9.1 Ramas (Gitflow)
   - 9.2 Cambios que cruzan componentes
   - 9.3 Versionado del contrato
   - 9.4 Decisiones de arquitectura (ADR)
   - 9.5 Convenciones
10. Pruebas y calidad
    - 10.1 Qué se prueba y cómo
    - 10.2 Antes de correr las pruebas
    - 10.3 Verificaciones en GitHub Actions
11. Problemas comunes
12. Post mortem
    - 12.1 Las migraciones no corrían en Windows
    - 12.2 Las pruebas de la API se quedaban colgadas
    - 12.3 Choque de puertos en las pruebas de la web
    - 12.4 El índice suavizado dejaba de calcularse
    - 12.5 La reconstrucción del historial daba un salto
    - 12.6 Dos ADR con el mismo número

Anexo A. Referencias  
Anexo B. Glosario técnico

---

## 1. Introducción

Este manual permite que un desarrollador nuevo levante Phenomena Atlas en su máquina, entienda cómo está organizado el código y haga cambios sin romper el sistema.

**Público.** Desarrolladores con conocimientos básicos de TypeScript, Docker, Git y la línea de comandos de Linux o macOS.

**Alcance.** Cubre la instalación local, la configuración, la organización del código, la base de datos, las tareas en segundo plano, el flujo de trabajo y las pruebas. No cubre el despliegue en un servidor de producción.

**Documentos relacionados.** El diseño detallado está en el SDD. Las decisiones de arquitectura y sus razones están en los ADR de `docs/adr/` del repositorio del sistema. Este manual remite a ellos en lugar de repetirlos.

**Convenciones.** Los comandos, nombres de archivo, variables y rutas se escriben como están en el código, en inglés. Todo el texto de los repositorios (código, comentarios, commits y documentación) está en inglés.

## 2. Arquitectura en una página

Phenomena Atlas son tres repositorios públicos que se comunican a través de un contrato único, y solo la API toca la base de datos.

![Figura 1. Componentes en desarrollo local: tres procesos de la aplicación y tres contenedores.](img/figura-01.png)

*Figura 1. Componentes en desarrollo local: tres procesos de la aplicación y tres contenedores.*

La web y el navegador llaman a la API; la API es la única que habla con PostGIS, verifica las sesiones de Keycloak y envía correo. El navegador inicia sesión directamente en las páginas de Keycloak.

| Repositorio | Carpeta local | Contenido |
|---|---|---|
| `QuetzalSoft/phenomena-atlas` | raíz del espacio de trabajo | Contrato de la API, documentación del dominio, ADR, documentos de ingeniería |
| `QuetzalSoft/phenomena-atlas-api` | `api/` | API en NestJS, migraciones, configuración de servicios locales |
| `QuetzalSoft/phenomena-atlas-web` | `web/` | Aplicación web en Next.js con el mapa en MapLibre GL JS |

**El contrato es la interfaz.** El archivo `contracts/main.tsp`, escrito en TypeSpec, se compila a `contracts/generated/openapi.yaml` y a tipos de TypeScript. Se publica como el paquete privado `@quetzalsoft/phenomena-atlas-contract` en GitHub Packages. La API se verifica contra él y la web genera sus tipos a partir de él. Si el código y el contrato no coinciden, se corrige el código.

**Servicios locales.** Corren en contenedores definidos en `api/compose.yaml`:

- **PostgreSQL con PostGIS:** datos del sistema y geometrías de las regiones.
- **Keycloak:** inicio de sesión, registro y correos de cuenta. La API solo verifica los tokens y decide los permisos.
- **Mailpit:** recibe todo el correo en desarrollo; nada llega a un buzón real.

La API y la web corren fuera de Docker, como procesos de Node.js.

## 3. Requisitos

Para desarrollar se necesita una máquina con Linux o macOS, 8 GB de RAM como mínimo, Docker, Node.js 26 y Bun.

### 3.1 Hardware

| Recurso | Mínimo | Recomendado |
|---|---|---|
| RAM | 8 GB | 16 GB |
| CPU | 4 núcleos | 8 núcleos |
| Disco libre | 10 GB | 20 GB |
| Red | Conexión a internet para instalar dependencias y para cargar las regiones | — |

Estos valores son una aproximación, no un requisito probado en varias máquinas. Salen de una medición en un solo equipo (Fedora Linux 44, Intel Core i7-13650HX, 15 GiB de RAM). Ahí, la pila completa en modo desarrollo ocupa unos 1,6 GiB de RAM recién arrancada: Keycloak 523 MiB, la API 574 MiB, la web 425 MiB, PostGIS 78 MiB y Mailpit 14 MiB. Al mínimo se sumó lo que ocupan el sistema operativo y un navegador, con un margen del 25 %. Al recomendado se sumaron las pruebas, que levantan otro PostGIS y otro Keycloak, y un editor de código.

El proyecto ocupa unos 3,5 GB de disco: 1,8 GB de imágenes de Docker, 1 GB de dependencias de Node, 0,6 GB de caché de compilación de Next.js y 0,1 GB de base de datos. A eso se suman Docker, Node, Bun y los navegadores de Playwright.

La API en modo desarrollo (`bun run dev`) ocupa unos 470 MiB más que en modo compilado (`bun run start`), porque incluye el vigilante de Nest que recompila al guardar.

### 3.2 Software

| Herramienta | Versión | Nota |
|---|---|---|
| Sistema operativo | Linux o macOS | En Mac con Apple silicon, PostGIS corre emulado y tarda en arrancar |
| Git | Reciente | Con una llave SSH registrada en GitHub: los componentes se clonan por SSH |
| Docker | Docker Engine o Docker Desktop, con Compose | Debe estar en ejecución |
| Node.js | 26 o superior (archivo `.node-version`) | Obligatorio. Sin él, Bun lo sustituye y las pruebas de la API se cuelgan |
| Bun | Reciente | Gestor de paquetes del proyecto |
| GitHub CLI (`gh`) | Reciente | Con sesión iniciada y acceso a la organización QuetzalSoft |
| OpenSSL | Cualquiera | Para generar secretos locales |

### 3.3 Puertos

Estos puertos deben estar libres en la máquina:

| Puerto | Servicio |
|---|---|
| 1025 | SMTP de Mailpit |
| 3000 | Aplicación web |
| 3100 | Panel de tareas de pg-boss (opcional) |
| 3200 | Aplicación web durante las pruebas extremo a extremo |
| 5432 | PostgreSQL con PostGIS |
| 8000 | API |
| 8025 | Buzón web de Mailpit |
| 8080 | Keycloak |

### 3.4 Versiones principales

| Componente | Versión |
|---|---|
| NestJS | 12.4 |
| Kysely | 0.29 |
| pg-boss | 12.40 |
| Next.js | 16.4 |
| React | 19.3 |
| MapLibre GL JS | 6.16 |
| TypeScript | 6.0 |
| PostgreSQL con PostGIS (imagen) | `postgis/postgis:18-3.6` |
| Keycloak (imagen) | `quay.io/keycloak/keycloak:26.8.1` |
| Mailpit (imagen) | `axllent/mailpit:v1.33.1` |

Las versiones exactas de cada dependencia están en los `package.json`, `bun.lock` y `compose.yaml` de cada repositorio.

## 4. Instalación paso a paso

La instalación completa toma seis pasos: clonar, obtener acceso al contrato, levantar la API, levantar la web, verificar y, desde entonces, el arranque diario.

### 4.1 Clonar el espacio de trabajo

```bash
git clone git@github.com:QuetzalSoft/phenomena-atlas.git
cd phenomena-atlas
./scripts/bootstrap.sh
```

`bootstrap.sh` clona la API y la web dentro del repositorio del sistema. Si ya están clonadas, solo trae los cambios. El resultado es esta estructura, que debe ser igual en todas las máquinas:

```
phenomena-atlas/   repositorio del sistema
├── api/           QuetzalSoft/phenomena-atlas-api (repositorio aparte)
└── web/           QuetzalSoft/phenomena-atlas-web (repositorio aparte)
```

Las carpetas `api/` y `web/` están excluidas en el `.gitignore` del repositorio del sistema: cada una tiene su propio Git.

### 4.2 Obtener acceso al paquete del contrato

La API y la web dependen de `@quetzalsoft/phenomena-atlas-contract`, publicado en privado en GitHub Packages. Instalarlo requiere un token con permiso `read:packages`, exportado en cada terminal donde se ejecute `bun install`:

```bash
gh auth refresh -s read:packages
export GITHUB_TOKEN=$(gh auth token)
```

### 4.3 Levantar la API

Desde la carpeta `api/`:

```bash
cd api
cp .env.example .env
bun install
docker compose up -d --wait
bun run build
bun run migrate
bun run set-role 00000000-0000-4000-8000-000000000001 admin
bun run load-regions
bun run dev
```

| Comando | Qué hace | Cuándo se repite |
|---|---|---|
| `cp .env.example .env` | Crea la configuración local con valores de desarrollo (sección 5) | Solo la primera vez |
| `bun install` | Instala las dependencias, incluido el paquete del contrato | Al cambiar `package.json` |
| `docker compose up -d --wait` | Levanta PostGIS (5432), Keycloak (8080) y Mailpit (8025 y 1025) y espera a que estén listos | Cada vez que se trabaja |
| `bun run build` | Compila la API a `dist/`; los tres comandos siguientes corren desde ahí | Antes de `migrate` cuando hay migraciones nuevas |
| `bun run migrate` | Aplica las migraciones pendientes a la base de datos | Al traer cambios con migraciones nuevas |
| `bun run set-role … admin` | Da el rol de administrador al usuario `admin` del realm de desarrollo | Una vez por base de datos |
| `bun run load-regions` | Construye la versión 1 de la partición de regiones con datos del INEGI y el IMEPLAN | Una vez por base de datos |
| `bun run dev` | Arranca la API en `http://localhost:8000` y la recompila al guardar | Cada vez que se trabaja |

`load-regions` descarga los datos en ese momento, así que necesita internet. Los datos nunca se guardan en el repositorio, por lo que cada base de datos los carga una vez. Se niega a correr si ya existe una partición. Dos cargas separadas por meses pueden diferir un poco, porque la capa del IMEPLAN no tiene una edición fija.

### 4.4 Levantar la web

En una segunda terminal, con `GITHUB_TOKEN` exportado también ahí:

```bash
cd web
cp .env.example .env.local
openssl rand -base64 32
bun install
bun run dev
```

Copie la salida de `openssl rand -base64 32` en la variable `AUTH_SECRET` de `.env.local` antes de `bun run dev`. La web queda en `http://localhost:3000`.

### 4.5 Verificar la instalación

1. Abra `http://localhost:3000/dashboard`. La página revisa la API desde el servidor y desde el navegador; ambos deben aparecer como alcanzables.
2. Inicie sesión con `admin` / `admin` (administrador) o `dev` / `dev` (usuario). Estas cuentas vienen del realm local de Keycloak y solo existen en desarrollo.
3. Como `admin`, abra `http://localhost:3000/admin/regions`. El mapa muestra unas 1 470 regiones en los cuatro municipios.
4. Abra `http://localhost:8025`. Ahí llega todo el correo que envían Keycloak y la API.

### 4.6 Arranque diario y actualizaciones

Una vez instalado, el arranque diario usa dos terminales:

```bash
cd api && docker compose up -d --wait && bun run dev   # terminal 1
cd web && bun run dev                                  # terminal 2
```

Después de traer cambios de la API que agregan migraciones, ejecute `bun run build && bun run migrate` en `api/`. Después de traer cambios que suben la versión del contrato, ejecute `bun install` en `api/` y en `web/`.

## 5. Configuración

La configuración vive en tres lugares: el archivo `.env` de la API, el archivo `.env.local` de la web y el archivo del realm de Keycloak. Los valores de los archivos de ejemplo funcionan sin cambios en desarrollo, salvo `AUTH_SECRET` de la web.

### 5.1 API (`api/.env`)

| Variable | Valor local | Para qué sirve |
|---|---|---|
| `PORT` | `8000` | Puerto de la API |
| `WEB_ORIGIN` | `http://localhost:3000` | Origen de la web que CORS permite; varios se separan con comas |
| `VALIDATE_RESPONSES` | `false` | Valida cada respuesta contra el contrato. Activo en pruebas |
| `DATABASE_URL` | `postgres://phenomena:phenomena@localhost:5432/phenomena_atlas` | Conexión a PostgreSQL con PostGIS |
| `AUTH_ISSUER` | `http://localhost:8080/realms/phenomena-atlas` | Emisor esperado de los tokens |
| `AUTH_AUDIENCE` | `phenomena-atlas-api` | Audiencia esperada de los tokens |
| `AUTH_JWKS_URL` | `…/protocol/openid-connect/certs` | Claves públicas para verificar la firma de los tokens |
| `JOB_WORKERS` | `true` | Si este proceso ejecuta tareas en segundo plano. Con `false` solo las encola (sección 8) |
| `KEYCLOAK_TOKEN_URL` | `…/protocol/openid-connect/token` | Donde la cuenta de servicio de la API obtiene su token |
| `KEYCLOAK_ADMIN_URL` | `http://localhost:8080/admin/realms/phenomena-atlas` | API de administración de Keycloak, para editar datos de cuentas |
| `KEYCLOAK_ADMIN_CLIENT_ID` | `phenomena-atlas-account-admin` | Cliente de la cuenta de servicio |
| `KEYCLOAK_ADMIN_CLIENT_SECRET` | `dev-only-account-admin-secret` | Secreto de ese cliente; solo válido en desarrollo |
| `SMTP_HOST`, `SMTP_PORT` | `localhost`, `1025` | Servidor de correo: Mailpit en desarrollo |
| `SMTP_SSL`, `SMTP_STARTTLS` | `false`, `false` | Cifrado de la conexión SMTP |
| `SMTP_USER`, `SMTP_PASSWORD` | vacíos | Credenciales SMTP; Mailpit no las pide |
| `SMTP_FROM`, `SMTP_FROM_NAME` | `no-reply@phenomena-atlas.local`, `Phenomena Atlas` | Remitente de los correos |
| `UNSUBSCRIBE_TOKEN_SECRET` | `dev-only-unsubscribe-token-secret` | Firma los enlaces de baja de los correos. La API no arranca sin ella. Cambiarla invalida los enlaces ya enviados |
| `NOTIFICATIONS_ENABLED` | sin definir (activo) | Con `false` apaga la detección de alertas y el envío de avisos |
| `NOTIFICATIONS_DAILY_MAIL_LIMIT` | sin definir (300) | Máximo de correos de aviso por día, contado en hora de la Ciudad de México |
| `WEB_BASE_URL` | sin definir (el primer `WEB_ORIGIN`) | Dirección de la web para los enlaces de los correos |

### 5.2 Web (`web/.env.local`)

| Variable | Valor local | Para qué sirve |
|---|---|---|
| `API_URL` | `http://localhost:8000` | La API, como la alcanza el servidor de Next.js. Puede ser una dirección interna |
| `NEXT_PUBLIC_API_URL` | `http://localhost:8000` | La API, como la alcanza el navegador. Se incrusta al compilar |
| `AUTH_URL` | `http://localhost:3000` | Dirección propia de la web; Auth.js arma con ella sus URL de retorno |
| `AUTH_SECRET` | vacío: hay que generarlo | Cifra la cookie de sesión. Se genera con `openssl rand -base64 32` |
| `AUTH_KEYCLOAK_ID` | `phenomena-atlas-web` | Cliente de Keycloak de la web |
| `AUTH_KEYCLOAK_ISSUER` | `http://localhost:8080/realms/phenomena-atlas` | Realm donde se inicia sesión |
| `NEXT_PUBLIC_MAP_STYLE_URL` | `https://tiles.openfreemap.org/styles/liberty` | Estilo del mapa base para MapLibre. Vacío muestra un fondo liso bajo las capas de datos |

### 5.3 Keycloak

El realm `phenomena-atlas` está definido en `api/keycloak/phenomena-atlas-realm.json`, que es su fuente de verdad. Keycloak corre en modo desarrollo e importa el realm solo cuando no existe todavía.

- **Clientes:** `phenomena-atlas-web`, con el que la web inicia sesión (código de autorización con PKCE), y `phenomena-atlas-account-admin`, la cuenta de servicio con la que la API edita datos de usuarios.
- **Usuarios de desarrollo:** `admin` / `admin` y `dev` / `dev`.
- **Registro de cuentas:** activo, con verificación de correo. Los correos llegan a Mailpit.
- **Idiomas:** español e inglés.
- **Consola de administración:** `http://localhost:8080`, con `admin` / `admin`.

> **Los cambios hechos en la consola se pierden.** Para cambiar el realm, edite el archivo y recree el contenedor:
>
> ```bash
> docker compose up -d --force-recreate keycloak
> ```

## 6. Estructura del código

El código sigue tres reglas: el contrato se escribe antes que el código, la API organiza cada módulo por casos de uso con el dominio al centro, y la web solo habla con la API.

### 6.1 Contrato (`contracts/`)

| Archivo | Contenido |
|---|---|
| `main.tsp` | Contrato completo de la API en TypeSpec. Es la fuente de verdad |
| `lib/geojson.tsp` | Tipos geoespaciales (polígonos, multipolígonos) |
| `generated/openapi.yaml` | Documento OpenAPI compilado. Nunca se edita a mano |
| `generated/types.d.ts` | Tipos de TypeScript generados del OpenAPI |
| `package.json` | Nombre y versión del paquete publicado |

`bun run build` en `contracts/` compila el OpenAPI y regenera los tipos. El documento generado se guarda en el repositorio para que cada pull request muestre el cambio real de la interfaz.

### 6.2 API (`api/src/`)

| Carpeta | Contenido |
|---|---|
| `libs/api` | Filtro de errores con la forma `Error` del contrato y validación de solicitudes con `express-openapi-validator` |
| `libs/auth` | Verificación del token de Keycloak (firma, emisor, vigencia, audiencia) |
| `libs/db` | Conexión con Kysely, transacciones y ejecutor de migraciones |
| `libs/identity` | Cliente de la API de administración de Keycloak |
| `libs/jobs` | Cola de tareas con pg-boss |
| `libs/mail` | Envío de correo por SMTP |
| `libs/csv`, `libs/locale` | Formato de archivos CSV e idioma de cada cuenta |
| `modules/account` | Cuentas, roles, autorización por rol mínimo, perfil e idioma |
| `modules/region` | Municipios, partición de regiones, versiones y validación espacial |
| `modules/category` | Categorías de fenómenos |
| `modules/phenomenon` | Definición de fenómenos, función de ponderación, cómputo e historial del índice |
| `modules/incident-report` | Reportes de incidentes y carga masiva por CSV |
| `modules/notification` | Suscripciones, detección de alertas y envío de avisos |
| `modules/health` | Sonda `GET /health` |
| `main.ts`, `app.module.ts` | Arranque de la aplicación |
| `migrate.ts`, `set-role.ts`, `load-regions.ts` | Comandos de línea que corren sin levantar la API |

**Organización de un módulo.** Cada módulo tiene la misma forma. Por ejemplo, `modules/incident-report/`:

```
incident-report/
├── commands/      casos de uso que cambian datos
│                  (file-incident-report, load-incident-reports, remove-incident-report)
├── queries/       casos de uso que leen datos
│                  (get-incident-report, list-my-incident-reports, ...)
├── domain/        reglas del negocio, sin NestJS ni Kysely
├── database/      puerto del repositorio (*.repository.port.ts)
│                  y su implementación con Kysely
└── incident-report.module.ts
```

**Reglas de dependencia:**

1. Un controlador llama a comandos y consultas de su módulo, nunca al repositorio.
2. El dominio no importa NestJS, Kysely ni servicios externos: define puertos que otras capas implementan.
3. Un módulo usa a otro solo por eventos o por su fachada `*.public.ts`.
4. Una operación del contrato que exige sesión y no declara `x-minimum-role` es un error: la API se niega a servirla. Una ruta que el contrato no declara responde 404.

### 6.3 Web (`web/`)

| Ruta (`app/`) | Pantalla | Acceso |
|---|---|---|
| `/` | Mapa público por categoría y fenómeno, con leyenda y barra temporal | Público |
| `/dashboard` | Estado del sistema: API alcanzable desde el servidor y el navegador | Público |
| `/unsubscribe` | Baja de un aviso desde el enlace del correo | Público, con el enlace |
| `/account` | Datos de la cuenta, idioma y cambio de correo | Usuario |
| `/reports/new` | Presentar un reporte de incidente | Usuario |
| `/reports/mine` | Mis reportes | Usuario |
| `/notifications` | Historial de avisos y suscripciones | Usuario |
| `/reports` | Reportes sin autor, con filtros | Analista |
| `/reports/load` | Carga masiva de reportes por CSV | Analista |
| `/admin/accounts` | Cuentas y roles | Administrador |
| `/admin/categories` | Categorías | Administrador |
| `/admin/phenomena`, `/admin/phenomena/[id]` | Lista y editor de fenómenos | Administrador |
| `/admin/regions`, `/admin/regions/history` | Editor de la partición e historial de versiones | Administrador |
| `/auth/*`, `/api/auth` | Inicio y cierre de sesión con Auth.js y Keycloak | Público |

| Carpeta (`src/`) | Contenido |
|---|---|
| `features/` | Una carpeta por funcionalidad: `index-map`, `map`, `region`, `phenomenon`, `category`, `incident-report`, `notification`, `account`, `system-status` |
| `components/` | Componentes compartidos: encabezado, navegación, campos de formulario, selector de idioma |
| `lib/api`, `lib/auth` | Cliente de la API y sesión |
| `i18n/` | Mensajes en español e inglés (`messages/es.json`, `messages/en.json`) |

**Reglas de la web:**

1. Llama a la API solo con `openapi-fetch` y los tipos generados del contrato, nunca con `fetch` a mano.
2. El servidor de Next.js no accede a la base de datos ni define acciones de servidor; reutiliza el token del usuario.
3. Los datos del servidor se guardan en caché con TanStack Query, y el estado del mapa (categoría, fenómeno, día) vive en la URL.
4. El mapa con MapLibre GL JS se dibuja siempre en el navegador.

## 7. Base de datos

La base de datos es PostgreSQL con la extensión PostGIS, y su esquema se construye con migraciones escritas en TypeScript con Kysely, en `api/database/migrations/`.

### 7.1 Migraciones

Se aplican en orden por el prefijo de fecha del nombre del archivo. El prefijo solo ordena; no es la fecha en que se escribió la migración.

| Migración | Qué hace |
|---|---|
| `enable_postgis` | Activa la extensión PostGIS |
| `create_account` | Tabla de cuentas: identificador de Keycloak, nombre, correo y rol |
| `index_account_search` | Índices para buscar cuentas por texto |
| `create_region_partition` | Municipios, versiones de la partición, regiones y su estado por versión |
| `create_phenomenon` | Fenómenos con características y función de ponderación en JSON |
| `create_incident_report` | Reportes de incidentes: fenómeno, región, día y valores por característica |
| `add_account_profile_edits` | Fecha de la última edición del perfil |
| `add_phenomenon_refresh_interval` | Intervalo de recálculo por fenómeno |
| `create_phenomenon_index` | Índice por fenómeno y región, y registro de cada cómputo |
| `install_pg_boss` | Esquema de pg-boss, congelado para la versión fijada |
| `rename_category_characteristic_to_choice` | Cambia el tipo de característica `category` a `choice` en los datos existentes |
| `create_category` | Categorías de fenómenos |
| `add_phenomenon_index_smoothing` | Suavizado del índice |
| `add_phenomenon_index_color_stops` | Cortes de color del mapa por fenómeno |
| `create_phenomenon_index_snapshot` | Historial del índice: una foto por cómputo |
| `replace_index_smoothing_weight_with_half_life` | Cambia el peso de suavizado por una vida media y un valor de reposo |
| `add_account_locale` | Idioma de cada cuenta |
| `add_phenomenon_notification_settings` | Configuración de avisos por fenómeno |
| `create_notification_subscription` | Suscripciones a fenómenos y regiones |
| `create_incident_report_load` | Registro de cada carga masiva por CSV |
| `create_phenomenon_index_rebuild_request` | Solicitudes de reconstrucción del historial |
| `create_index_alerts` | Alertas detectadas y su envío |
| `add_phenomenon_formal_complaint` | Mensaje y contactos de denuncia formal por fenómeno |

Comandos, desde `api/`:

```bash
bun run build && bun run migrate        # aplica las migraciones pendientes
bun run build && bun run migrate down   # revierte la última
```

### 7.2 Crear una migración nueva

1. Cree un archivo en `api/database/migrations/` con el formato `AAAAMMDDHHMMSS_descripcion_en_ingles.ts`, con un prefijo mayor que el de la última migración.
2. Exporte una función `up(db: Kysely<unknown>)` con el cambio, y `down` si el cambio puede revertirse.
3. Comente en el código las restricciones que no son evidentes y el ADR que las justifica, como hacen las migraciones existentes.
4. Ejecute `bun run build && bun run migrate` y corra las pruebas.

Una actualización de pg-boss que cambie la versión de su esquema necesita su propia migración, generada con `getMigrationPlans` y congelada en `database/pg-boss/`. Sin ella, la API y las pruebas no arrancan.

### 7.3 Datos que no van en el repositorio

Los límites de municipios y colonias y la población no se guardan en ningún repositorio. `bun run load-regions` los descarga en el momento:

- **Municipios y población:** INEGI, Marco Geoestadístico 2020 y Censo 2020 por manzana.
- **Colonias:** IMEPLAN, capa `sigmetro:ColoniaJalisco` por WFS.

El comando recorta cada colonia a su municipio, resuelve traslapes, convierte el área sin cubrir en regiones «fuera de colonias» y suma la población de las manzanas de cada región.

### 7.4 Reiniciar la base de datos local

Para empezar de cero, desde `api/`:

```bash
docker compose down -v
docker compose up -d --wait
bun run build
bun run migrate
bun run set-role 00000000-0000-4000-8000-000000000001 admin
bun run load-regions
```

> `docker compose down -v` borra el volumen de la base de datos y todo lo que contiene. Keycloak guarda sus datos dentro del contenedor, así que también vuelve a su estado inicial: las cuentas creadas a mano se pierden.

## 8. Tareas en segundo plano

El cálculo del índice, el historial y los avisos por correo corren como tareas de pg-boss dentro del mismo proceso de la API, guardadas en la misma base de datos.

### 8.1 Colas

| Cola | Qué hace | Cuándo se dispara |
|---|---|---|
| `phenomenon-index` | Calcula el índice de un fenómeno en todas las regiones y guarda una foto en el historial | Según el intervalo de recálculo de cada fenómeno publicado, y al publicarlo o cambiar su definición |
| `phenomenon-index-fan-out` | Pide un cálculo de cada fenómeno publicado | Al guardar una versión nueva de la partición de regiones |
| `phenomenon-index-history-thinning` | Conserva todas las fotos de los últimos 7 días y, de las anteriores, solo la última de cada día | Todos los días a las 3:30, hora de la Ciudad de México |
| `phenomenon-index-rebuild` | Reconstruye el historial de un fenómeno desde una fecha, hasta un año atrás | Después de una carga masiva con reportes anteriores al último cálculo |
| `index-alert-check` | Revisa si alguna región empeoró lo suficiente para avisar | Cada vez que un cálculo guarda una foto |
| `notification-delivery` | Prepara los correos de aviso de una foto revisada | Después de `index-alert-check` |
| `mail` | Envía por SMTP cualquier correo de la API | Cuando un módulo deja un correo por enviar |

Las cuatro colas del índice usan la política `stately` de pg-boss: como máximo una tarea en espera y una en ejecución por clave. Por eso una ráfaga de cambios a un fenómeno produce un solo cálculo. Una tarea que falla se reintenta. Un correo se reintenta cinco veces durante cerca de media hora y después queda como fallido, visible en el panel de tareas. Un servidor de correo lento o caído nunca hace fallar una petición a la API.

### 8.2 Configuración y observación

- El esquema de pg-boss lo instalan las migraciones, no pg-boss. pg-boss arranca con `migrate: false` y su versión está fijada exactamente (sección 7.2).
- `JOB_WORKERS=false` crea un proceso que encola tareas y registra horarios, pero no ejecuta ninguna. Eso incluye el envío de correo.
- **Panel de tareas:** desde `api/`, `bun run jobs:dashboard` abre en `http://127.0.0.1:3100` un panel con las colas, las tareas y sus errores.
- Si un cálculo falla, se revierte y el mapa sigue mostrando el cálculo anterior completo.

## 9. Flujo de trabajo

El proyecto trabaja con Gitflow: todo cambio entra por un pull request a `develop` con una aprobación, `main` solo recibe liberaciones, y un cambio que cruza componentes se hace en tres pull requests en un orden fijo. Seguir este flujo evita conflictos entre ramas, cambios sin revisar y versiones del contrato que no coinciden entre la API y la web.

### 9.1 Ramas (Gitflow)

| Rama | Propósito | Recibe cambios de |
|---|---|---|
| `main` | Producción: solo versiones liberadas | Solo `develop` (liberaciones) y `hotfix/*` |
| `develop` | Integración del trabajo del sprint | Ramas de tarea, por pull request |
| Rama de tarea | Una por tarea, creada desde `develop` | — |
| `hotfix/*` | Corrección urgente sobre `main` | Se fusiona de vuelta en `develop` |

Pasos para una tarea:

1. Actualice `develop` y cree una rama para la tarea desde ahí.
2. Haga los cambios con commits pequeños y abra un pull request hacia `develop`.
3. Espere a que pasen las verificaciones de GitHub Actions y a que otro integrante lo apruebe.
4. Fusione el pull request y borre la rama de la tarea.

En los tres repositorios, `main` y `develop` están protegidas:

- Los cambios entran solo por pull request; un push directo se rechaza.
- Cada pull request necesita una aprobación.
- Ninguna de las dos ramas se puede borrar ni reescribir con force-push.
- En `main`, los pull requests se fusionan con un commit de fusión y la verificación `source-branch` rechaza todo lo que no venga de `develop` o `hotfix/*`.
- En el repositorio del sistema, la verificación `contract` debe pasar en ambas ramas.

### 9.2 Cambios que cruzan componentes

Un cambio que toca el contrato y el código se hace en tres pull requests, que nunca se fusionan fuera de este orden:

1. **Repositorio del sistema.** Cambie `contracts/main.tsp`, ejecute `bun run build`, suba la versión en `contracts/package.json`, guarde el documento regenerado y fusione en `develop`. Se publica una versión preliminar `X.Y.Z-dev.N`.
2. **API.** Suba la versión del contrato en `package.json`, implemente el cambio y demuestre con las pruebas que cumple el contrato.
3. **Web.** Suba la versión del contrato y use los tipos nuevos.

### 9.3 Versionado del contrato

| Evento | Versión publicada | Etiqueta |
|---|---|---|
| Fusión en `develop` con cambios en `contracts/**` | `X.Y.Z-dev.N` (preliminar) | `next` |
| Fusión en `main` con cambios en `contracts/**` | `X.Y.Z` (estable) | `latest` |

Un cambio solo de documentación no publica versión. Un cambio incompatible hace fallar la verificación `contract`, que compara el contrato con el anterior usando `oasdiff`. Para quitar o renombrar un campo se usa el patrón expandir y contraer: primero se agrega la forma nueva, luego se migran todos los clientes y, en una versión posterior, se quita la forma vieja.

### 9.4 Decisiones de arquitectura (ADR)

Una decisión que limita el trabajo futuro se registra como ADR en `docs/adr/` del repositorio del sistema, con su estado, fecha, contexto, decisión y consecuencias. Un ADR que cambia otro lo declara con *Amends* o *Supersedes*. Antes de numerar un ADR nuevo se revisan también los pull requests abiertos, para no repetir un número.

### 9.5 Convenciones

- Todo el texto de los repositorios va en inglés: código, comentarios, commits, documentación y títulos de tareas.
- Los commits siguen el formato `tipo(ámbito): descripción`, por ejemplo `feat(phenomenon): …` o `fix(index): …`. Un `!` después del tipo marca un cambio incompatible.
- El trabajo se sigue en el GitHub Project «Phenomena Atlas» de la organización, no por repositorio.
- Cada componente tiene un `AGENTS.md` con sus comandos y reglas. Si este manual y un `AGENTS.md` no coinciden, manda el `AGENTS.md`.

## 10. Pruebas y calidad

Cada pull request corre en GitHub Actions la verificación de tipos, el linter, la compilación y las pruebas, y no se fusiona si algo falla.

### 10.1 Qué se prueba y cómo

| Qué | Herramienta | Comando | Dónde viven |
|---|---|---|---|
| Tipos | TypeScript | `bun run typecheck` | API y web |
| Estilo y reglas de código | ESLint, sin advertencias permitidas | `bun run lint` | API y web |
| Reglas de dominio de la API | Vitest | `bun run test` | `api/src/**/*.spec.ts` |
| API extremo a extremo | Vitest con Testcontainers: PostGIS, Keycloak y Mailpit reales en contenedores | `bun run test` | `api/tests/*.e2e-spec.ts` |
| Unidades de la web | Vitest | `bun run test` | `web/src/**/*.test.ts` |
| Web extremo a extremo | Playwright con Chromium, contra una API simulada | `bun run test:e2e` | `web/tests/e2e/` |
| Contrato | Compilación de TypeSpec y comparación con `oasdiff` | Automático en cada pull request | Repositorio del sistema |

### 10.2 Antes de correr las pruebas

- **Docker debe estar en ejecución.** Las pruebas de la API levantan sus propios contenedores y no usan los de `compose.yaml`. La primera vez descargan las imágenes y tardan más.
- **Node.js 26 debe estar instalado.** Sin él, las pruebas de la API se cuelgan.
- Las pruebas extremo a extremo de la web necesitan el navegador de Playwright: `bunx playwright install chromium` la primera vez. Sirven la web en el puerto 3200 y la API simulada en el 8100, y no corren en paralelo porque comparten esa API simulada.
- En la API, las respuestas se validan contra el contrato durante las pruebas (`VALIDATE_RESPONSES`). Una respuesta con un campo que el contrato no declara hace fallar la prueba.

### 10.3 Verificaciones en GitHub Actions

| Repositorio | Pasos en cada pull request |
|---|---|
| `phenomena-atlas` | Compila el contrato, comprueba que el documento generado coincide y detecta cambios incompatibles con `oasdiff` (`contract`); verifica el origen de los pull requests a `main` (`source-branch`); publica el paquete al fusionar |
| `phenomena-atlas-api` | `bun install --frozen-lockfile`, `typecheck`, `lint`, `build`, `test`; `source-branch` |
| `phenomena-atlas-web` | `bun install --frozen-lockfile`, `typecheck`, `lint`, `test`, instalación de Chromium, `test:e2e`; `source-branch` |

## 11. Problemas comunes

La mayoría de los problemas al instalar vienen de un token que falta, un puerto ocupado o un paso que se saltó.

| Síntoma | Causa | Solución |
|---|---|---|
| `bun install` responde 401 o 403 | `GITHUB_TOKEN` no está exportado en esa terminal, o el token no tiene `read:packages` | Repita los comandos de la sección 4.2 en esa terminal |
| `bootstrap.sh` no puede clonar | No hay llave SSH registrada en GitHub | Registre la llave y pruebe con `ssh -T git@github.com` |
| Un servicio no arranca | Otro programa ya usa su puerto | Libere el puerto (tabla de la sección 3.3) |
| La API no arranca y menciona el secreto de baja | Falta `UNSUBSCRIBE_TOKEN_SECRET` en `.env` | Copie de nuevo la variable desde `.env.example` |
| La API no arranca y menciona pg-boss | El esquema de pg-boss no está instalado o no coincide con la versión | Ejecute `bun run build && bun run migrate` |
| Errores de tablas o columnas que no existen | Hay migraciones nuevas sin aplicar | Ejecute `bun run build && bun run migrate` |
| Las pruebas de la API se quedan colgadas | Node.js no está instalado y Bun lo sustituye | Instale Node.js 26 o superior |
| PostGIS tarda mucho en arrancar | Mac con Apple silicon: la imagen solo existe para amd64 y corre emulada | Espere; las pruebas ya contemplan hasta 2 minutos |
| `load-regions` se niega a correr | Ya existe una partición en esa base de datos | No hace falta correrlo de nuevo; para empezar de cero, vea la sección 7.4 |
| `load-regions` falla al descargar | Sin internet, o el servicio del INEGI o del IMEPLAN no responde | Revise la conexión y vuelva a intentarlo más tarde |
| El inicio de sesión redirige a un error | Falta `AUTH_SECRET` en `web/.env.local`, o Keycloak no está en ejecución | Genere el secreto (sección 4.4) y revise `docker compose ps` |
| `/dashboard` muestra la API inalcanzable desde el navegador | `NEXT_PUBLIC_API_URL` no apunta a la API, o la API no está en ejecución | Revise la variable y que la API responda en `http://localhost:8000/health` |
| Un cambio al realm de Keycloak no se aplica | El realm solo se importa al crear el contenedor | `docker compose up -d --force-recreate keycloak` |
| No llega un correo de confirmación | En desarrollo, todo el correo va a Mailpit | Abra `http://localhost:8025` |
| Una pantalla de administración responde 403 | La cuenta no tiene el rol necesario | Use `admin` / `admin`, o asigne el rol con `bun run set-role <id> admin` |
| El mapa se ve sin fondo | `NEXT_PUBLIC_MAP_STYLE_URL` está vacía o el proveedor no responde | Revise la variable; las capas de datos se dibujan igual |

## 12. Post mortem

Esta sección registra seis incidentes técnicos del desarrollo; todos se detectaron y corrigieron en pocos días, sin afectar al cliente.

### 12.1 Las migraciones no corrían en Windows

**Resumen del incidente:** `bun run migrate` fallaba en Windows y no aplicaba ninguna migración.

**Descripción detallada:** El ejecutor de migraciones carga cada archivo de `database/migrations/` con una importación dinámica. En Linux y macOS funcionaba; en Windows la importación fallaba antes de aplicar la primera migración.

**Cronología del incidente:** Se detectó al instalar el proyecto en un equipo con Windows y se corrigió el 16 de noviembre de 2026.

**Causa raíz:** El ejecutor pasaba a `import()` la ruta del archivo tal cual. Una ruta absoluta de Windows, como `C:\Users\…`, no es una URL válida para los módulos de JavaScript.

**Respuesta al incidente:** El ejecutor convierte cada ruta en una URL de archivo con `pathToFileURL` antes de importarla (`api/src/libs/db/migrator.ts`).

**Acciones correctivas y preventivas:** El entorno de desarrollo se acotó a Linux y macOS, que son los sistemas que este manual documenta.

**Aprobaciones y revisiones:** Revisión por pares del pull request.

### 12.2 Las pruebas de la API se quedaban colgadas

**Resumen del incidente:** La suite de pruebas de la API no terminaba nunca en algunas máquinas.

**Descripción detallada:** Las pruebas arrancaban, pero se quedaban detenidas sin error ni resultado.

**Cronología del incidente:** Se detectó al preparar el entorno desde cero y quedó documentado en la guía de instalación del 16 de noviembre de 2026.

**Causa raíz:** En las máquinas sin Node.js instalado, Bun ocupa su lugar al ejecutar los scripts. Las pruebas de la API dependen de Node.js y se cuelgan con Bun.

**Respuesta al incidente:** Se instaló Node.js en las máquinas afectadas.

**Acciones correctivas y preventivas:** Node.js 26 pasó a ser un requisito obligatorio, fijado en `.node-version` y en el campo `engines` de cada `package.json`, y documentado en los requisitos.

**Aprobaciones y revisiones:** Revisión por pares del pull request.

### 12.3 Choque de puertos en las pruebas de la web

**Resumen del incidente:** Las pruebas extremo a extremo de la web fallaban por tiempo agotado cuando el panel de tareas de pg-boss estaba abierto.

**Descripción detallada:** Con el panel en ejecución, las pruebas iniciaban sesión contra el panel en lugar de contra la web y no encontraban las pantallas esperadas.

**Cronología del incidente:** Apareció al agregar el panel de pg-boss y se corrigió el 1 de diciembre de 2026.

**Causa raíz:** El panel escucha en el puerto 3100. Playwright reutiliza un servidor que ya esté escuchando en el puerto configurado, así que tomaba el panel como si fuera la web.

**Respuesta al incidente:** Las pruebas sirven la web en el puerto 3200.

**Acciones correctivas y preventivas:** Los puertos del proyecto quedaron listados en los requisitos (sección 3.3) para que no se repitan.

**Aprobaciones y revisiones:** Revisión por pares del pull request.

### 12.4 El índice suavizado dejaba de calcularse

**Resumen del incidente:** Un fenómeno con suavizado podía quedar sin poder recalcular su índice.

**Descripción detallada:** Cuando un fenómeno pasaba mucho tiempo sin calcularse, o sus valores habían decrecido casi a cero, el cálculo fallaba cada vez con el error de PostgreSQL `value out of range: underflow`.

**Cronología del incidente:** Se detectó y se corrigió el 7 de diciembre de 2026.

**Causa raíz:** El suavizado multiplica el índice anterior por 0.5 elevado al tiempo transcurrido entre la vida media. Tras muchas vidas medias, ese producto queda por debajo del número más pequeño que representa un `double`, y PostgreSQL rechaza redondearlo a cero.

**Respuesta al incidente:** Después de 1000 vidas medias no se conserva nada del índice anterior, y un producto menor que el `double` normal más pequeño se toma como cero.

**Acciones correctivas y preventivas:** Se agregaron pruebas con intervalos largos y valores cercanos a cero.

**Aprobaciones y revisiones:** Revisión por pares del pull request.

### 12.5 La reconstrucción del historial daba un salto

**Resumen del incidente:** Después de una carga masiva, el historial reconstruido mostraba un salto en su primer día y perdía el día anterior.

**Descripción detallada:** La reconstrucción empezaba desde cero, así que su primer paso contaba de golpe todos los reportes anteriores. Además, borraba la foto que cerraba el día anterior a su fecha de inicio.

**Cronología del incidente:** Se detectó al probar la carga masiva con datos históricos y se corrigió el 7 de diciembre de 2026.

**Causa raíz:** La decisión original (ADR 0032) no consideraba partir de la última foto válida antes de la fecha de la carga.

**Respuesta al incidente:** Una reconstrucción con suavizado continúa desde la última foto anterior a su fecha, si se hizo con la misma definición y la misma partición, y solo reemplaza el historial desde su primer paso. La excepción es el límite de un año atrás, que empieza desde cero.

**Acciones correctivas y preventivas:** La regla quedó registrada en el ADR 0033, con pruebas de reconstrucción sobre un historial existente.

**Aprobaciones y revisiones:** Revisión por pares del pull request y del ADR.

### 12.6 Dos ADR con el mismo número

**Resumen del incidente:** Dos decisiones de arquitectura distintas quedaron numeradas como 0019.

**Descripción detallada:** El ADR del tipo de característica `choice` y el del correo por SMTP usaban el mismo número, lo que hacía ambiguas las referencias entre documentos.

**Cronología del incidente:** Se detectó y se corrigió el 3 de diciembre de 2026.

**Causa raíz:** Los dos ADR se escribieron en ramas paralelas, y cada rama tomó el siguiente número libre en ese momento.

**Respuesta al incidente:** El ADR del correo pasó al número 0027, después de los números que ya ocupaban otros pull requests abiertos, y se actualizaron sus referencias.

**Acciones correctivas y preventivas:** Antes de numerar un ADR nuevo se revisan también los pull requests abiertos, no solo la rama `develop`.

**Aprobaciones y revisiones:** Revisión por pares del pull request.

## Anexo A. Referencias

| Documento | Ubicación | Para qué consultarlo |
|---|---|---|
| Guía de instalación | `README.md` del repositorio del sistema | Instalación desde cero, en inglés |
| Reglas del sistema | `AGENTS.md` del repositorio del sistema | Contrato, ramas, convenciones |
| Reglas de cada componente | `api/AGENTS.md`, `web/AGENTS.md` | Comandos y reglas propias de la API y la web. Mandan sobre este manual |
| Arquitectura | `docs/architecture.md` en cada repositorio | Cómo encajan las piezas |
| Glosario del dominio | `docs/domain.md` | Vocabulario común del equipo |
| Roles y permisos | `docs/roles.md` | Qué puede hacer cada rol |
| Flujo de liberación | `docs/release.md` | Cómo se libera un cambio que cruza componentes |
| Decisiones de arquitectura | `docs/adr/` | Las decisiones y sus razones |
| Contrato | `contracts/main.tsp` y `contracts/generated/openapi.yaml` | Todas las operaciones de la API |
| SRS | `docs/software engineering/` | Requisitos del sistema |
| SDD | `docs/software engineering/` | Diseño del sistema |
| SPMP | `docs/software engineering/` | Plan del proyecto |

## Anexo B. Glosario técnico

| Término | Significado |
|---|---|
| ADR | Registro de decisión de arquitectura (*Architecture Decision Record*) |
| API | Interfaz de programación por la que la web y otros clientes piden datos al sistema |
| Contrato | Definición de todas las operaciones de la API, escrita en TypeSpec y compilada a OpenAPI |
| CQRS | Separación entre operaciones que cambian datos (comandos) y las que solo los leen (consultas) |
| Fenómeno | Lo que el atlas mapea, como violencia de género o calidad del agua. Se define con datos, no con código |
| Función de ponderación | Árbol de operaciones que convierte los reportes de una región en su índice |
| Gitflow | Modelo de ramas con `main` para producción, `develop` para integración y ramas por tarea y por corrección urgente |
| Índice | Valor que la función de ponderación da a cada región y que decide su color en el mapa |
| JWKS | Conjunto de claves públicas con el que se verifica la firma de un token |
| OIDC, PKCE | Protocolo de inicio de sesión de Keycloak y la extensión que protege su intercambio de códigos |
| Partición | Conjunto de regiones que cubre exactamente los cuatro municipios. Cada cambio crea una versión nueva |
| pg-boss | Biblioteca de colas de tareas que guarda sus tareas en PostgreSQL |
| PostGIS | Extensión de PostgreSQL para guardar y consultar geometrías |
| Realm | Espacio de Keycloak con sus propios usuarios, clientes y configuración |
| Región | Área del mapa con un identificador estable, un nombre y una población |
| Reporte de incidente | Declaración de una cuenta sobre un fenómeno en una región y un día |
| Suavizado | Mezcla del índice nuevo con el anterior según una vida media, para que el mapa no cambie de golpe |
| Testcontainers | Biblioteca que levanta contenedores de Docker durante las pruebas |
