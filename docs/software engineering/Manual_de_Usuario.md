<p align="center"><img src="img/logo.png" alt="QuetzalSoft" width="100"></p>

<h1 align="center">Manual de Usuario<br>Phenomena Atlas</h1>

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
   - 1.1 ¿Qué es Phenomena Atlas?
   - 1.2 Objetivo de este manual
   - 1.3 Antes de empezar
2. Requisitos y acceso
   - 2.1 Requisitos
   - 2.2 Acceder al sistema
3. Tipos de usuario
4. Elementos comunes de la pantalla
   - 4.1 Encabezado
   - 4.2 En el celular
   - 4.3 Cambiar el idioma
   - 4.4 Términos básicos

**Parte I. Usuario**

5. Usuario sin registro
   - 5.1 Consultar el mapa
   - 5.2 Recorrer el historial
   - 5.3 Estado del sistema
   - 5.4 Crear una cuenta
6. Usuario con registro
   - 6.1 Iniciar y cerrar sesión
   - 6.2 Sus datos
   - 6.3 Presentar un reporte
   - 6.4 Mis reportes
   - 6.5 Recibir alertas por correo
   - 6.6 Notificaciones
   - 6.7 Correo de alerta y cómo detenerlo

**Parte II. Analista**

7. Cargar reportes desde archivos
   - 7.1 Preparar el archivo
   - 7.2 Cargar los archivos
   - 7.3 Revisar el resultado

**Parte III. Administrador**

8. Cuentas y roles
9. Regiones
   - 9.1 Consultar una región
   - 9.2 Dividir una región
   - 9.3 Fusionar dos regiones
   - 9.4 Reasignar un área
   - 9.5 Guardar los cambios
   - 9.6 Historial de versiones
10. Categorías
11. Fenómenos
    - 11.1 Lista y estados
    - 11.2 El editor de fenómenos
    - 11.3 Ejemplo guiado: Calidad del agua
12. Mensajes comunes
13. Preguntas frecuentes

---

## 1. Introducción

### 1.1 ¿Qué es Phenomena Atlas?

Phenomena Atlas es un sitio web con un mapa del área metropolitana de Guadalajara: Guadalajara, Zapopan, San Pedro Tlaquepaque y Tonalá. El mapa está dividido en regiones, que corresponden a colonias y zonas, y colorea cada una según un fenómeno, como la calidad del agua o la violencia de género.

El color de cada región sale de los reportes que presentan las personas. Va del verde al rojo: cuanto más roja está una región, más preocupante es lo que se ha reportado en ella. Quien lo desee puede recibir un correo cuando una región que le interesa empeora.

### 1.2 Objetivo de este manual

Este manual explica cómo usar cada pantalla del sistema. Está organizado según el tipo de usuario, de modo que cada persona puede ir directamente a la parte que le corresponde:

- **Parte I. Usuario:** para cualquier persona, con o sin cuenta.
- **Parte II. Analista:** para quien carga reportes en bloque desde archivos.
- **Parte III. Administrador:** para quien gestiona cuentas, regiones, categorías y fenómenos.

Cada tipo de usuario puede hacer todo lo del anterior. Por ejemplo, un analista también puede hacer todo lo que se explica en la Parte I.

Las figuras llevan recuadros rojos numerados. Cuando el texto dice «recuadro 2», se refiere al número de la figura que lo acompaña, salvo que indique otra.

### 1.3 Antes de empezar

> **El color refleja los reportes recibidos, no necesariamente la situación real.** Una región en verde puede tener problemas que nadie ha reportado. Una región en gris con rayas no tiene índice: eso no significa que no haya problemas.

> **Un reporte no es una denuncia formal.** Los reportes solo alimentan el mapa. Para presentar una denuncia o pedir ayuda hay que acudir a la autoridad que corresponda. El sistema muestra a quién contactar antes de presentar cada reporte.

## 2. Requisitos y acceso

### 2.1 Requisitos

- Un navegador web actualizado: Google Chrome, Microsoft Edge, Mozilla Firefox o Safari.
- Conexión a internet.
- Un dispositivo: computadora, tableta o celular.
- Un correo electrónico, solo si desea crear una cuenta para presentar reportes o recibir alertas.

No hace falta instalar nada: el sistema se usa desde el navegador.

### 2.2 Acceder al sistema

1. Abra su navegador.
2. Escriba en la barra de direcciones <https://phenomena-atlas.duckdns.org/> y presione **Enter**.
3. Se abre la página principal con el mapa. Puede consultarlo de inmediato, sin crear una cuenta.

![Figura 1. Página principal sin sesión.](img/figura-01.jpg)

*Figura 1. Página principal sin sesión.*

## 3. Tipos de usuario

Hay cuatro formas de usar el sistema. Cada una incluye todo lo que puede hacer la anterior.

| Tipo de usuario | Qué puede hacer |
|---|---|
| Usuario sin registro | Consultar el mapa de cada fenómeno, recorrer su historial, ver el estado del sistema y cambiar el idioma |
| Usuario con registro | Lo anterior, y además presentar reportes, consultar sus reportes, recibir alertas por correo y editar los datos de su cuenta |
| Analista | Lo anterior, y además cargar muchos reportes a la vez desde archivos CSV |
| Administrador | Lo anterior, y además gestionar las cuentas y sus roles, las regiones del mapa, las categorías y los fenómenos |

Toda persona que crea una cuenta empieza como usuario. Los roles de analista y administrador los asigna un administrador (sección 8).

## 4. Elementos comunes de la pantalla

### 4.1 Encabezado

El encabezado está arriba en todas las pantallas. Algunos elementos los ve todo el mundo y otros aparecen al iniciar sesión o según el rol:

| Elemento | Quién lo ve |
|---|---|
| **Phenomena Atlas**, que regresa al mapa (figura 1, recuadro 1); **Estado del sistema** (recuadro 2); selector de **Idioma** (recuadro 3) | Todos |
| Botones **Iniciar sesión** y **Registrarse** (figura 1, recuadro 4) | Sin sesión |
| Menú **Reportes**, con **Presentar un reporte** y **Mis reportes** (figura 2, recuadro 1); campana de notificaciones (recuadro 3); su nombre, con su cuenta y **Cerrar sesión** (recuadro 4) | Con sesión |
| **Cargar reportes**, dentro del menú Reportes (figura 2, recuadro 2) | Analista y administrador |
| Menú **Administración**, con **Cuentas**, **Regiones**, **Fenómenos** y **Categorías** (figura 3, recuadro 1) | Administrador |

La figura 1 muestra el encabezado sin sesión. Las figuras 2 y 3 muestran lo que se agrega con sesión, como analista y como administrador.

![Figura 2. Encabezado con el menú Reportes abierto.](img/figura-02.jpg)

*Figura 2. Encabezado con el menú Reportes abierto.*

![Figura 3. Encabezado con el menú Administración abierto.](img/figura-03.jpg)

*Figura 3. Encabezado con el menú Administración abierto.*

### 4.2 En el celular

En pantallas pequeñas, los enlaces y menús del encabezado se agrupan en el botón **Menú** (recuadro 1). Toque el botón para abrir la lista y elija la opción (recuadro 2). Esto funciona igual para todos los tipos de usuario.

<img src="img/figura-04.jpg" alt="Figura 4. Menú en el celular." width="320">

*Figura 4. Menú en el celular.*

### 4.3 Cambiar el idioma

El sistema está en español y en inglés. Elija el idioma en el selector del encabezado (recuadro 3 de la figura 1). Si tiene una sesión iniciada, el idioma se guarda en su cuenta.

### 4.4 Términos básicos

| Término | Significado |
|---|---|
| Fenómeno | Lo que muestra un mapa, como la calidad del agua o la violencia de género |
| Categoría | Grupo de fenómenos relacionados, como «Agua». Se elige en el mapa antes que el fenómeno |
| Región | Cada área en que se divide el mapa: una colonia, una zona o un área fuera de colonias |
| Índice | El valor que el sistema calcula para cada región a partir de sus reportes, y que decide su color |
| Reporte | Aviso que presenta una persona sobre algo que ocurrió en una región, en un día |
| Sin índice | Región sin valor calculado. Se muestra en gris con rayas |

---

# Parte I. Usuario

Esta parte es para cualquier persona. La sección 5 explica lo que se puede hacer sin cuenta. La sección 6 explica lo que se agrega al crear una cuenta e iniciar sesión.

## 5. Usuario sin registro

### 5.1 Consultar el mapa

La página principal muestra el mapa del área metropolitana.

1. Elija la **Categoría** y el **Fenómeno** en los selectores (recuadro 1). El mapa se colorea con ese fenómeno.
2. Lea la leyenda (recuadro 2). Muestra los puntos de color del índice, del más verde al más rojo, y la fecha del último cálculo.
3. Pase el cursor sobre una región, o tóquela en el celular. Aparece una tarjeta con su nombre, su municipio y el valor de su índice (recuadro 3).
4. Use los botones de zoom (recuadro 6), la rueda del ratón o los dedos para acercar, alejar y mover el mapa.

Las regiones en gris con rayas (recuadro 4) no tienen índice calculado. No significa que estén bien ni mal: el sistema todavía no tiene un valor para ellas.

![Figura 5. Mapa con un fenómeno elegido.](img/figura-05.jpg)

*Figura 5. Mapa con un fenómeno elegido.*

Mensajes que pueden aparecer en lugar del mapa coloreado:

| Mensaje | Qué significa |
|---|---|
| Aún no hay ningún fenómeno publicado | Un administrador todavía no publica ningún fenómeno |
| El índice aún no se ha calculado | El fenómeno se publicó hace poco; el mapa se colorea tras el primer cálculo |
| Este mapa aún no tiene escala de color | El fenómeno no tiene colores configurados |
| No se pudo cargar el índice. Se volverá a intentar en breve. | Falló la conexión; el sistema reintenta solo |

### 5.2 Recorrer el historial

Bajo el mapa está la barra **Historial del índice**, que permite ver cómo estaba el mapa en días anteriores.

1. Mueva la barra deslizante (recuadro 1) hacia la izquierda para ir al pasado. El mapa se vuelve a colorear con los valores de ese momento.
2. Pulse **Reproducir el historial** (recuadro 2) para ver cómo cambió el mapa a lo largo del tiempo. Pulse **Pausar** para detenerlo.
3. La fecha del momento mostrado aparece junto a la barra (recuadro 3).
4. Pulse **Volver a ahora** (recuadro 4) para regresar a los valores más recientes.

![Figura 6. Barra de historial en un momento pasado.](img/figura-06.jpg)

*Figura 6. Barra de historial en un momento pasado.*

### 5.3 Estado del sistema

La página **Estado del sistema**, en el encabezado, indica si el sitio puede comunicarse con el servidor. Sirve para saber si una falla es del sistema o de su conexión.

- **Desde tu navegador** (recuadro 1) y **Desde el servidor web** (recuadro 2) muestran **Operativo** cuando todo funciona, o **Error** cuando hay un problema, con el tiempo de respuesta.
- **Comprobar de nuevo** (recuadro 3) repite la revisión.

![Figura 7. Estado del sistema.](img/figura-07.png)

*Figura 7. Estado del sistema.*

### 5.4 Crear una cuenta

Con una cuenta puede presentar reportes y recibir alertas por correo.

1. Pulse **Registrarse** en el encabezado.
2. Llene el formulario con sus datos y una contraseña (recuadro 1), y pulse el botón para registrarse (recuadro 2).
3. Revise su correo. Llega un mensaje con un enlace para verificar su dirección.
4. Abra el enlace (recuadro 1 de la figura 9). Su cuenta queda lista y con el rol de usuario.

![Figura 8. Formulario de registro.](img/figura-08.jpg)

*Figura 8. Formulario de registro.*

![Figura 9. Correo de verificación de la cuenta.](img/figura-09.jpg)

*Figura 9. Correo de verificación de la cuenta.*

## 6. Usuario con registro

### 6.1 Iniciar y cerrar sesión

1. Pulse **Iniciar sesión** en el encabezado.
2. Escriba su usuario o correo y su contraseña (recuadro 1), y pulse **Iniciar sesión** (recuadro 3).
3. Regresa al sistema con su nombre en el encabezado.

Si olvidó su contraseña, pulse **¿Olvidaste tu contraseña?** (recuadro 2) y siga el enlace que llega a su correo para crear una nueva.

Para salir, abra el menú con su nombre y pulse **Cerrar sesión**. Si aparece el aviso «Tu sesión ha expirado», pulse **Inicia sesión de nuevo**.

![Figura 10. Inicio de sesión.](img/figura-10.jpg)

*Figura 10. Inicio de sesión.*

### 6.2 Sus datos

Pulse su nombre en el encabezado para abrir **Tus datos**.

- Cambie su **Nombre** o **Apellido** (recuadro 1) y pulse **Guardar** (recuadro 3).
- Para cambiar su correo, pulse **Cambiar correo** (recuadro 2). Se envía un enlace a la nueva dirección; el correo cambia cuando lo sigue, y aparece aquí en unos minutos.

![Figura 11. Tus datos.](img/figura-11.png)

*Figura 11. Tus datos.*

### 6.3 Presentar un reporte

Un reporte avisa que algo ocurrió en una región, en un día. Abra **Reportes → Presentar un reporte**.

1. Lea el aviso **Por favor, usa los reportes con responsabilidad** (recuadro 1). Presente solo incidentes que realmente ocurrieron, con la mayor exactitud posible y una sola vez.
2. En **¿Qué quieres reportar?** (recuadro 2), elija el fenómeno.
3. En **Región** (recuadro 3), escriba el nombre de la colonia o zona y elíjala de la lista.
4. En **Día en que ocurrió** (recuadro 4), elija la fecha. No puede ser posterior a hoy.

El recuadro 5 explica el anonimato: un reporte registra la región donde ocurrió, nunca un lugar exacto, y no muestra quién lo presentó a otras personas.

![Figura 12. Presentar un reporte: parte superior.](img/figura-12.jpg)

*Figura 12. Presentar un reporte: parte superior.*

En la sección **Qué ocurrió** aparecen las preguntas propias del fenómeno elegido. Para **Calidad del agua** son:

1. **Color** (recuadro 1): elija cómo se ve el agua. Es obligatoria.
2. **Olor** (recuadro 2): elija a qué huele el agua. Es obligatoria.
3. **Afectados en casa** (recuadro 3): cuántas personas de la casa usan esta agua, de 1 a 50. Es obligatoria.
4. **Descripción** (recuadro 4): opcional. Escriba con sus propias palabras, sin nombres ni nada que identifique a una persona.
5. Pulse **Presentar reporte** (recuadro 5).

Si falta algo, el formulario lo marca e indica cuántas cosas hay que corregir antes de presentar.

![Figura 13. Presentar un reporte: sección Qué ocurrió.](img/figura-13.png)

*Figura 13. Presentar un reporte: sección Qué ocurrió.*

Se abre la ventana **Confirma tu reporte** con el resumen de lo que va a presentar (recuadro 1). Revíselo: una vez presentado, un reporte no se puede editar ni retirar.

- **Volver y editar** (recuadro 2) regresa al formulario.
- **Confirmar y presentar** (recuadro 3) presenta el reporte.

![Figura 14. Ventana Confirma tu reporte.](img/figura-14.jpg)

*Figura 14. Ventana Confirma tu reporte.*

En la misma ventana aparece el aviso **Este reporte no es una denuncia formal**, con el mensaje y los contactos que configuró el administrador para ese fenómeno (recuadro 1). Toque el teléfono o el correo de un contacto para llamarle o escribirle directamente (recuadro 2).

![Figura 15. Aviso de denuncia formal.](img/figura-15.png)

*Figura 15. Aviso de denuncia formal.*

Al confirmar aparece **Reporte presentado** (recuadro 1). El reporte cuenta para el mapa desde ese momento. Puede **Presentar otro reporte** o **Ver mis reportes** (recuadro 2).

![Figura 16. Reporte presentado.](img/figura-16.png)

*Figura 16. Reporte presentado.*

### 6.4 Mis reportes

**Reportes → Mis reportes** muestra los reportes que usted presentó, del más reciente al más antiguo. Solo usted puede ver esta lista.

- Filtre por fenómeno en **Fenómeno** (recuadro 1).
- Cada reporte muestra la fecha en que se presentó y sus respuestas (recuadro 2).
- Pulse **Mostrar más** para ver reportes anteriores.

![Figura 17. Mis reportes.](img/figura-17.png)

*Figura 17. Mis reportes.*

### 6.5 Recibir alertas por correo

Puede recibir un correo cuando una región que le interesa empeora. Nunca se avisa cuando una región mejora. Su correo debe estar verificado.

1. En el mapa, elija el fenómeno y pulse **Recibir alertas** (recuadro 5 de la figura 5). Sin sesión, el botón le invita a iniciar sesión.
2. Elija **Todas las regiones** o **Elegir regiones** (recuadro 1).
3. Si eligió regiones, búsquelas y agréguelas. Aparecen en la lista de regiones elegidas (recuadro 2).
4. Pulse **Recibir alertas**. Si ya sigue el fenómeno, la ventana se llama **Alertas sobre…**, el botón es **Guardar cambios** (recuadro 3) y aparece también **Dejar de seguir**.

![Figura 18. Ventana de alertas.](img/figura-18.jpg)

*Figura 18. Ventana de alertas.*

Desde ese momento, el mapa del fenómeno indica qué regiones sigue (recuadro 1). Con **Cambiar alertas** (recuadro 2) puede cambiar las regiones o pulsar **Dejar de seguir**.

![Figura 19. Mapa con una alerta activa.](img/figura-19.jpg)

*Figura 19. Mapa con una alerta activa.*

### 6.6 Notificaciones

Pulse la campana del encabezado para abrir **Notificaciones**. La página tiene dos partes.

**Mis suscripciones** muestra cada fenómeno que sigue y en qué regiones. Junto a cada uno hay tres botones:

- **Ver mapa** (recuadro 2): abre el mapa del fenómeno.
- **Cambiar regiones** (recuadro 3): cambia las regiones que sigue.
- **Dejar de seguir** (recuadro 4): deja de recibir alertas de ese fenómeno, después de confirmar.

![Figura 20. Notificaciones: Mis suscripciones.](img/figura-20.png)

*Figura 20. Notificaciones: Mis suscripciones.*

**Historial** muestra las alertas que se le enviaron por correo, la más reciente primero. Cada una indica cuándo se envió (recuadro 1) y una tabla con las regiones que empeoraron: su valor **Antes**, su valor **Después** y el **Cambio** (recuadro 2).

![Figura 21. Notificaciones: Historial.](img/figura-21.png)

*Figura 21. Notificaciones: Historial.*

### 6.7 Correo de alerta y cómo detenerlo

El correo de alerta indica qué regiones empeoraron (recuadro 1) e incluye un enlace al mapa (recuadro 2) y otro para detener las alertas (recuadro 3).

![Figura 22. Correo de alerta.](img/figura-22.png)

*Figura 22. Correo de alerta.*

El enlace para detener las alertas abre la página **Detener estas alertas**. Pulse el botón **Detener estas alertas** (recuadro 1). Ya no recibirá correos de ese fenómeno, y puede volver a seguirlo desde su mapa cuando quiera.

![Figura 23. Página Detener estas alertas.](img/figura-23.png)

*Figura 23. Página Detener estas alertas.*

---

# Parte II. Analista

El analista puede hacer todo lo de la Parte I y, además, cargar muchos reportes a la vez desde archivos.

## 7. Cargar reportes desde archivos

Abra **Reportes → Cargar reportes**. Cada archivo se revisa completo antes de cargarse: si alguna fila está mal, no se carga nada de ese archivo. Los reportes cargados cuentan para el índice desde su siguiente cálculo, y usted aparece como su autor.

### 7.1 Preparar el archivo

1. Elija el fenómeno al que va a cargar los reportes (recuadro 1 de la figura 24).
2. Pulse **Descargar la plantilla** y **Descargar la lista de regiones** (recuadro 2 de la figura 24). La plantilla trae las columnas que pide el fenómeno y la lista trae el número de cada región.
3. Llene la plantilla, un reporte por fila, y guárdela como CSV en UTF-8.

Columnas del archivo:

| Columna | Qué lleva |
|---|---|
| `regionId` | Número de la región, tomado de la lista de regiones |
| `occurredOn` | Día en que ocurrió, escrito como `AAAA-MM-DD`; no puede ser posterior a hoy |
| `description` | Descripción, opcional |
| Una por característica | La respuesta a cada pregunta del fenómeno. Para Calidad del agua: `color`, `olor` y `afectados_en_casa` |

Cada archivo puede pesar hasta 5 MiB y tener hasta 10,000 reportes. Si tiene más, divídalo en varios archivos.

### 7.2 Cargar los archivos

1. Elija uno o varios archivos en **Archivos CSV** (recuadro 3). Se cargan uno tras otro, en el orden de sus nombres.
2. Pulse **Cargar** (recuadro 4).
3. Quédese en la página hasta que se carguen todos los archivos.

![Figura 24. Cargar reportes.](img/figura-24.png)

*Figura 24. Cargar reportes.*

### 7.3 Revisar el resultado

Cada archivo muestra su estado: **En espera**, **Cargando**, **reportes cargados**, **No se cargó** o **No se envió**.

Si un archivo **No se cargó** (recuadro 1), la tabla de problemas indica la **Fila**, la **Columna** y el **Problema** (recuadro 2). Corrija esas filas y cargue el archivo de nuevo.

![Figura 25. Resultado con un archivo rechazado.](img/figura-25.png)

*Figura 25. Resultado con un archivo rechazado.*

Problemas frecuentes:

| Problema | Qué hacer |
|---|---|
| La región no forma parte del mapa actual | Revise el número en la lista de regiones más reciente |
| El día es posterior a hoy | Corrija la fecha |
| El día debe ser una fecha escrita como AAAA-MM-DD | Escriba la fecha en ese formato, por ejemplo `2026-12-01` |
| Falta una respuesta obligatoria | Llene la columna de esa característica |
| El fenómeno no tiene esa opción | Escriba la opción tal como aparece en la plantilla |
| Ya se cargó en este fenómeno un archivo con el mismo contenido | El archivo ya estaba cargado; no hace falta repetirlo |
| El archivo no es una tabla con la forma que pide el fenómeno | Compare sus columnas con las de la plantilla |

Si todo se cargó, aparece cuántos reportes se cargaron (recuadro 1). Si los reportes son de días anteriores al último cálculo, el aviso **Historial del índice** (recuadro 2) indica que el historial se reconstruirá desde esa fecha. Mientras termina, los mapas de días anteriores pueden cambiar.

![Figura 26. Resultado exitoso.](img/figura-26.png)

*Figura 26. Resultado exitoso.*

---

# Parte III. Administrador

El administrador puede hacer todo lo de las Partes I y II y, además, gestionar el sistema desde el menú **Administración**.

## 8. Cuentas y roles

**Administración → Cuentas** muestra todas las cuentas del sistema con su rol y su fecha de creación.

- **Buscar** (recuadro 1): por nombre, usuario o correo.
- **Filtros** (recuadro 2): por rol y por fecha de creación. **Borrar filtros** los quita.
- **Rol** (recuadro 3): elija usuario, analista o administrador. El cambio se aplica al momento. No puede cambiar su propio rol: tiene que hacerlo otro administrador.
- **Editar datos** (recuadro 4): cambia el nombre, el apellido o el correo de otra cuenta.
- **Cargar más**: muestra más cuentas.

![Figura 27. Cuentas.](img/figura-27.jpg)

*Figura 27. Cuentas.*

El ícono **i** junto al título **Cuentas y roles** (recuadro 1) abre la ventana **Roles**, que explica qué puede hacer cada rol y marca con **Tu rol** el de su cuenta (recuadro 2).

![Figura 28. Ventana Roles.](img/figura-28.jpg)

*Figura 28. Ventana Roles.*

## 9. Regiones

**Administración → Regiones** permite cambiar cómo se divide el mapa. Los cambios se acumulan y se guardan juntos como una versión nueva; las versiones anteriores se conservan.

### 9.1 Consultar una región

1. Escriba el nombre o el número de la región en **Buscar una región** (recuadro 1), o haga clic en ella en el mapa.
2. El panel muestra su id, municipio, nombre y población (recuadro 2). El nombre y la población se pueden editar ahí.
3. Los botones **Dividir**, **Fusionar una vecina** y **Reasignar área** (recuadro 3) cambian su forma.
4. Debajo del panel está el enlace **Historial de versiones** (recuadro 4).

![Figura 29. Regiones con una región elegida.](img/figura-29.jpg)

*Figura 29. Regiones con una región elegida.*

### 9.2 Dividir una región

1. Con la región elegida, pulse **Dividir**.
2. Haga clic en los puntos de una línea que cruce la región de un lado al otro (recuadro 1) y pulse **Terminar**.
3. Escriba el nombre de la nueva región y revise las poblaciones (recuadro 2). Empiezan en proporción al área; la nueva región se muestra en verde.
4. Pulse **Aplicar división** (recuadro 3).

![Figura 30. Dividir una región.](img/figura-30.jpg)

*Figura 30. Dividir una región.*

### 9.3 Fusionar dos regiones

Pulse **Fusionar una vecina** y haga clic en una región vecina. Las dos regiones se unen y sus poblaciones se suman. Solo se pueden fusionar regiones vecinas del mismo municipio. **Cancelar fusión** detiene la operación.

### 9.4 Reasignar un área

Pulse **Reasignar área**, haga clic en las esquinas del área que pasará a la región (recuadro 1) y pulse **Terminar** (recuadro 2). La región toma ese terreno de sus vecinas. Revise después las poblaciones.

![Figura 31. Reasignar un área.](img/figura-31.jpg)

*Figura 31. Reasignar un área.*

### 9.5 Guardar los cambios

Cada cambio aparece en **Cambios sin guardar** como región nueva, modificada o retirada (recuadro 1). Los cambios se quedan ahí hasta que los guarde.

- **Guardar versión** (recuadro 2) guarda todos los cambios como una versión nueva. El mapa de cada fenómeno se vuelve a calcular con ella.
- **Descartar** deshace todos los cambios sin guardar.

Si un cambio no es válido, el sistema no guarda nada y marca el problema en rojo en el mapa: un traslape entre regiones, un hueco sin región o una región que sale de su municipio.

![Figura 32. Cambios sin guardar.](img/figura-32.jpg)

*Figura 32. Cambios sin guardar.*

### 9.6 Historial de versiones

**Historial de versiones** muestra cada versión guardada (recuadro 1): quién la guardó, cuándo, y cuántas regiones se agregaron, modificaron o retiraron (recuadro 2). **Volver al editor** regresa a la edición.

![Figura 33. Historial de versiones.](img/figura-33.jpg)

*Figura 33. Historial de versiones.*

## 10. Categorías

**Administración → Categorías** agrupa los fenómenos. En el mapa, la persona elige primero la categoría y después el fenómeno. Todo fenómeno publicado pertenece a una categoría.

- **Nueva categoría** (recuadro 1): escriba el nombre y, si quiere, una descripción, y pulse **Crear categoría**.
- **Editar** y **Eliminar** (recuadro 2), junto a cada categoría. Una categoría que tiene fenómenos no se puede eliminar: primero hay que pasar sus fenómenos a otra categoría.

![Figura 34. Categorías.](img/figura-34.png)

*Figura 34. Categorías.*

## 11. Fenómenos

**Administración → Fenómenos** define lo que muestra cada mapa: qué preguntas lleva cada reporte y cómo los reportes se convierten en colores.

### 11.1 Lista y estados

La lista muestra cada fenómeno con su categoría, su estado, sus características y su fecha de actualización (recuadro 2). Para crear uno, escriba el nombre en **Nuevo fenómeno** y pulse **Crear borrador** (recuadro 1).

| Estado | Qué significa |
|---|---|
| Borrador | Solo los administradores pueden verlo, y todavía no acepta reportes. Es el estado inicial, y el único que se puede eliminar |
| Publicado | Todos pueden verlo en el mapa, y acepta reportes |
| Archivado | Solo los administradores pueden verlo. Se conservan sus reportes, y no acepta nuevos. Se puede publicar de nuevo |

![Figura 35. Lista de fenómenos.](img/figura-35.jpg)

*Figura 35. Lista de fenómenos.*

### 11.2 El editor de fenómenos

Al abrir un fenómeno se muestra el editor, dividido en bloques. Los cambios no se aplican hasta pulsar **Guardar**; **Descartar** los deshace. Si algo falta, el editor indica cuántas cosas hay que corregir antes de guardar.

| Bloque | Para qué sirve |
|---|---|
| Datos | Nombre, descripción pública y categoría del fenómeno |
| Características | Las preguntas que lleva cada reporte. Tipos: Número, Sí/no, Elección (cada opción con un peso), Texto y Fecha. Texto y Fecha no se usan en el cálculo. Una característica guardada conserva su clave y su tipo; se puede retirar, pero no quitar |
| Función de ponderación | Cómo los reportes de cada región se convierten en su índice. Usa números, la población de la región, el número de reportes y la suma, media, mínimo o máximo de una característica, combinados con sumar, restar, multiplicar y dividir |
| Actualización del mapa | Cada cuánto se recalcula el índice, de 5 minutos a 30 días. Opcionalmente, deja que los reportes antiguos se desvanezcan con una vida media y un valor de reposo |
| Colores del mapa | De 2 a 7 puntos de color, del más verde al más rojo, como valores del índice. **Invertir** los da vuelta cuando un índice más alto es mejor |
| Notificaciones | Cuándo se avisa por correo a los suscriptores: cuánto debe empeorar el índice, en qué periodo, y a partir de qué punto de color |
| Denuncia formal | Mensaje y contactos que se muestran antes de confirmar cada reporte |

Para publicar, el fenómeno necesita una categoría, una función de ponderación completa y una escala de color. Los botones de estado son **Publicar**, **Archivar**, **Publicar de nuevo** y **Eliminar borrador**.

### 11.3 Ejemplo guiado: Calidad del agua

> **Ejemplo ilustrativo.** Muestra cómo se usa el editor paso a paso; los valores no son una medición oficial de la calidad del agua.

Antes de empezar, cree la categoría **Agua** (sección 10). Luego cree el borrador **Calidad del agua** y ábralo.

**Paso 1. Datos.** Llene el nombre, la descripción y la categoría (recuadro 3). Arriba se ven el estado del fenómeno con su explicación (recuadro 1) y el botón **Archivar** (recuadro 2).

| Campo | Valor |
|---|---|
| Nombre | Calidad del agua |
| Descripción | Regiones donde se reporta agua con color, con olor o que afecta a quienes viven en la casa |
| Categoría | Agua |

![Figura 36. Editor: Datos.](img/figura-36.png)

*Figura 36. Editor: Datos.*

**Paso 2. Características.** Pulse **Agregar característica** (recuadro 4) tres veces y configure cada una:

| Etiqueta y clave | Tipo | Obligatoria | Configuración |
|---|---|---|---|
| Color · `color` | Elección | Sí | Opciones con su peso: Transparente (0), Turbia (1), Amarilla o café (2), Negra o muy oscura (1) |
| Olor · `olor` | Elección | Sí | Opciones con su peso: Sin olor (0), A cloro fuerte (1), Otro olor (2), A drenaje o podrido (3) |
| Afectados en casa · `afectados_en_casa` | Número | Sí | Mínimo 1, máximo 50 |

El peso de cada opción es lo que cuenta en el cálculo. Transparente y Sin olor pesan 0, así un reporte de agua normal no pinta el mapa. A drenaje o podrido pesa 3 porque es el olor más grave. En la figura 37 se ven **Color** (recuadro 1), **Olor** (recuadro 2) y **Afectados en casa** (recuadro 3).

![Figura 37. Editor: Características (Color).](img/figura-37a.png)

![Figura 37. Editor: Características (Olor y Afectados en casa).](img/figura-37b.png)

*Figura 37. Editor: Características.*

**Paso 3. Función de ponderación.** Arme la función con los bloques del editor:

```
(Suma de Color + Suma de Olor + Suma de Afectados en casa) ÷ Población de la región × 10 000
```

1. En la primera parte vacía, elija **Suma de una característica** y luego **Color** (recuadro 1).
2. Use **Combinar…** (recuadro 4) → **+ Sumarle** y agregue la **Suma de Olor**; repita con **Afectados en casa**.
3. Combine todo con **÷ Dividirlo** y elija **Población de la región** (recuadro 2).
4. Combine con **× Multiplicarlo** y escriba el número **10 000** (recuadro 3).

Así, regiones grandes y pequeñas se comparan como «puntos por cada 10 000 habitantes». Una región con población 0 queda **Sin índice**, en gris con rayas.

![Figura 38. Editor: Función de ponderación.](img/figura-38.png)

*Figura 38. Editor: Función de ponderación.*

**Paso 4. Actualización y colores.** La frecuencia de actualización va en el recuadro 1, la vida media y el valor de reposo en el recuadro 2 y los puntos de color en el recuadro 3.

| Campo | Valor |
|---|---|
| Actualizar cada | 1 hora |
| Dejar que los reportes antiguos se desvanezcan | Activado, con vida media de 13 días y valor de reposo 0. Un reporte de hace 13 días pesa la mitad que uno de hoy, así un problema resuelto deja de verse en unas semanas |
| Colores del mapa | Tres puntos: 0 (más verde), 10 y 30 (más rojo) |

![Figura 39. Editor: Actualización del mapa.](img/figura-39a.png)

![Figura 39. Editor: Colores del mapa.](img/figura-39b.png)

*Figura 39. Editor: Actualización y colores.*

**Paso 5. Notificaciones y denuncia formal.** Las condiciones de aviso van en el recuadro 1; el mensaje y el contacto de denuncia formal, en el recuadro 2.

| Campo | Valor |
|---|---|
| Enviar notificaciones | Activado |
| Empeora al menos | 5 |
| Dentro de | 1 día |
| Avisar solo a partir de | El punto 10 |
| Mensaje de denuncia formal | Este reporte solo alimenta el mapa. Para presentar una queja formal sobre la calidad del agua, comunícate con: |
| Contacto | SIAPA, teléfono +52 33 3668 2482 |

Pulse **Guardar** y después **Publicar**. Desde ese momento el fenómeno aparece en el mapa y acepta reportes.

![Figura 40. Editor: Notificaciones.](img/figura-40a.png)

![Figura 40. Editor: Denuncia formal.](img/figura-40b.png)

*Figura 40. Editor: Notificaciones y denuncia formal.*

**Cómo se calcula un caso.** En una región de 5 000 habitantes, alguien reporta agua Amarilla o café (2), con olor A drenaje o podrido (3) y 4 afectados en casa. El índice es (2 + 3 + 4) ÷ 5 000 × 10 000 = 18. La región queda entre los puntos 10 y 30, en camino al rojo. Como subió más de 5 en un día y pasó del punto 10, los suscriptores de esa región reciben una alerta. Este cálculo no considera el suavizado, que hace que el valor cambie poco a poco.

## 12. Mensajes comunes

| Mensaje | Qué hacer |
|---|---|
| Tu sesión ha expirado | Pulse **Inicia sesión de nuevo** |
| La API no respondió | Revise su conexión e inténtelo de nuevo. La página **Estado del sistema** indica si el problema es del sistema |
| Esta página requiere el rol de administrador (o de analista) | Su cuenta no tiene ese rol. Pida ayuda a un administrador si lo necesita |
| Otro administrador cambió este fenómeno después de que lo abriste | Pulse **Cargar su versión**; sus cambios sin guardar se pierden |
| Alguien guardó una versión más reciente mientras editabas | Pulse **Cargar la última versión** y vuelva a hacer sus cambios |
| Hay N cosas que corregir antes de guardar (o de presentar) | Revise los campos marcados en el formulario |

## 13. Preguntas frecuentes

**¿Por qué mi colonia está en verde si hay problemas?**
El color refleja los reportes recibidos. Si nadie ha reportado un problema, la región puede aparecer en verde. Presentar un reporte ayuda a que el mapa refleje lo que ocurre.

**¿Puedo editar o borrar un reporte?**
No. Por eso el sistema pide confirmar cada reporte antes de presentarlo.

**¿Quién ve mi nombre en un reporte?**
Solo usted, en **Mis reportes**. Las demás personas no ven quién presentó un reporte.

**¿Por qué no me llegó una alerta?**
Solo se avisa cuando una región que sigue empeora, nunca cuando mejora. Además, su correo debe estar verificado. Revise también la carpeta de correo no deseado.

**¿Por qué una región está en gris con rayas?**
No tiene índice calculado. Puede ocurrir en una región sin población registrada o en una región creada hace poco.

**¿Cómo obtengo el rol de analista o administrador?**
Lo asigna un administrador desde **Administración → Cuentas**.
