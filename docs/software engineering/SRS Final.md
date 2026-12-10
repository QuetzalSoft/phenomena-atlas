# Especificación de Requerimientos de Software

**QuetzalSoft · Casa de desarrollo**

- **Nombre del proyecto:** Sistema de Alerta Temprana del Área Metropolitana de Guadalajara (Phenomena Atlas)
- **Cliente:** CINVESTAV Unidad Guadalajara
- **Realizadores del proyecto:** Carolina Chi Arceo, Dulce María Navarro Medina, José Alejandro Labourdette-Lartigue Soto, Edgar Hiram Torres del Toro
- **Versión del documento:** 3.1 (9 de diciembre de 2026)
- **Fecha de entrega del proyecto:** 11 de diciembre de 2026

# Historial de Revisiones

*Tabla 1 Historial de revisiones*

| Responsable                | Fecha      | Razón de los cambios realizados                                                                                                                                                                                                                                                                                                                                                                                                                                                | Versión |
|----------------------------|------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------|
| Dulce María Navarro Medina | 6/11/2026  | Primera versión acordada con el cliente.                                                                                                                                                                                                                                                                                                                                                                                                                                       | 1.0     |
| Dulce María Navarro Medina | 9/11/2026  | Las colonias sin índice se muestran en gris con rayas, no en verde (FR2). Se elimina la publicación en Telegram (FR19) porque el cliente no la solicitó.                                                                                                                                                                                                                                                                                                                       | 2.0     |
| Dulce María Navarro Medina | 25/11/2026 | Registro de cuentas de usuario; enviar quejas requiere iniciar sesión (FR14, FR18). Edición de colonias con versiones (FR20).                                                                                                                                                                                                                                                                                                                                                  | 3.0     |
| Dulce María Navarro Medina | 9/12/2026  | Nuevo formato del documento: requisitos en tablas, problemática, características de los usuarios e historias de usuario. El fenómeno Violencia de género no admite quejas y el administrador decide qué fenómenos las admiten (FR6, FR18). El administrador define cada cuánto se recalcula el índice de cada fenómeno (FR17). Los avisos se envían solo cuando el nivel de una colonia sube (FR11, FR12). Suscribirse a los avisos por correo requiere iniciar sesión (FR12). | 3.1     |

# 1. Introducción

El presente documento es una especificación de requisitos de software (SRS) del Sistema de Alerta Temprana del Área Metropolitana de Guadalajara (Phenomena Atlas). Está estructurado con base en el estándar IEEE Recommended Practice for Software Requirements Specifications ANSI/IEEE 830-1998.

## 1.1 Propósito

Este SRS especifica qué debe hacer el Sistema de Alerta Temprana del AMG (Phenomena Atlas) y bajo qué condiciones. Reúne en un solo lugar lo que el equipo acordó con el cliente, el CINVESTAV Unidad Guadalajara: los fenómenos que se miden, cómo se representan en el mapa, cómo se avisa al usuario cuando algo cambia y qué datos alimentan cada cálculo.

Lo usará el cliente para validar que sus peticiones quedaron recogidas y el equipo como guía para diseñar, programar y probar.

## 1.2 Ingeniería de requerimientos

El equipo trabajó con una metodología ágil, con ciclo de vida iterativo e incremental: Scrum para la gestión, con sprints semanales, y Extreme Programming (XP) para las prácticas de ingeniería. Los requerimientos se obtuvieron en reuniones con el cliente y se validaron con él en cada vuelta del proceso; cada cambio acordado generó una versión nueva de este documento.

Las problemáticas encontradas y su solución propuesta pueden observarse en la Tabla 2.

*Tabla 2 Problemática*

| \#  | Problema                                                                                                      | Solución                                                                                                                                  |
|-----|---------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------------------------------------|
| 1   | Tiempo de entrega limitado: la primera entrega es el 11 de diciembre de 2026.                                 | Limitar la primera entrega a dos fenómenos (Violencia de género y Agua) y a los requerimientos que se pueden cumplir en ese tiempo.       |
| 2   | Bajo conocimiento del dominio (sistemas de alerta temprana, violencia de género y agua) por parte del equipo. | Revisión de literatura (Basher, 2006; UNDRR, 2017; WMO, 2018) y reuniones con el cliente para validar cada decisión.                      |
| 3   | Requerimientos cambiantes.                                                                                    | Proceso iterativo de ingeniería de requerimientos: cada cambio acordado con el cliente genera una versión nueva del SRS (1.0, 2.0 y 3.0). |
| 4   | Datos sensibles: la información de violencia de género podría exponer a una víctima.                          | Usar datos sintéticos en la primera entrega y guardar las quejas sin teléfono ni dirección (NFR8).                                        |
| 5   | Tecnologías nuevas para la mayoría del equipo (PostGIS, MapLibre, Keycloak, TypeSpec).                        | Prototipos y capacitación antes de implementar, y un contrato de la API escrito primero que guía a la API y a la web.                     |

Debido a las problemáticas y soluciones planteadas, se siguió el proceso de la Figura 1 para el desarrollo de la ingeniería de requerimientos.

![Figura 1 Diagrama de procesos para el desarrollo de los requerimientos](figuras/figura-1.png)

*Figura 1 Diagrama de procesos para el desarrollo de los requerimientos*

## 1.3 Alcance

La plataforma es un sitio web cuyo centro es un mapa de calor de Guadalajara, Zapopan, San Pedro Tlaquepaque y Tonalá, dividido por colonias. Cada colonia se pinta según qué tan alto o bajo es su riesgo en el fenómeno elegido, y quien entra puede ver ese nivel, revisar cómo evolucionó y enterarse cuando cambia.

La primera entrega, el 11 de diciembre de 2026, incluye dos fenómenos: violencia de género y agua. El fenómeno Agua tiene dos capas: Calidad del agua, que muestra el agua sucia o contaminada que llega a los hogares, y Disponibilidad de agua, que muestra si las colonias tienen servicio. El usuario cambia entre ambas con el control de hojas apiladas del mapa.

Para esa entrega el sistema funcionará con datos sintéticos: cifras que genera el equipo, con comportamiento verosímil, pero que no corresponden a hechos ni a personas reales. Las únicas entradas que no provienen del generador son las quejas de los usuarios y los eventos que el analista o especialista capture manualmente. Así se puede probar todo el flujo (cálculo, colores, barra temporal y avisos) sin riesgo de exponer a una víctima ni de usar información protegida por la ley.

**Dentro del alcance:**

- Mapa de calor de tres colores (verde, amarillo y rojo) por colonia, para cada fenómeno o capa. Las colonias que aún no tienen índice calculado se muestran en gris con rayas.
- Índice de fenómenos ampliable, al que se agregan fenómenos nuevos sin rediseñar el sistema.
- Barra deslizante bajo el mapa para recorrer el historial de cada colonia.
- Notificaciones dentro de la página cuando el nivel de una colonia sube.
- Notificaciones fuera de la página por correo electrónico, para quien se suscriba con su cuenta.
- API que calcula los niveles y alimenta la web y futuros clientes.
- Recomendaciones de qué hacer y a dónde reportar, según el fenómeno y el nivel de cada colonia.
- Buzón de quejas para que los usuarios, con su cuenta, reporten de forma anónima un problema sobre un fenómeno en su colonia, en los fenómenos que admiten quejas.
- Registro de cuentas de usuario y gestión de cuentas y roles.
- Edición de los límites y la población de las colonias, con historial de versiones.

**Fuera del alcance:**

- Obtención automática de datos desde redes sociales (scraping).
- Atender directamente emergencias o enviar ayuda. El sistema orienta a la persona y la canaliza a la instancia correspondiente, pero la atención es función del 911 y de las autoridades.
- Garantía de que una colonia en verde es segura; el mapa refleja solo los eventos y quejas registrados.
- Predicción de quién será víctima o agresor, ni información de casos individuales.
- Certificación de la potabilidad del agua; corresponde a las autoridades del agua.
- Actualización en tiempo real: el índice se recalcula con el intervalo que define el administrador para cada fenómeno (FR17).
- Apps para Android e iOS (fase futura).
- Envío de avisos del sistema por Telegram, WhatsApp, SMS u otros medios. Fuera de la página, el sistema solo avisa por correo electrónico.

Se benefician los habitantes de los cuatro municipios, que pueden informarse sobre su colonia, y también los gobiernos locales y estatales y las organizaciones civiles que necesiten cifras agregadas para planear acciones de prevención.

Se elaborarán los principales documentos SPMP, SRS, SDD y MTP, así como los manuales de usuario y técnico.

## 1.4 Definiciones, acrónimos y abreviaciones

En la Tabla 3, mostrada a continuación, se mencionan los términos utilizados a lo largo del documento.

*Tabla 3 Tabla de definiciones*

| Término                   | Definición                                                                                                                                                                                                                                                                 |
|---------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| SRS                       | Software Requirements Specification: especificación de requisitos de software, como la presente.                                                                                                                                                                           |
| SPMP                      | Software Project Management Plan: plan de gestión del proyecto de software.                                                                                                                                                                                                |
| SDD                       | Software Design Document: documento de diseño del software.                                                                                                                                                                                                                |
| MTP                       | Master Test Plan: plan maestro de pruebas.                                                                                                                                                                                                                                 |
| Usuario                   | Persona que usa la aplicación web. Sin iniciar sesión consulta el mapa y recorre el historial. Para suscribirse a los avisos por correo y para enviar quejas necesita una cuenta con rol de usuario, que crea ella misma; puede darse de baja de los avisos cuando quiera. |
| Cuenta                    | Registro de una persona en el sistema, con correo, nombre y uno de tres roles: usuario, analista o especialista, o administrador.                                                                                                                                          |
| Analista o especialista   | Persona con cuenta en el panel que registra eventos sobre los fenómenos y genera, carga y aprueba los datos.                                                                                                                                                               |
| Administrador             | Persona con cuenta en el panel que gestiona las cuentas del panel y los fenómenos, y define la gravedad, los pesos y los umbrales del cálculo.                                                                                                                             |
| Stakeholder               | Persona u organización con interés en el resultado del proyecto, como el cliente o las autoridades, sin formar parte del equipo.                                                                                                                                           |
| Equipo de desarrollo      | Los cuatro integrantes que diseñan, programan, prueban y documentan el sistema.                                                                                                                                                                                            |
| Fenómeno                  | Tema de riesgo que el sistema mide y muestra, como violencia de género o agua.                                                                                                                                                                                             |
| Capa                      | Vista de datos dentro de un fenómeno; por ejemplo, Calidad del agua y Disponibilidad de agua dentro del fenómeno Agua.                                                                                                                                                     |
| Control de hojas apiladas | Botón del mapa con icono de hojas superpuestas que despliega las capas del fenómeno activo.                                                                                                                                                                                |
| Índice de fenómenos       | Menú donde el usuario elige qué fenómeno ver.                                                                                                                                                                                                                              |
| Mapa de calor             | Mapa que colorea cada colonia según su nivel de riesgo.                                                                                                                                                                                                                    |
| Nivel de riesgo           | Clasificación de una colonia en verde (bajo), amarillo (medio) o rojo (alto). En la capa Disponibilidad de agua los mismos colores indican el estado del servicio (FR8).                                                                                                   |
| Sin dato                  | Estado de una colonia que no tiene índice calculado para el fenómeno o capa y el día seleccionados. Se muestra en gris con rayas y no equivale a riesgo bajo (FR2).                                                                                                        |
| Índice                    | Valor que se calcula por colonia y fenómeno o capa, cada cuanto lo defina el administrador,, y que determina su nivel de riesgo.                                                                                                                                           |
| Evento                    | Registro de un hecho relacionado con un fenómeno en una colonia, con fecha y tipo. Lo genera el generador de datos sintéticos o lo captura el analista o especialista.                                                                                                     |
| Panel                     | Sección de acceso restringido de la aplicación web, con inicio de sesión, donde trabajan el analista o especialista y el administrador.                                                                                                                                    |
| Datos sintéticos          | Datos generados por el equipo que imitan patrones plausibles sin describir hechos ni personas reales; se usan en la primera entrega.                                                                                                                                       |
| Colonia                   | Unidad geográfica en que se divide el mapa; cada colonia tiene su propio color.                                                                                                                                                                                            |
| Queja                     | Reporte anónimo que un usuario registra sobre un fenómeno en una colonia. Solo se admite en los fenómenos que el administrador habilita para ello.                                                                                                                         |
| Barra temporal            | Control deslizante bajo el mapa para elegir el día que se muestra.                                                                                                                                                                                                         |
| AMG / ZMG                 | Área (o Zona) Metropolitana de Guadalajara; ambos nombres se refieren al mismo territorio.                                                                                                                                                                                 |
| FR / NFR                  | Requisito funcional (algo concreto que el sistema debe hacer) / requisito no funcional (cómo debe comportarse el sistema: rapidez, seguridad, facilidad de uso).                                                                                                           |
| API                       | Punto de acceso por el que la página web y otros programas solicitan datos al sistema.                                                                                                                                                                                     |

## 1.5 Referencias

- Basher, R. (2006). Global early warning systems for natural hazards: systematic and people-centred. *Philosophical Transactions of the Royal Society A*, 364(1845), 2167–2182. https://doi.org/10.1098/rsta.2006.1819
- IEEE. (1998). *830-1998 - IEEE Recommended Practice for Software Requirements Specifications*. IEEE.
- Sommerville, I. (2011). *Software Engineering* (9.ª ed.). Boston, Massachusetts: Pearson.
- United Nations Office for Disaster Risk Reduction. (2017). Early warning system. *Sendai Framework Terminology on Disaster Risk Reduction*. Obtenido de: https://www.undrr.org/terminology/early-warning-system
- World Meteorological Organization. (2018). *Multi-hazard Early Warning Systems: A Checklist*. Ginebra: WMO.

## 1.6 Resumen

Este documento está seccionado de la siguiente manera:

**Capítulo 1. Introducción:** describe el objetivo del documento, el proceso de ingeniería de requerimientos, el alcance del sistema y los términos propios del sistema.

**Capítulo 2. Descripción general:** explica la perspectiva del producto, sus funciones, los tipos de usuario y las condiciones que limitan el desarrollo.

**Capítulo 3. Requerimientos:** especifica los requisitos de las interfaces, los funcionales, los no funcionales, los de la base de datos lógica y los casos de uso, con sus diagramas.

# 2. Descripción General

En esta sección se presenta una visión general del sistema, sus componentes y sus funciones.

## 2.1 Perspectiva del Producto

La plataforma es independiente: no forma parte de otro sistema. En la entrega del 11 de diciembre se alimenta de los datos sintéticos que produce el propio equipo, de las quejas de los usuarios y de los eventos que el analista o especialista capture manualmente. Su función es traducir esas cifras en un color por colonia que cualquier persona entienda de un vistazo. Quien visita el sitio decide qué fenómeno y qué capa mirar, mueve la barra temporal para comparar días y, si lo desea, deja su correo para enterarse de los cambios aunque no tenga la página abierta.

Los componentes principales son:

- **Frontend (cliente web):** permitirá visualizar el mapa de calor de cada fenómeno, cambiar de capa con las hojas apiladas cuando el fenómeno tenga más de una, recorrer el historial con la barra temporal, consultar los avisos, suscribirse por correo y enviar quejas (estas dos con su cuenta). También incluirá el panel, la sección con inicio de sesión para el analista o especialista y el administrador. Toda la información la obtendrá de la API. El inicio de sesión y el registro de cuentas se hacen con Keycloak. Se desarrolla con React y TypeScript, y el mapa se dibuja con MapLibre GL JS.
- **Backend (API del sistema):** se divide en cuatro partes: el motor de cálculo, que recalcula, con el intervalo que define el administrador para cada fenómeno, el índice y el color de cada colonia y detecta si el nivel subió; el registro de fenómenos, catálogo donde cada fenómeno declara nombre, capas y método de cálculo; el servicio de notificaciones, que publica los cambios de nivel en la web y envía correos a los suscriptores; y los servicios del panel. La API se desarrolla con NestJS. Una parte quedará abierta al público, pero solo con totales por colonia.
- **Base de datos:** contiene los eventos, las quejas, los niveles calculados por colonia y día, el catálogo de fenómenos, los correos suscritos, las cuentas y las versiones de las colonias. Se usa PostgreSQL con la extensión PostGIS, que permite guardar y consultar los polígonos de cada colonia.

La API y la aplicación web son dos proyectos independientes que se comunican mediante un contrato de endpoints. El contrato se escribe primero en TypeSpec y de él se genera automáticamente la definición OpenAPI que comparten ambos proyectos. En la Figura 2 se muestra el diagrama general de comunicación del sistema.

![Figura 2 Diagrama general de comunicación](figuras/figura-2.png)

*Figura 2 Diagrama general de comunicación*

Una visión general del sistema se puede apreciar en el caso de uso general mostrado en la Figura 3.

![Figura 3 Caso de uso general del sistema](figuras/figura-3.png)

*Figura 3 Caso de uso general del sistema*

## 2.2 Funciones del Producto

Partiendo del caso de uso general de la Figura 3, se listan las funciones que tendrá el sistema:

1.  **Mapa de calor por colonia.** Muestra en verde, amarillo o rojo el nivel de riesgo de cada colonia en el fenómeno elegido, y en gris con rayas las colonias sin índice calculado.
2.  **Índice de fenómenos y capas.** El usuario elige el fenómeno en el índice y la capa con el control de hojas apiladas; el fenómeno Agua tiene las capas Calidad del agua y Disponibilidad de agua.
3.  **Barra temporal.** Al deslizarla, el mapa cambia de color si el nivel de una colonia cambió o se queda igual si no cambió.
4.  **Notificaciones.** Avisos dentro de la página y por correo cuando el nivel de una colonia sube.
5.  **Fenómenos ampliables.** Se agregan fenómenos y capas nuevos, como inundaciones, sin cambiar el código del cliente web.
6.  **Recomendaciones.** Al seleccionar una colonia se muestra qué hacer y a dónde reportar, según el fenómeno y el nivel.
7.  **Buzón de quejas.** Los usuarios reportan de forma anónima un problema sobre un fenómeno en su colonia, en los fenómenos que admiten quejas.
8.  **Panel.** Carga y aprobación de datos, alta de fenómenos, configuración de la ponderación, edición de colonias y gestión de cuentas, según el rol.

## 2.3 Características de los tipos de usuario

*Tabla 4 Características de usuario del tipo Usuario*

|                 |                                                                                                                                                                                                                                                                              |
|-----------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Tipo de usuario | Usuario                                                                                                                                                                                                                                                                      |
| Formación       | Habitante del Área Metropolitana de Guadalajara. No requiere formación técnica.                                                                                                                                                                                              |
| Habilidades     | Uso de un navegador web en celular, tableta o computadora.                                                                                                                                                                                                                   |
| Actividades     | Consulta el mapa, recorre el historial y recibe avisos en la página. Crea su propia cuenta para suscribirse a los avisos por correo y para enviar quejas; se da de baja de los avisos desde el enlace del correo. Consulta las quejas que envió y edita sus datos de cuenta. |

*Tabla 5 Características de usuario del tipo Analista o especialista*

|                 |                                                                                           |
|-----------------|-------------------------------------------------------------------------------------------|
| Tipo de usuario | Analista o especialista                                                                   |
| Formación       | Persona con cuenta en el panel, asignada por un administrador.                            |
| Actividades     | Desde el panel, registra eventos sobre los fenómenos y genera, carga y aprueba los datos. |

*Tabla 6 Características de usuario del tipo Administrador*

|                 |                                                                                                                                                                                                                                                                                                                                                                                        |
|-----------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Tipo de usuario | Administrador                                                                                                                                                                                                                                                                                                                                                                          |
| Formación       | Persona con cuenta en el panel con rol de administrador.                                                                                                                                                                                                                                                                                                                               |
| Actividades     | Gestiona las cuentas y sus roles, los fenómenos y las capas, y las colonias (límites y población, con historial de versiones). Define cómo se calcula el riesgo: la gravedad de cada tipo de evento, los pesos por antigüedad, los umbrales de color y las demás funciones de ponderación, y cada cuánto se recalcula el índice de cada fenómeno. Decide qué fenómenos admiten quejas. |

## 2.4 Condicionantes

La principal restricción del proyecto es el tiempo: la primera entrega es el 11 de diciembre de 2026, por lo que se limita a dos fenómenos y a datos sintéticos. Además:

- Los datos registrados en el sistema (eventos, quejas y niveles calculados) no podrán alterarse fuera de los procesos de carga, aprobación y recálculo, ni compartirse con terceros, salvo las cifras por colonia de la API pública.
- El sistema se construirá solo con tecnologías web que funcionen en navegadores actuales (Google Chrome, Microsoft Edge, Mozilla Firefox y Safari).
- Para consultar el mapa y recibir información actualizada, la aplicación necesitará estar conectada a Internet en todo momento.
- El funcionamiento dependerá de servicios de terceros, como el mapa base, el hosting y el envío de correos, por lo que su disponibilidad quedará sujeta a las condiciones de cada proveedor.
- El desarrollo se hará con software y bibliotecas de código abierto, con excepción de los servicios externos mencionados.

## 2.5 Suposiciones y dependencias

Se necesita conexión a Internet para usar la plataforma y comunicarse con los servicios externos.

La API y la aplicación web deberán mantenerse en funcionamiento y usar la misma versión del contrato de endpoints.

Los servicios externos (mapa base, hosting y envío de correos) deberán estar disponibles.

# 3. Requerimientos

En esta sección se presentan los requisitos de las interfaces con las que interactúa el sistema, así como el conjunto de requerimientos funcionales, no funcionales y de base de datos lógica, y los casos de uso.

## 3.1 Requerimientos de interfaces

### 3.1.1 Requisitos de la interfaz de usuario

La interfaz debe entenderse sin leer un manual: el mapa, la leyenda y la fecha del último cálculo están siempre visibles (NFR1), y pasar de un fenómeno, capa o día a otro no toma más de 2 clics o toques (NFR2). El color no es la única señal: cada nivel lleva texto o patrón, con contraste conforme a WCAG 2.1 AA (NFR3). El panel muestra al analista o especialista y al administrador solo las acciones de su rol.

### 3.1.2 Requisitos de la interfaz de hardware

El sistema no requiere hardware especial: se usa desde un celular, una tableta o una computadora con un navegador actual y conexión a Internet, desde 360 px de ancho (NFR4). El hosting de la API, la aplicación web y la base de datos será un plan gratuito o académico, por definir.

### 3.1.3 Requisitos de la interfaz de software

Estas son las conexiones de la plataforma con componentes y servicios externos a la aplicación, y su situación actual:

- MapLibre GL JS y un proveedor de mapa base para dibujar el mapa y los límites de colonias (en evaluación).
- Fuente de los límites geográficos de las colonias de la ZMG: límites municipales del INEGI (Marco Geoestadístico 2020), polígonos de colonias del IMEPLAN (SIGmetro) y población del censo 2020 del INEGI.
- Keycloak para el inicio de sesión y el registro de cuentas.
- Uso de un servicio de correo (SMTP o API) para confirmaciones y alertas (por elegir).
- Base de datos PostgreSQL con PostGIS.
- Hosting con plan gratuito o académico para la API, la aplicación web y la base de datos (por definir).

Los actores que interactúan con el sistema se describen en la Tabla 7.

*Tabla 7 Actores del sistema*

| Actor                         | Descripción                                                                                                                                                            |
|-------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Usuario                       | Persona que consulta el mapa, cambia de fenómeno, capa y día, recibe avisos en la página Crea su cuenta para suscribirse a los avisos por correo y para enviar quejas. |
| Analista o especialista       | Registra eventos y genera, carga y aprueba los datos.                                                                                                                  |
| Administrador                 | Gestiona fenómenos, capas, colonias, cuentas y roles; configura la gravedad, los pesos y los umbrales del cálculo, y decide qué fenómenos admiten quejas.              |
| Generador de datos sintéticos | Programa del equipo que produce los datos de prueba de la primera entrega.                                                                                             |
| Servicio de correo            | Entrega los correos a los suscriptores.                                                                                                                                |
| Base de datos                 | Conserva los eventos, las quejas, los niveles por colonia y día, el catálogo de fenómenos y los correos suscritos.                                                     |

## 3.2 Requerimientos funcionales

En esta sección se listan los requisitos funcionales, obtenidos en las reuniones con el cliente. La prioridad es Alta para lo necesario en la primera entrega y Media para lo demás.

### 3.2.1 Mostrar el mapa de los cuatro municipios

*Tabla 8 FR1. Mostrar el mapa de los cuatro municipios*

| Campo         | Mostrar el mapa de los cuatro municipios                                                                                                                                 |
|---------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR1                                                                                                                                                                      |
| Prioridad     | Alta                                                                                                                                                                     |
| Descripción   | Mostrar un mapa interactivo de Guadalajara, Zapopan, San Pedro Tlaquepaque y Tonalá con los límites de cada colonia.                                                     |
| Dependencia   | Ninguna                                                                                                                                                                  |
| Entrada       | Límites de las colonias de los cuatro municipios y mapa base.                                                                                                            |
| Salida        | Mapa interactivo dividido por colonias.                                                                                                                                  |
| Proceso       | • El usuario puede desplazarse y hacer zoom; al abrir, el mapa encuadra los cuatro municipios.<br>• El mapa se divide por colonias y cada colonia tiene su propio color. |
| Precondición  | El servicio de mapa base está disponible.                                                                                                                                |
| Postcondición | El mapa queda listo para colorearse con el fenómeno activo.                                                                                                              |
| Restricciones | —                                                                                                                                                                        |

### 3.2.2 Mapa de calor de tres colores

*Tabla 9 FR2. Mapa de calor de tres colores*

| Campo         | Mapa de calor de tres colores                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
|---------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| Descripción   | Colorear cada colonia según su nivel de riesgo en el fenómeno o capa y el día seleccionados.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Dependencia   | FR1                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| Entrada       | Índices por colonia del fenómeno o capa y del día seleccionados.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Salida        | Colonias coloreadas, leyenda y fecha del último cálculo.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| Proceso       | • Verde, riesgo bajo; amarillo, riesgo medio; rojo, riesgo alto. En la capa Disponibilidad de agua los colores indican el estado del servicio (FR8).<br>• Las colonias sin eventos ni quejas sí tienen índice y se pintan según su índice calculado. Junto al mapa se aclara que el color refleja los eventos y quejas registrados y no necesariamente la situación real.<br>• Las colonias que no tienen índice calculado para el fenómeno o capa y el día seleccionados se pintan en gris con rayas diagonales, nunca en verde: no tener índice no equivale a riesgo bajo. Ocurre, por ejemplo, antes del primer cálculo de un fenómeno, en una colonia nueva tras un cambio de límites, o cuando el cálculo no produce un valor para esa colonia.<br>• Una leyenda visible explica cada color, incluido el gris («Sin dato»), y la fecha del último cálculo.<br>• Mientras se usen datos sintéticos, el mapa muestra un aviso fijo: «Datos de prueba: no representan hechos reales». |
| Precondición  | El motor de cálculo tiene índices para el día seleccionado.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Postcondición | Cada colonia muestra un color, o el gris de «Sin dato», y la leyenda corresponde al fenómeno o capa activa.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Restricciones | Los tres colores (verde, amarillo y rojo) y el gris con rayas son siempre los mismos para todos los fenómenos y capas, y no se pueden cambiar.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |

### 3.2.3 Elegir fenómeno desde el índice

*Tabla 10 FR3. Elegir fenómeno desde el índice*

| Campo         | Elegir fenómeno desde el índice                                                                                                                                                           |
|---------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR3                                                                                                                                                                                       |
| Prioridad     | Alta                                                                                                                                                                                      |
| Descripción   | El usuario elige qué fenómeno ver desde el índice de fenómenos.                                                                                                                           |
| Dependencia   | FR4, FR5                                                                                                                                                                                  |
| Entrada       | Fenómeno elegido en el índice.                                                                                                                                                            |
| Salida        | Mapa, leyenda, barra temporal y capas del fenómeno elegido.                                                                                                                               |
| Proceso       | • En la primera entrega el índice lista Violencia de género y Agua; las capas del agua se eligen con las hojas apiladas (FR4).<br>• Los fenómenos nuevos aparecen al darse de alta (FR5). |
| Precondición  | Hay al menos un fenómeno dado de alta y el mapa está cargado.                                                                                                                             |
| Postcondición | El mapa, la leyenda, la barra temporal y las capas disponibles cambian al fenómeno elegido.                                                                                               |
| Restricciones | Se muestra un fenómeno a la vez.                                                                                                                                                          |

### 3.2.4 Cambiar de capa con el control de hojas apiladas

*Tabla 11 FR4. Cambiar de capa con el control de hojas apiladas*

| Campo         | Cambiar de capa con el control de hojas apiladas                                                                                                 |
|---------------|--------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR4                                                                                                                                              |
| Prioridad     | Alta                                                                                                                                             |
| Descripción   | El mapa tiene un botón con icono de hojas apiladas que despliega las capas del fenómeno activo.                                                  |
| Dependencia   | FR3                                                                                                                                              |
| Entrada       | Capa elegida en el control de hojas apiladas.                                                                                                    |
| Salida        | Mapa, leyenda y barra temporal de la capa elegida.                                                                                               |
| Proceso       | • En el fenómeno Agua, las capas son Calidad del agua (predeterminada) y Disponibilidad de agua.<br>• El nombre de la capa activa queda visible. |
| Precondición  | Hay un fenómeno activo con al menos dos capas dadas de alta (FR5).                                                                               |
| Postcondición | El mapa, la leyenda y la barra temporal muestran la capa elegida.                                                                                |
| Restricciones | Se ve una capa a la vez. Si un fenómeno tiene una sola capa, el botón se oculta o se deshabilita.                                                |

### 3.2.5 Agregar fenómenos y capas nuevos

*Tabla 12 FR5. Agregar fenómenos y capas nuevos*

| Campo         | Agregar fenómenos y capas nuevos                                                                                                                                                                                                                                                                                                                                                                                                                                  |
|---------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR5                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| Descripción   | Dar de alta un fenómeno nuevo, como inundaciones, o una capa nueva dentro de un fenómeno existente, y modificar las características de los fenómenos ya registrados, sin modificar el cliente web.                                                                                                                                                                                                                                                                |
| Dependencia   | FR14                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| Entrada       | Nombre, icono, descripción y método de cálculo del fenómeno o capa; recomendación y medios de contacto por nivel.                                                                                                                                                                                                                                                                                                                                                 |
| Salida        | Fenómeno o capa registrado y visible en el índice.                                                                                                                                                                                                                                                                                                                                                                                                                |
| Proceso       | • Cada fenómeno o capa se registra con nombre, icono, descripción y método de cálculo.<br>• Todos los fenómenos usan las mismas colonias: las de Guadalajara, Zapopan, San Pedro Tlaquepaque y Tonalá. Al dar de alta un fenómeno no se eligen colonias.<br>• También se registran, por cada nivel, la recomendación para la persona y los medios de reporte o contacto (FR10).<br>• El administrador indica si el fenómeno admite quejas de los usuarios (FR18). |
| Precondición  | El usuario inició sesión en el panel como administrador.                                                                                                                                                                                                                                                                                                                                                                                                          |
| Postcondición | El fenómeno aparece en el índice (o la capa en el control de hojas apiladas) y admite notificaciones y suscripciones.                                                                                                                                                                                                                                                                                                                                             |
| Restricciones | El método de cálculo que usará el fenómeno ya debe estar implementado en la API.                                                                                                                                                                                                                                                                                                                                                                                  |

### 3.2.6 Fenómeno Violencia de género

*Tabla 13 FR6. Fenómeno Violencia de género*

| Campo         | Fenómeno Violencia de género                                                                                                                                                                                                                                                                                                                                                                                                                                     |
|---------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR6                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Descripción   | Calcular el riesgo de violencia de género por colonia.                                                                                                                                                                                                                                                                                                                                                                                                           |
| Dependencia   | FR13, FR16, FR17                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| Entrada       | Eventos de violencia de género, gravedad y pesos por antigüedad, y población de mujeres de cada colonia.                                                                                                                                                                                                                                                                                                                                                         |
| Salida        | Índice y nivel por colonia y por día.                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Proceso       | • Índice calculado a partir de los eventos (FR13), ponderados por gravedad y antigüedad, por cada 10,000 mujeres de la colonia.<br>• En la primera entrega, los eventos y la población de mujeres de cada colonia provienen del generador de datos sintéticos (FR16).<br>• La gravedad de cada tipo de evento y los pesos por antigüedad los define el administrador (FR17).<br>• El usuario puede filtrar el mapa para ver solo un tipo de violencia de género. |
| Precondición  | Hay eventos de violencia de género registrados.                                                                                                                                                                                                                                                                                                                                                                                                                  |
| Postcondición | Queda un índice y un nivel por colonia y por día en el historial.                                                                                                                                                                                                                                                                                                                                                                                                |
| Restricciones | Este fenómeno no admite quejas de los usuarios (FR18).                                                                                                                                                                                                                                                                                                                                                                                                           |

### 3.2.7 Fenómeno Agua: capa Calidad del agua

*Tabla 14 FR7. Fenómeno Agua: capa Calidad del agua*

| Campo         | Fenómeno Agua: capa Calidad del agua                                                                                                                                                                                                                       |
|---------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR7                                                                                                                                                                                                                                                        |
| Prioridad     | Alta                                                                                                                                                                                                                                                       |
| Descripción   | Mostrar el riesgo de agua contaminada (agua sucia) por colonia.                                                                                                                                                                                            |
| Dependencia   | FR13, FR16, FR18                                                                                                                                                                                                                                           |
| Entrada       | Eventos y quejas sobre la calidad del agua.                                                                                                                                                                                                                |
| Salida        | Índice y nivel por colonia y por día.                                                                                                                                                                                                                      |
| Proceso       | • Índice calculado a partir de los eventos (FR13) y de las quejas de los usuarios (FR18), ponderados por antigüedad; se colorea igual que los demás fenómenos.<br>• En la primera entrega, los eventos provienen del generador de datos sintéticos (FR16). |
| Precondición  | Hay quejas o eventos registrados sobre la calidad del agua.                                                                                                                                                                                                |
| Postcondición | Queda un índice y un nivel por colonia y por día en el historial.                                                                                                                                                                                          |
| Restricciones | —                                                                                                                                                                                                                                                          |

### 3.2.8 Fenómeno Agua: capa Disponibilidad de agua

*Tabla 15 FR8. Fenómeno Agua: capa Disponibilidad de agua*

| Campo         | Fenómeno Agua: capa Disponibilidad de agua                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
|---------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR8                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Descripción   | Dentro del fenómeno Agua, mostrar si cada colonia tiene servicio de agua.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| Dependencia   | FR13, FR16, FR17, FR18                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| Entrada       | Eventos y quejas sobre la disponibilidad de agua.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Salida        | Estado del servicio por colonia y por día.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| Proceso       | • El color indica el estado del servicio, no un índice de riesgo: verde con servicio; amarillo servicio intermitente, tandeo o corte programado; rojo sin servicio. Las colonias sin estado determinado para el día se muestran en gris con rayas (FR2).<br>• El estado de cada colonia se determina en cada recálculo con los eventos (FR13) y las quejas de los usuarios (FR18) sobre la disponibilidad de agua. El administrador define cuántos eventos o quejas llevan a cada estado (FR17).<br>• En la primera entrega, los eventos provienen del generador de datos sintéticos (FR16). |
| Precondición  | La capa Disponibilidad de agua está dada de alta y hay datos aprobados del servicio de agua (FR13).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| Postcondición | Queda el estado de cada colonia por día en el historial.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| Restricciones | —                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |

### 3.2.9 Barra temporal bajo el mapa

*Tabla 16 FR9. Barra temporal bajo el mapa*

| Campo         | Barra temporal bajo el mapa                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
|---------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR9                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| Descripción   | Una barra deslizante bajo el mapa permite recorrer el historial del fenómeno o capa activa.                                                                                                                                                                                                                                                                                                                                                                                                                |
| Dependencia   | FR2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Entrada       | Día elegido en la barra.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| Salida        | Mapa recoloreado con el nivel de ese día y número de colonias que subieron, bajaron o se mantuvieron.                                                                                                                                                                                                                                                                                                                                                                                                      |
| Proceso       | • Cada paso de la barra es un día; si ese día el índice se recalculó varias veces, se muestra el último cálculo del día.<br>• Al deslizar, el mapa se recolorea con el nivel de ese día; las colonias que no cambiaron conservan su color y las que no tienen índice ese día se muestran en gris con rayas.<br>• Junto a la barra se muestra el día seleccionado y cuántas colonias subieron, bajaron o se mantuvieron frente al día anterior.<br>• Por defecto, la barra se ubica en el día más reciente. |
| Precondición  | El fenómeno o capa activa tiene al menos un día calculado en su historial.                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| Postcondición | El detalle de colonia (FR10) refleja el día elegido.                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| Restricciones | —                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |

### 3.2.10 Detalle de colonia

*Tabla 17 FR10. Detalle de colonia*

| Campo         | Detalle de colonia                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
|---------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR10                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| Descripción   | Al seleccionar una colonia, mostrar una tarjeta con su situación y qué hacer al respecto.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Dependencia   | FR5, FR9                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Entrada       | Colonia seleccionada en el mapa.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| Salida        | Tarjeta con nivel, índice, cambio, fecha y recomendación.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| Proceso       | • Nombre o identificador de la colonia y si su nivel subió, bajó o se mantuvo frente al día anterior.<br>• Nivel actual (bajo, medio o alto), índice y fecha del cálculo. En la capa Disponibilidad de agua se muestra el estado del servicio en lugar del nivel y el índice. Si la colonia no tiene índice para ese día, la tarjeta indica «Sin dato».<br>• Recomendación de acción según el fenómeno y el nivel, con los medios para reportar o pedir ayuda. Ejemplo para la capa Calidad del agua: «No consumas el agua de esta zona. Repórtala a SIAPATEL 073 o al WhatsApp 33 5164 4440». Ejemplo para Violencia de género: «Si necesitas ayuda, llama al 911». |
| Precondición  | El mapa muestra un fenómeno o capa con niveles calculados para la colonia.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| Postcondición | La persona sabe el nivel de la colonia, cómo ha cambiado y a quién acudir.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| Restricciones | Las recomendaciones y los contactos se configuran por fenómeno y nivel (FR5), sin cambiar el código.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |

### 3.2.11 Notificaciones dentro de la página

*Tabla 18 FR11. Notificaciones dentro de la página*

| Campo         | Notificaciones dentro de la página                                                                                                                                                                                                                                                                              |
|---------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR11                                                                                                                                                                                                                                                                                                            |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                            |
| Descripción   | Mientras la página está abierta, avisar cuando el nivel de una colonia sube.                                                                                                                                                                                                                                    |
| Dependencia   | FR10                                                                                                                                                                                                                                                                                                            |
| Entrada       | Colonias cuyo nivel subió tras cada recálculo.                                                                                                                                                                                                                                                                  |
| Salida        | Avisos en el centro de notificaciones de la página.                                                                                                                                                                                                                                                             |
| Proceso       | • Se notifica solo cuando el nivel de una colonia sube tras un recálculo; si baja o se mantiene, no se avisa. Ejemplo: «Calidad del agua en la colonia 07-C subió de amarillo a rojo». El aviso incluye la recomendación de la colonia (FR10).<br>• Un centro de notificaciones guarda los avisos de la sesión. |
| Precondición  | La página está abierta y se hizo un recálculo del índice.                                                                                                                                                                                                                                                       |
| Postcondición | Al pulsar un aviso, el mapa abre el fenómeno, la capa y la colonia del cambio.                                                                                                                                                                                                                                  |
| Restricciones | La página consulta novedades al menos cada 5 minutos.                                                                                                                                                                                                                                                           |

### 3.2.12 Notificaciones por correo

*Tabla 19 FR12. Notificaciones por correo*

| Campo         | Notificaciones por correo                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
|---------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR12                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| Descripción   | Enviar correos a los suscriptores cuando sube el nivel de las colonias y fenómenos que eligieron.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| Dependencia   | FR10, FR14                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| Entrada       | Correo, colonias y fenómenos elegidos por el suscriptor; cambios de nivel tras el recálculo.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Salida        | Correo con los cambios de nivel y su recomendación.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| Proceso       | • El usuario inicia sesión con su cuenta, se suscribe con su correo, elige colonias y fenómenos y acepta el aviso de privacidad.<br>• La suscripción se activa solo tras confirmar desde un enlace enviado al correo.<br>• Cada correo indica fenómeno, colonia, nivel anterior y nuevo, fecha, la recomendación con sus contactos (FR10) y enlace al mapa, e incluye un enlace para darse de baja en un clic.<br>• Mientras se usen datos sintéticos, cada correo aclara que se trata de datos de prueba.<br>• Si el nivel de varias colonias sube en el mismo recálculo, se envía un solo correo con todas ellas. |
| Precondición  | El usuario inició sesión con su cuenta y el servicio de correo está configurado.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| Postcondición | El envío queda registrado sin guardar el contenido del correo.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| Restricciones | Dar de baja la suscripción no requiere iniciar sesión: basta el enlace del correo.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |

### 3.2.13 Carga y aprobación de datos

*Tabla 20 FR13. Carga y aprobación de datos*

| Campo         | Carga y aprobación de datos                                                                                                                                                                                                                                                                                                                                |
|---------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR13                                                                                                                                                                                                                                                                                                                                                       |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                       |
| Descripción   | El analista o especialista carga datos nuevos (archivo o captura manual de eventos) y los aprueba antes de que afecten el mapa.                                                                                                                                                                                                                            |
| Dependencia   | FR16                                                                                                                                                                                                                                                                                                                                                       |
| Entrada       | Archivo de datos o eventos capturados manualmente.                                                                                                                                                                                                                                                                                                         |
| Salida        | Datos aprobados listos para el siguiente recálculo, con su historial.                                                                                                                                                                                                                                                                                      |
| Proceso       | • Acepta el conjunto de datos sintéticos que produce el generador (FR16) y los eventos que el analista o especialista captura manualmente.<br>• Los datos aprobados entran en el siguiente recálculo, que es el que dispara FR11 y FR12.<br>• \[Pendiente: definir el formato de archivo de carga (CSV, Excel u otro) y sus columnas para cada fenómeno.\] |
| Precondición  | El usuario tiene rol de analista o especialista.                                                                                                                                                                                                                                                                                                           |
| Postcondición | El historial guarda quién cargó, quién aprobó y cuándo.                                                                                                                                                                                                                                                                                                    |
| Restricciones | El sistema rechaza registros con colonia, fecha o tipo inválidos.                                                                                                                                                                                                                                                                                          |

### 3.2.14 Gestión de cuentas y roles

*Tabla 21 FR14. Gestión de cuentas y roles*

| Campo         | Gestión de cuentas y roles                                                                                                                                                                                                                 |
|---------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR14                                                                                                                                                                                                                                       |
| Prioridad     | Alta                                                                                                                                                                                                                                       |
| Descripción   | Cualquier persona crea su propia cuenta con rol de usuario. El administrador asigna rol a cualquier cuenta (usuario, analista o especialista, o administrador), edita sus datos y desactiva cuentas.                                       |
| Dependencia   | Ninguna                                                                                                                                                                                                                                    |
| Entrada       | Datos de la cuenta y rol asignado.                                                                                                                                                                                                         |
| Salida        | Cuenta con su rol y registro de los cambios de rol.                                                                                                                                                                                        |
| Proceso       | • Al crear su cuenta, la persona confirma su correo.<br>• Cada persona puede editar sus propios datos de cuenta.<br>• El administrador busca cuentas por rol, por texto y por fecha de creación.<br>• Cada cambio de rol queda registrado. |
| Precondición  | Existe al menos un administrador.                                                                                                                                                                                                          |
| Postcondición | Cada cuenta solo ve las acciones de su rol.                                                                                                                                                                                                |
| Restricciones | Cada acción se permite según las funciones de cada rol descritas en la sección 2.3.                                                                                                                                                        |

### 3.2.15 API pública de datos agregados

*Tabla 22 FR15. API pública de datos agregados*

| Campo         | API pública de datos agregados                                                    |
|---------------|-----------------------------------------------------------------------------------|
| ID            | FR15                                                                              |
| Prioridad     | Media                                                                             |
| Descripción   | La API ofrece endpoints públicos con niveles e índices por colonia y día.         |
| Dependencia   | FR2                                                                               |
| Entrada       | Solicitud de un cliente de la API.                                                |
| Salida        | Niveles e índices por colonia y día.                                              |
| Proceso       | • Los mismos datos que alimentan el mapa quedan disponibles para otros programas. |
| Precondición  | La API está en línea y hay niveles e índices calculados.                          |
| Postcondición | —                                                                                 |
| Restricciones | Solo se publican cifras agregadas por colonia.                                    |

### 3.2.16 Generación de datos sintéticos

*Tabla 23 FR16. Generación de datos sintéticos*

| Campo         | Generación de datos sintéticos                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
|---------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR16                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| Descripción   | Un generador produce los datos de prueba de los dos fenómenos, incluidas las dos capas del agua, para la primera entrega.                                                                                                                                                                                                                                                                                                                                                                         |
| Dependencia   | Ninguna                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| Entrada       | Rangos, tendencias y semilla de cada fenómeno.                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| Salida        | Conjunto de datos de prueba marcado como sintético.                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| Proceso       | • Crea registros por colonia y día con un formato fijo para cada fenómeno.<br>• Incluye a propósito días en que las colonias suben, bajan o se mantienen, para poder probar colores, barra temporal y notificaciones.<br>• Los rangos y tendencias se configuran por fenómeno.<br>• Usa una semilla fija, de modo que el mismo conjunto se pueda volver a generar para las pruebas.<br>• \[Pendiente: definir los rangos y tendencias de cada fenómeno, y cuántos días de historial se generan.\] |
| Precondición  | El usuario tiene rol de analista o especialista.                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| Postcondición | El conjunto queda cargado y marcado como sintético en la base de datos.                                                                                                                                                                                                                                                                                                                                                                                                                           |
| Restricciones | No toma como base ningún registro individual real.                                                                                                                                                                                                                                                                                                                                                                                                                                                |

### 3.2.17 Configuración de la ponderación

*Tabla 24 FR17. Configuración de la ponderación*

| Campo         | Configuración de la ponderación                                                                                                                                                                                                                                                                 |
|---------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR17                                                                                                                                                                                                                                                                                            |
| Prioridad     | Media                                                                                                                                                                                                                                                                                           |
| Descripción   | El administrador modifica desde el panel cómo se calcula el riesgo de cada fenómeno.                                                                                                                                                                                                            |
| Dependencia   | FR5                                                                                                                                                                                                                                                                                             |
| Entrada       | Gravedad de cada tipo de evento, pesos por antigüedad, umbrales de color, demás funciones de ponderación e intervalo de recálculo.                                                                                                                                                              |
| Salida        | Nueva versión del método de cálculo.                                                                                                                                                                                                                                                            |
| Proceso       | • Puede cambiar la gravedad de cada tipo de evento, los pesos por antigüedad, los umbrales que separan verde, amarillo y rojo, y las demás funciones de ponderación.<br>• También define cada cuánto se recalcula el índice de cada fenómeno.<br>• Cada cambio registra quién lo hizo y cuándo. |
| Precondición  | El usuario tiene rol de administrador.                                                                                                                                                                                                                                                          |
| Postcondición | Los niveles del mapa reflejan la nueva ponderación.                                                                                                                                                                                                                                             |
| Restricciones | Un cambio guardado se aplica en el siguiente recálculo, y se conserva la versión anterior del método (NFR12).                                                                                                                                                                                   |

### 3.2.18 Buzón de quejas

*Tabla 25 FR18. Buzón de quejas*

| Campo         | Buzón de quejas                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
|---------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR18                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Descripción   | El usuario, con su cuenta, registra una queja sobre un fenómeno en una colonia; por ejemplo, agua sucia en su casa.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| Dependencia   | FR5, FR10, FR14                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| Entrada       | Fenómeno (y capa, si aplica), colonia y descripción del problema.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| Salida        | Queja guardada que cuenta en el siguiente recálculo.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Proceso       | • El usuario elige el fenómeno (y la capa, si aplica), la colonia y describe el problema. Solo se ofrecen los fenómenos en los que el administrador habilitó las quejas.<br>• La queja es anónima para quien la consulta: el sistema guarda qué cuenta la envió, pero solo la muestra a su autor; los analistas y administradores la leen sin autor. No se piden teléfono ni dirección. Antes de enviarla se muestra el aviso de privacidad.<br>• El usuario puede consultar las quejas que envió, y el administrador puede retirar una queja abusiva.<br>• La queja se registra de inmediato, sin pasar por aprobación, y se suma al índice de ese fenómeno en esa colonia en el siguiente recálculo. Con el tiempo pierde peso.<br>• Al enviar, se muestran los medios de reporte o ayuda del fenómeno (FR10), como SIAPATEL 073 para el agua. |
| Precondición  | El usuario inició sesión con su cuenta y el fenómeno admite quejas.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| Postcondición | La queja queda guardada sin teléfono ni dirección, con su autor visible solo para él, y cuenta en el siguiente recálculo.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Restricciones | El fenómeno Violencia de género no admite quejas.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |

### 3.2.19 Publicación en grupos de Telegram

*Tabla 26 FR19. Publicación en grupos de Telegram*

| Campo       | Publicación en grupos de Telegram                                                                                                                    |
|-------------|------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID          | FR19                                                                                                                                                 |
| Descripción | Eliminado. Los avisos fuera de la página se envían solo por correo electrónico (FR12). Se conserva el número para no renumerar los demás requisitos. |

### 3.2.20 Editar las colonias

*Tabla 27 FR20. Editar las colonias*

| Campo         | Editar las colonias                                                                                                                                                                                                                                                                                                                                                                                    |
|---------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID            | FR20                                                                                                                                                                                                                                                                                                                                                                                                   |
| Prioridad     | Alta                                                                                                                                                                                                                                                                                                                                                                                                   |
| Descripción   | El administrador edita los límites y la población de las colonias de los cuatro municipios.                                                                                                                                                                                                                                                                                                            |
| Dependencia   | Ninguna                                                                                                                                                                                                                                                                                                                                                                                                |
| Entrada       | Límites y población de las colonias.                                                                                                                                                                                                                                                                                                                                                                   |
| Salida        | Versión nueva de las colonias.                                                                                                                                                                                                                                                                                                                                                                         |
| Proceso       | • La primera versión de las colonias se construye con los límites municipales del INEGI (Marco Geoestadístico 2020), los polígonos de colonias del IMEPLAN y la población del censo 2020.<br>• Cada cambio guardado crea una versión nueva de las colonias; las versiones anteriores se conservan y se pueden consultar.<br>• Cada índice calculado indica con qué versión de las colonias se calculó. |
| Precondición  | El usuario tiene rol de administrador.                                                                                                                                                                                                                                                                                                                                                                 |
| Postcondición | El mapa y el siguiente recálculo usan la versión más reciente de las colonias.                                                                                                                                                                                                                                                                                                                         |
| Restricciones | —                                                                                                                                                                                                                                                                                                                                                                                                      |

## 3.3 Requerimientos no funcionales

### 3.3.1 Usabilidad

*Tabla 28 NFR1. Usabilidad*

| Campo       | Usabilidad                                                                                                                                                                                                                     |
|-------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID          | NFR1                                                                                                                                                                                                                           |
| Prioridad   | Alta                                                                                                                                                                                                                           |
| Descripción | Cualquier persona debe entender el mapa sin leer un manual. La leyenda y la fecha del último cálculo estarán siempre visibles; 4 de 5 usuarios de prueba deben identificar la colonia de mayor riesgo en menos de 30 segundos. |

*Tabla 29 NFR2. Usabilidad*

| Campo       | Usabilidad                                                                     |
|-------------|--------------------------------------------------------------------------------|
| ID          | NFR2                                                                           |
| Prioridad   | Alta                                                                           |
| Descripción | Pasar de un fenómeno, capa o día a otro no debe tomar más de 2 clics o toques. |

*Tabla 30 NFR3. Usabilidad*

| Campo       | Usabilidad                                                                                                                                                                                   |
|-------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID          | NFR3                                                                                                                                                                                         |
| Prioridad   | Alta                                                                                                                                                                                         |
| Descripción | El color no debe ser la única señal: cada nivel llevará texto o patrón, con contraste conforme a WCAG 2.1 AA. Las colonias sin dato se distinguen además por su rayado, no solo por el gris. |

### 3.3.2 Adaptabilidad

*Tabla 31 NFR4. Adaptabilidad*

| Campo       | Adaptabilidad                                                                                            |
|-------------|----------------------------------------------------------------------------------------------------------|
| ID          | NFR4                                                                                                     |
| Prioridad   | Alta                                                                                                     |
| Descripción | La web debe funcionar en celular, tableta y computadora, desde 360 px de ancho, en navegadores actuales. |

### 3.3.3 Desempeño

*Tabla 32 NFR5. Desempeño*

| Campo       | Desempeño                                                                                                                               |
|-------------|-----------------------------------------------------------------------------------------------------------------------------------------|
| ID          | NFR5                                                                                                                                    |
| Prioridad   | Alta                                                                                                                                    |
| Descripción | El mapa debe mostrarse en menos de 3 segundos con conexión 4G, y la barra temporal debe recolorear el mapa en menos de 500 ms por paso. |

*Tabla 33 NFR6. Desempeño*

| Campo       | Desempeño                                                                                                        |
|-------------|------------------------------------------------------------------------------------------------------------------|
| ID          | NFR6                                                                                                             |
| Prioridad   | Alta                                                                                                             |
| Descripción | Los avisos deben llegar en 5 minutos o menos en la página y en 15 minutos o menos por correo, tras el recálculo. |

### 3.3.4 Extensibilidad

*Tabla 34 NFR7. Extensibilidad*

| Campo       | Extensibilidad                                                                       |
|-------------|--------------------------------------------------------------------------------------|
| ID          | NFR7                                                                                 |
| Prioridad   | Alta                                                                                 |
| Descripción | Un fenómeno nuevo debe poder darse de alta sin cambios en el código del cliente web. |

### 3.3.5 Privacidad, seguridad y acceso

*Tabla 35 NFR8. Privacidad, seguridad y acceso*

| Campo       | Privacidad, seguridad y acceso                                                                                                                                                                                                                                         |
|-------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID          | NFR8                                                                                                                                                                                                                                                                   |
| Prioridad   | Alta                                                                                                                                                                                                                                                                   |
| Descripción | Ningún registro de la base de datos debe permitir identificar a una víctima o persona afectada: los eventos y las quejas se guardan sin teléfonos ni direcciones, y el mapa solo muestra cifras por colonia. La cuenta que envió una queja solo se muestra a su autor. |

*Tabla 36 NFR9. Privacidad, seguridad y acceso*

| Campo       | Privacidad, seguridad y acceso                                                                             |
|-------------|------------------------------------------------------------------------------------------------------------|
| ID          | NFR9                                                                                                       |
| Prioridad   | Alta                                                                                                       |
| Descripción | De quien se suscribe solo se guardan su correo y sus preferencias, cifrados, y se borran al darse de baja. |

*Tabla 37 NFR10. Privacidad, seguridad y acceso*

| Campo       | Privacidad, seguridad y acceso                                                                                                                                                                      |
|-------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID          | NFR10                                                                                                                                                                                               |
| Prioridad   | Alta                                                                                                                                                                                                |
| Descripción | Solo el analista o especialista y el administrador pueden modificar datos y fenómenos, cada uno según su rol, mediante un panel con inicio de sesión y permisos por rol; todo el tráfico usa HTTPS. |

### 3.3.6 Trazabilidad de los datos

*Tabla 38 NFR11. Trazabilidad de los datos*

| Campo       | Trazabilidad de los datos                                                                                                                              |
|-------------|--------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID          | NFR11                                                                                                                                                  |
| Prioridad   | Media                                                                                                                                                  |
| Descripción | Toda cifra mostrada debe indicar de qué tipo de datos proviene (datos sintéticos, eventos capturados o quejas de los usuarios) y la fecha del cálculo. |

*Tabla 39 NFR12. Trazabilidad de los datos*

| Campo       | Trazabilidad de los datos                                                                                         |
|-------------|-------------------------------------------------------------------------------------------------------------------|
| ID          | NFR12                                                                                                             |
| Prioridad   | Media                                                                                                             |
| Descripción | Los cálculos deben poder reproducirse: cada nivel guarda la versión del método y de los pesos con que se calculó. |

*Tabla 40 NFR15. Trazabilidad de los datos*

| Campo       | Trazabilidad de los datos                                                                                                                                                                    |
|-------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID          | NFR15                                                                                                                                                                                        |
| Prioridad   | Media                                                                                                                                                                                        |
| Descripción | Cada registro guarda su origen (generador de datos sintéticos, captura del analista o especialista, o queja de usuario), y los datos sintéticos siempre se identifican como datos de prueba. |

### 3.3.7 Disponibilidad y confiabilidad

*Tabla 41 NFR13. Disponibilidad y confiabilidad*

| Campo       | Disponibilidad y confiabilidad                                                                             |
|-------------|------------------------------------------------------------------------------------------------------------|
| ID          | NFR13                                                                                                      |
| Prioridad   | Media                                                                                                      |
| Descripción | Disponibilidad del 99 % mensual; si falla un recálculo, se muestra el último nivel calculado con su fecha. |

### 3.3.8 Mantenimiento y documentación

*Tabla 42 NFR14. Mantenimiento y documentación*

| Campo       | Mantenimiento y documentación                                                                                                                                                                                                      |
|-------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ID          | NFR14                                                                                                                                                                                                                              |
| Prioridad   | Media                                                                                                                                                                                                                              |
| Descripción | Otra persona del equipo debe poder instalar y modificar el sistema siguiendo la documentación: contrato de la API escrito en TypeSpec, con su definición OpenAPI generada automáticamente, y repositorios con guía de instalación. |

## 3.4 Requerimientos de base de datos lógica

La base de datos se desarrollará con PostgreSQL y la extensión PostGIS, que permite guardar y consultar los polígonos de cada colonia. Debe contener los eventos, las quejas, los niveles calculados por colonia y día, el catálogo de fenómenos, los correos suscritos, las cuentas y las versiones de las colonias.

Solo la API tiene acceso directo a la base de datos; el analista o especialista y el administrador modifican los datos mediante el panel, según su rol (NFR10). Ningún registro debe permitir identificar a una víctima o persona afectada: los eventos y las quejas se guardan sin teléfonos ni direcciones (NFR8). De quien se suscribe solo se guardan su correo y sus preferencias, cifrados, y se borran al darse de baja (NFR9). Cada nivel guarda la versión del método y de los pesos con que se calculó (NFR12), y cada registro guarda su origen (NFR15).

## 3.5 Casos de uso y comportamiento del sistema

*Tabla 43 Casos de uso*

| Código | Caso de uso                | Actor principal         | Descripción breve                                                                                                       |
|--------|----------------------------|-------------------------|-------------------------------------------------------------------------------------------------------------------------|
| C1     | Consultar mapa de calor    | Usuario                 | Ve el nivel de cada colonia en el fenómeno activo.                                                                      |
| C2     | Cambiar de fenómeno        | Usuario                 | Elige un fenómeno en el índice.                                                                                         |
| C3     | Cambiar de capa            | Usuario                 | Usa las hojas apiladas para pasar de la capa Calidad del agua a Disponibilidad de agua.                                 |
| C4     | Recorrer el historial      | Usuario                 | Desliza la barra temporal y ve cómo cambian los colores.                                                                |
| C5     | Ver detalle de colonia     | Usuario                 | Consulta nivel, índice, cambio, fecha y recomendación.                                                                  |
| C6     | Recibir aviso en la página | Usuario                 | Ve que una colonia subió de nivel.                                                                                      |
| C7     | Suscribirse por correo     | Usuario                 | Con su cuenta, elige colonias y fenómenos y confirma su correo.                                                         |
| C8     | Darse de baja              | Usuario                 | Cancela la suscripción desde el enlace del correo.                                                                      |
| C9     | Cargar datos               | Analista o especialista | Sube un archivo de datos o captura eventos para su aprobación.                                                          |
| C10    | Aprobar carga              | Analista o especialista | Aprueba una carga para que entre en el siguiente recálculo.                                                             |
| C11    | Agregar fenómeno o capa    | Administrador           | Registra un fenómeno o capa nuevos.                                                                                     |
| C12    | Gestionar cuentas          | Administrador           | Asigna rol a las cuentas, edita sus datos y las desactiva.                                                              |
| C13    | Recalcular niveles         | Sistema                 | Con el intervalo que define el administrador para cada fenómeno, calcula los índices, detecta cambios y dispara avisos. |
| C14    | Generar los datos          | Analista o especialista | Produce el conjunto de prueba de los dos fenómenos, incluidas las dos capas del agua, y lo envía a carga.               |
| C15    | Configurar la ponderación  | Administrador           | Cambia la gravedad, los pesos y los umbrales del cálculo.                                                               |
| C16    | Enviar queja               | Usuario                 | Con su cuenta, registra de forma anónima un problema sobre un fenómeno que admite quejas, en una colonia.               |
| C17    | Crear cuenta               | Usuario                 | Crea su cuenta con rol de usuario y confirma su correo.                                                                 |
| C18    | Editar colonias            | Administrador           | Edita los límites y la población de las colonias; cada cambio crea una versión nueva.                                   |

El flujo principal del sistema, desde la carga de datos hasta el aviso a los usuarios, se muestra en la Figura 4.

![Figura 4 Diagrama de actividades: de la carga de datos al aviso](figuras/figura-4.png)

*Figura 4 Diagrama de actividades: de la carga de datos al aviso*

Las Figuras 5, 6 y 7 muestran la secuencia de los tres escenarios principales.

![Figura 5 Diagrama de secuencia «Suscribirse por correo»](figuras/figura-5.png)

*Figura 5 Diagrama de secuencia «Suscribirse por correo»*

![Figura 6 Diagrama de secuencia «Recorrer el historial»](figuras/figura-6.png)

*Figura 6 Diagrama de secuencia «Recorrer el historial»*

![Figura 7 Diagrama de secuencia «Cargar datos y notificar»](figuras/figura-7.png)

*Figura 7 Diagrama de secuencia «Cargar datos y notificar»*

# Apéndices

## Historias de Usuario

Dado el objetivo general del proyecto, que la población del Área Metropolitana de Guadalajara acceda a información sobre fenómenos que la afectan y reciba avisos cuando cambian, se pueden construir las siguientes historias de usuario:

1.  Como usuario, deseo ver en un mapa el nivel de riesgo de mi colonia en cada fenómeno, para saber cómo está sin tener que buscar en tablas o reportes.
2.  Como usuario, deseo recorrer el historial de mi colonia con una barra temporal, para saber si la situación mejora o empeora.
3.  Como usuario, deseo recibir un aviso en la página y por correo cuando el nivel de mi colonia suba, para enterarme aunque no tenga la página abierta.
4.  Como usuario, deseo saber qué hacer y a dónde reportar según el nivel de mi colonia, para actuar o pedir ayuda.
5.  Como usuario con cuenta, deseo enviar una queja anónima sobre un problema en mi colonia, para que se tome en cuenta en el índice sin exponer mis datos.

Con la información recolectada del cliente se pueden construir las siguientes historias de usuario para el panel:

1.  Como analista o especialista, deseo generar, cargar y aprobar los datos de cada fenómeno, para que el mapa refleje información revisada.
2.  Como administrador, deseo dar de alta fenómenos y capas nuevos sin cambiar el código, para ampliar el sistema a otros riesgos, como inundaciones.
3.  Como administrador, deseo definir la gravedad, los pesos y los umbrales del cálculo, y qué fenómenos admiten quejas, para que el índice responda a cada fenómeno.
4.  Como administrador, deseo editar las colonias y conservar sus versiones anteriores, para que cada índice indique con qué límites se calculó.
5.  Como cliente (CINVESTAV Unidad Guadalajara), deseo que la primera entrega use datos sintéticos, para probar todo el flujo sin exponer a ninguna víctima.
