# Historia integrada en Sendero de Bruma — 01/11/2026

Se implementó la progresión de ambos guiones en el proyecto existente **C:\Users\Barbeitoo\Sendero de Bruma**, Unity 2021.3.22f1. La escena sigue siendo `Assets/Sendero/Scenes/Sendero de Bruma.unity`. La integración funcional alcanzó el final escrito en pruebas controladas de 1, 2, 3 y 4 jugadores; todavía requiere los recursos de presentación indicados abajo y una revisión humana completa de ritmo/cinemática. No se declara una reconstrucción perfecta ni una prueba en Internet entre computadoras distintas.

## Qué historia quedó conectada

Se preservaron las 16 escenas cooperativas, 11 individuales y 139 intervenciones de los PDF completos de 19 y 12 páginas. El texto está en `Assets/Story/Resources/Story/story-data.json`; la matriz adjunta relaciona las escenas y sus condiciones. El final es la retirada de la señora a descansar tras ofrecer asado y ensalada. No se inventaron cocina posterior, llegada del hijo ni capítulos siguientes. Mirta y Bariloche son parámetros editables provisionales.

| Tramo | Implementación y condición de avance |
|---|---|
| Ruta y aviso | Grupo sentado en el auto, radio interrumpida por el anuncio escrito de las chicas, continuidad de la misma estación, pinchadura del neumático original. El cruce rápido de un marcador no pierde el evento. |
| Rueda y desvío | Inspección del neumático y explicación del auxilio sin herramientas; cartel y trayecto existente hacia la casa. La reparación completa sigue disponible en exploración libre. |
| Tranquera | Responsable distinto del conductor en cooperativo; sólo él puede bajar en esa fase. Dos interacciones de aplauso con esperas y permiso antes de abrir. Los demás permanecen en el auto. |
| Estacionamiento | Posición indicada y vehículo detenido estable; un estacionamiento fuera del área no completa la misión. Luego pueden bajar y reunirse todos frente a la puerta. |
| Puerta y susto | Dos llamadas con esperas, prueba de apertura y pregunta. La señora aparece detrás del grupo al tiempo programado, aproximadamente 1 s; cámara y diálogo compartidos, devolución del control al terminar. Se exige que todos estén delante del punto de aparición. |
| Habitaciones | Disculpas e invitación completas, caminata física por la escalera y reunión del grupo. Elección al entrar, capacidad 1+1/2+1/2+2, cama individual y sábanas al mantener E 3 s; salida al pasillo de todos antes del reparto. |
| Tareas | Dos jugadores: valija+bebida. Tres: dos valijas+bebida. Cuatro: dos valijas+bebida+baño. Conversaciones privadas no bloquean a los demás. Cada tarea requiere regresar al living. |
| Valijas | Objetos originales agarrables, baúl real, traslado y entrega en el dormitorio elegido. Son dos objetos distintos; una valija entregada no se reutiliza para completar la de otro participante. La entrega muestra E al acercarse al lugar. |
| Cocina | Conversación de mate e invitación; puerta de heladera realmente articulada, cinco bebidas originales, elección, consumo y cierre. El susto y la conversación posteriores sólo ocurren tras consumir y cerrar. |
| Baño | Uso temporizado, golpe en ventana sin enemigo adicional, reacción, higiene, lavado de manos y regreso al living. En cooperativo se asigna inicialmente con 4 jugadores. |
| Living y cierre | Barrera de tareas y reunión, teléfono sin señal, diálogo sobre grúa, ofrecimiento completo del asado y retirada física de la señora. Se detiene ahí la historia. |

El modo individual reutiliza el mismo director, escenario e interacciones. Hace equipaje, bebida y baño consecutivamente, pasando por el living. No depende de jugadores ausentes.

## Sistemas conservados y trabajo nuevo

Se reutilizaron el auto B1 completo, cuatro asientos, conducción, pinchadura, servicio de ruedas, radio, baúl, agarre de objetos, puertas, linterna, filtros, modelo/animaciones disponibles de la señora, sonidos recuperados y estilo de diálogo ya instalado. El terreno conserva exactamente su hash previo; no se rehízo el bosque ni se cambió el escenario de ruta/casa.

Se comprobó que la copia en Sendero tenía contratos vacíos de red. La implementación real de Mirror/Telepathy, autoridad, avatares y estados del auto/servicio se recuperó del proyecto local `juego-de-terror-v1`. Se agregó la réplica de estado narrativo y comandos validados por el anfitrión. **Crear/unirse por IP funciona en las pruebas locales; invitaciones de Steam no están integradas.** No se cambiaron opciones de seguridad.

El código nuevo está en `Assets/Story/Runtime`: un director compartido, núcleo de progresión, datos del guion, referencias del mundo y navegación de la casa. El objeto `Historia · La casa del desvío` permite editar referencias y parámetros. No se reconstruye el escenario en cada ejecución. Se añadieron referencias/marcadores y se duplicaron dos camas recuperadas para completar las cuatro; se reutilizaron valijas y cinco botellas. La casa se desempaquetó mediante Unity para editar la heladera; su prefab fuente permanece.

Las funciones anteriores se conservan en exploración libre. Durante Historia se desactivan temporalmente los dos encuentros autónomos anteriores y las herramientas de reparación, porque contrariarían el orden y la falta de herramientas del PDF. El director utiliza los recursos de esos encuentros para los nuevos eventos, sin borrar sus componentes de la escena.

## Errores corregidos durante las pruebas

Se ajustaron pisos de marcadores y rutas físicas de la señora, el interior y giro de heladera, selección de camas/botellas, traslado de equipaje y exclusión de objetos transportables del agrupamiento estático. Se hicieron idempotentes las aperturas/cierres narrativos. Reiniciar restaura puertas, equipaje y bebidas, además de los marcadores del viaje.

Al desconectarse alguien se eliminan sus barreras y se reasignan las tareas pendientes, conservando hitos. Cambiar entre tareas cancela conversaciones/esperas incompatibles y reanuda el paso correcto; se comprobó el caso de baño interrumpido por bebida y el de heladera abierta interrumpida por equipaje. Los golpes de puerta y contadores de aplausos se replican como eventos del anfitrión.

Una prueba real detectó que el cliente no sostenía su bebida: la orden de salida se daba por terminada al iniciar la animación y la rama cliente no procesaba la salida pendiente. Se corrigió el ciclo original y ahora se confirma el asiento real antes de descartar la orden. También se corrigieron identidad local y réplica de objetos en mano. Las pruebas finales exigen que cada cliente haya bajado y visto los objetos de su tarea.

Se mantuvo el cursor libre en el selector de historia y se libera el movimiento al elegir modo. Se habilita la fuente de sonido asignada cuando se usa una puerta activa. El shader TMP recuperado de Unity 6 se adaptó al helper de color que faltaba en Unity 2021, conservando materiales. Un metadato de editor VLB vacío sin script se trasladó deResources aEditor/Recovered mediante Unity; se conserva, no se empaqueta como recurso de juego.

## Pruebas y resultados

| Prueba | Resultado y alcance |
|---|---|
| Núcleo C# actual | **37/37**, compilados desde los archivos actuales: reparto 1–4, capacidad/unicidad de camas, tiempos mínimos y transferencia de tareas/hitos tras salidas sucesivas. |
| Play individual DX 11 | **Aprobado hasta Complete**, incluyendo consumo, baño y retirada. La entrega de valija se verificó medianteE real de InputSystem, sin llamar directamente al comando de entrega. |
| Cooperativo 2 | **Anfitrión+1 cliente aprobados**, procesos distintos de Mirror/Telepathy en estaPC; objetos locales en mano, salida del auto, tareas y estado final. |
| Cooperativo 3 | **Anfitrión+2 clientes aprobados**, dos valijas físicas distintas y bebida, camas y barreras. |
| Cooperativo 4 | **Anfitrión+3 clientes aprobados**, además de la rama del baño y lavado de manos. |
| Conexión/desconexión 4 | **Aprobada** la réplica inicial, rechazo de abrir tranquera fuera de orden y actualización real de participantes al salir un cliente. |
| Regresiones en Unity | **3 grupos aprobados**: reinicio físico, reasignación entre tareas e idempotencia de heladera/susto. Preparación de estado controlada; no se presenta como caída real de red durante cada tarea. |
| Escena guardada | **8/8 comprobaciones**, camas/bebidas/referencias/identidades y modo anterior conservado. Auditoría sin scripts, referencias, materiales incompatibles ni prefabs de árbol faltantes. |
| Selección geométrica | **9/9 rayos** contra camas y botellas originales seleccionan el objeto correcto. |
| CompilaciónPlayer QA | **Succeeded, 0 errores, 133 avisos**. Este ejecutable usa variantes de shader reducidas para red sin gráficos; no es un build visual de distribución. |
| Interfaz en Unity | Selector observado y botón de Historia individual clickeado; inicióTravel con el protagonista en asiento 0, radio y objetivos. Inspección puntual del interior sin magenta visible; no certifica todas las tomas cinematográficas. |

Las pruebas completas utilizan posiciones controladas del auto/personajes y subtítulos acelerados. La velocidad de caminata de la señora se aumenta sólo en las sondas para recorrer las rutas; en juego su navegación usa la velocidad configurada normal. Se conservan los temporizadores de interacción, sábanas y consumo. **No equivalen a una partida manual completa desde el inicio ni a una prueba por Internet entre PCs.** La sincronía de audio percibida y el ritmo final requieren esa revisión. En los reportes de red,phase es el último muestreo periódico; el resultadofinished se escribe al detectarComplete y comprobar todas las tareas.

Los intentos anteriores fallidos están conservados y no cuentan como éxitos: full 2 inicial se detuvo por el momento del ensayo de cama; full 2 b/2 c detectaron el objeto en mano bloqueado. El ensayo de salida 4 e detectó una referencia nula al cerrar el cliente; se agregó el control de estado local y se aceptó la repetición 4 f tras revisar sus registros. Se aceptan `network-full-2d/3d/4d.json` y sus `full-host-flow.json`, no esas iteraciones anteriores. Las pruebas iniciales de red 3/4 anteriores sólo demostraban conexión, no toda la historia.

## Presentación y funciones pendientes

Los 139 textos están como subtítulos. No se encontró una grabación que diga el anuncio nuevo de radio, un aplauso específico ni animaciones exactas de señora sentada tomando mate, bebida, teléfono, baño y preparación de sábanas. Las tareas funcionan con los recursos existentes, esperas, postura/objetos y cambios visuales disponibles. El golpe de ventana usa un sonido recuperado equivalente. Hace falta producir o aportar esos recursos para terminar la puesta en escena; no se afirma que esas animaciones o locuciones hayan sido recuperadas.

No se validó una sesión humana completa, una segunda PC, latencia deInternet ni un ejecutable visual para distribuir. La sala es por IP; no hay invitaciónSteam. No hay migración de anfitrión: si abandona, la sesión termina con regreso al selector. No se permite entrar tarde con una historia ya iniciada. Los objetivos de una sesión se mantienen en memoria; guardar el proyecto no crea un sistema nuevo de guardado de partida.

## Cómo abrir y jugar

1. Usar **Sendero de Bruma - Editar** del escritorio. Se verificó que abre este proyecto y esta escena; no un proyecto nuevo.
2. Entrar enPlay y elegir Historia individual. Para cooperativo, F9 permite crear/unirse por IP; deben estar conectados 2–4 y el anfitrión elige Historia cooperativa. Todos necesitan la misma versión. El Player QA de 5 GB es una herramienta de verificación, no el ejecutable visual final para amigos.
3. El auto comienza con el jugador sentado. Sus controles existentes sonI motor, Espacio freno de mano, W/S acelerar/reversa, A/D giro yL faros. E realiza la acción indicada; mantener E 3 s prepara las sábanas. V/N/B y la linterna se conservan.
4. Al finalizar aparece el aviso de fin del tramo escrito. Para probar de nuevo en Editor, detenerPlay y volver a iniciarlo. Exploración libre conserva la reparación y encuentros anteriores.

## Respaldo y ampliación

Se conserva la escena anterior dentro de `Assets/Sendero/Backups`, y código/configuración anteriores en `Evidence/Before-Story-20261101-042321`. El respaldo final incremental y su hash figuran en `respaldo-historia.json`/`Evidence/story-backup.json`; requiere la cadena de respaldos anterior hasta Susto-Cerca-del-Marco. Incluye instrucciones para el único traslado del metadato de editor, sin duplicar suGUID.

Para ampliar, añadir datos/estados a la arquitectura actual después de recibir un guion nuevo. El estadoComplete queda como límite explícito. No se añadieron capítulos fuera de los PDF.
