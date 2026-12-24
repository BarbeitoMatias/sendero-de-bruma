# Radio, pinchadura y detención en la banquina — 02/11/2026

Se modificó el comienzo de Historia en el proyecto existente Sendero de Bruma. El cruce del ciervo aceptado y el camino de tierra conservan su funcionamiento. La radio termina antes de la pinchadura; el conductor reacciona al incidente, conserva inicialmente el control y debe apartarse a la derecha. Si no lo hace, la asistencia maniobra y se detiene en una zona segura antes del desvío. La revisión de la rueda y los diálogos originales continúan después de estacionar.

## Orden y ubicación

- Se extendió la aproximación de asfalto hacia atrás reutilizando la malla y materiales existentes. Inicio del auto z−880, radio z−875, pinchadura z−60; el desvío sigue en z145. Se añadieron dos colocaciones de la malla original, sin alterar el asfalto anterior. El suelo lateral es un TerrainData independiente con capas y prototipos originales y810instancias de árboles; el terreno anterior conserva exactamente su hash.
- La radio y sus respuestas deben terminar y dejar2segundos de separación antes de permitir la pinchadura. La distancia añadida permite leer la radio a la velocidad máxima actual de60km/h. Un resguardo para lectura manual excepcionalmente prolongada reduce la marcha al acercarse al punto: no consume la pinchadura mientras la radio siga activa.
- La pinchadura usa VehicleBlowoutSequence y Peugeot504FlatTire existentes: sonido, rueda dañada, tirón y reducción gradual al límite pinchado27,5km/h. Se retiró el freno total que imponía el director al ocurrir el incidente.
- Se añadió una intervención editable en Story Director, `Puncture Reaction`: «¡Uh! ¿Qué fue eso? Algo le pasó al auto. Voy a parar en la banquina derecha para revisar.». Reutiliza el mismo presentador, división por frases, pausas y autoridad de los demás diálogos. Es texto nuevo pedido para esta transición; no sustituye ni modifica las139intervenciones originales del catálogo JSON.
- El objetivo cambia a reducir velocidad y frenar en la banquina derecha. No se pausa el movimiento ni los mandos durante esta primera reacción. Bajar e inspeccionar se habilitan al estacionar con seguridad, no en medio del carril.

## Detención voluntaria y asistencia

La zona aceptada está a la derecha, x125,8–128,2, desde20m antes de la pinchadura hasta z120; requiere orientación hacia adelante y velocidad planar menor a0,65km/h durante0,4s. Si el conductor frena allí, se acepta su posición sin llevarlo a un punto fijo ni activar la asistencia.

Si transcurren13s, se llega a z45 sin detenerse o se abandona el corredor lateral, entra la asistencia. Usa una referencia en x127/z90, dirección calculada hacia delante, acelerador reducido y freno gradual. Puede aceptar la parada segura antes de esa referencia; no obliga a alcanzar un pixel exacto. El objetivo informa cuándo está apartándose automáticamente. La maniobra utiliza el controlador y WheelColliders existentes, sin teletransportar el vehículo ni cambiar su Rigidbody a cinemático.

Se añadió una entrada de conducción de historia al controlador, con prioridad sólo durante esta maniobra. Conserva la titularidad del asiento y devuelve los controles al terminar; no reemplaza los sistemas de teclado, conducción remota, reparación ni del ciervo. Al estacionar se apaga el motor, se aplica el freno de mano y se habilitan salida/revisión. Reiniciar la historia o destruir el director libera la asistencia.

El anfitrión decide la progresión y la asistencia. Estado y diálogos llegan a los demás mediante el transporte narrativo existente. Se actualizó la versión de compatibilidad para evitar clientes anteriores. La lógica es común al modo individual y cooperativo.

## Pruebas

- Detención voluntaria controlada en Play: aprobada, sin asistencia; parada en x126.31/z-14.03, revisión disponible. Radio acelerada sólo para cubrir esta rama; aproximación y maniobra físicas con entradas controladas.
- Frenar en medio del carril: aprobado. Se esperó el margen de 12.99s y la asistencia lo apartó a x127.02/z17.38. Salida e inspección se habilitaron después. La sonda prepara el acercamiento; no es una partida humana completa.
- Dos procesos reales locales por Mirror/Telepathy, conductor y acompañante: ambos aprobados. Aproximación continua controlada a60km/h, radio y reacción con tiempos normales, sin radio activa al pinchar. El anfitrión registró radio terminada a39.67s y pinchadura a53.31s; son relojes relativos de la prueba. Margen de conducción observado de aproximadamente9s y asistencia a la derecha. El conductor de prueba sigue avanzando intencionadamente hasta la asistencia; desde allí la maniobra depende de los mandos físicos de la asistencia. La salida se comprobó como permitida; la inspección se valida autoritativamente en el anfitrión.
- Regresión individual controlada hasta el final de los PDF: 10 grupos aprobados, incluyendo salida del auto, inspección, tranquera, puerta, sustos, habitaciones, tareas y retirada. En esa prueba sólo los subtítulos se aceleran y se prepara la posición del mundo. La prueba de red de esta revisión cubre esta llegada, no repite toda la campaña cooperativa.
- Escena guardada/reabierta,8/8comprobaciones de historia y auditoría sin scripts, referencias o materiales incompatibles. Comprobación añadida de88 puntos del asfalto nuevo, sin huecos; árboles originales con prefabs presentes y marcadores persistidos.
- Compilación QA Succeeded, 0errores y 415advertencias. El ejecutable QA tiene variantes reducidas para las pruebas de red, no es una versión visual para distribuir. Se inspeccionaron las capturas de detención desde el asiento.

No se probaron3/4procesos ni una sesión humana por Internet en esta revisión. No se certifican todas las maniobras fuera del corredor delimitado ni configuraciones físicas modificadas por el usuario.

## Incidencias de verificación y alcance

La primera sonda que pretendía seguir de largo acabó deteniéndose sola en una posición lateral válida y no llegó a activar asistencia; se ajustó la sonda para representar expresamente un conductor que mantiene el avance. Ese resultado se conserva como roadside-first-assist.json y no se cuenta como éxito de la rama asistida. El primer comprobador del suelo buscaba el nombre temporal de TerrainData; se sustituyó por su ruta persistida de AssetDatabase, conservando las88comprobaciones físicas del asfalto.

Las extensiones de carretera, suelo lateral y límites son nuevas colocaciones y configuración del prototipo. Los modelos, materiales, capas y árboles reutilizados son recuperados. Los recursos y el catálogo anteriores no se borraron. No se modificó el juego fuente.

## Restauración

Copia previa en `Evidence/roadside-before.txt`. Respaldo incremental verificado en `Evidence/roadside-backup.json`; requiere el respaldo del ciervo junto al capó y su cadena anterior. Detalles de preservación en roadside-preservation.json. El proyecto queda guardado y abierto fuera de Play.
