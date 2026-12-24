# Sendero de Bruma

Proyecto editable de Unity con el escenario del bosque, ruta, camino de tierra, casa, historia individual/cooperativa y el Peugeot 504 con sus sistemas de conducción y mantenimiento.

## Abrir el proyecto

1. Instalar **Unity 2021.3.22f1** desde Unity Hub y **Git LFS**.
2. Clonar este repositorio con Git; ejecutar `git lfs install` y `git lfs pull` dentro de la carpeta clonada. Descargar solamente el ZIP de GitHub puede dejar punteros en lugar de los archivos grandes.
3. En Unity Hub, elegir **Add / Agregar proyecto desde disco** y seleccionar la carpeta que contiene `Assets`, `Packages` y `ProjectSettings`.
4. Abrir `Assets/Sendero/Scenes/Sendero de Bruma.unity`. También se puede usar **Sendero > Abrir escenario**.
5. Esperar la primera importación y entrar en Play. Elegir **Empezar historia individual**, la opción cooperativa o **Exploración libre (sin historia)**.

Se conservan el renderizado Built-in, los shaders recuperados y la configuración del proyecto. No convertir automáticamente a URP/HDRP. El primer arranque necesita descargar las dependencias de Unity; el paquete Input System también está incluido localmente en `Packages`.

## El auto completo incluido en este proyecto

- Conducción, dirección, transmisión, freno de mano, tablero, pedales, posición del conductor y acompañantes.
- Puertas, capó, baúl, ventanas, parasoles, luces, bocina, radio y audio de motor.
- Pinchadura, rueda dañada, repuesto, tornillos, herramientas, gato y procedimiento de cambio de rueda.
- Batería desmontable, bornes, cargadores, cables y pinzas, carga/descarga y arranque.
- Integraciones con interacción, manos/objetos, personaje, efectos y conducción multijugador existentes.

Los scripts y recursos del auto están en `Assets/B1Vehicle/Original` y sus ajustes para este escenario en `Assets/B1Vehicle/Integration`. Las conexiones concretas están guardadas en la escena principal: copiar solamente la carpeta de scripts no transfiere el auto completo. Consultar [la guía del auto](Documentacion/Auto-completo.md). Además, `ArchivoB1/Peugeot504` conserva la carpeta original completa del vehículo B1 con sus 51 scripts, modelos y variantes históricas, separada de las adaptaciones jugables.

**La historia deshabilita temporalmente ciertas herramientas e interacciones para respetar su progresión.** Para explorar el sistema de mantenimiento, elegir exploración libre antes de empezar la historia. Que una herramienta no se pueda usar durante una misión no significa que falte su implementación.

Controles básicos del vehículo: **W/S** acelerar/retroceder, **A/D** dirección, **E** interacción, **I** motor, **L** luces y **Espacio** freno de mano. Algunas acciones se realizan apuntando al componente del auto; consultar las indicaciones en pantalla.

## Cooperativo e historia

**F9** abre el sistema existente de crear/unirse por IP. La historia cooperativa admite 2–4 jugadores y el anfitrión inicia la progresión. Para una sesión por Internet hace falta que el transporte pueda alcanzar al anfitrión; este repositorio no instala un servidor externo ni incluye credenciales.

La documentación de la historia y sus revisiones está en `Documentacion/Historia`. `LEEME.md` conserva las notas de desarrollo anteriores. Los informes históricos describen pruebas realizadas en sus respectivas versiones; preparar este repositorio no equivale a repetir esas partidas en otra computadora.

## Contenido y verificación de la copia

Se incluyen **todos** los archivos de `Assets`, `Packages`, `ProjectSettings` y `Documentacion`, junto con sus `.meta`, además del archivo original del auto en `ArchivoB1`. `Library`, `Temp`, registros, configuraciones personales y copias históricas de `Evidence` no son necesarios para reconstruir el proyecto y no se publican. Los archivos originales de esas carpetas se conservan localmente.

`Transferencia/manifest.json` registra rutas, tamaños y SHA-256 del contenido transferido. Para comparar una copia descargada se incluye `Tools/verify-transfer.ps1`. Es una comprobación de integridad de archivos, no una prueba de jugabilidad.

## Procedencia y permisos

Este proyecto integra recursos recuperados localmente de juegos y otros paquetes, además de código e integraciones del prototipo. Publicar el repositorio **no concede una licencia general sobre los recursos de terceros**. Ver [procedencia y licencias](PROCEDENCIA.md) antes de redistribuir recursos o publicar un producto derivado.
