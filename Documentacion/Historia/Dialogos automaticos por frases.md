# Diálogos automáticos por frases — 01/11/2026

El modo Historia de Sendero de Bruma muestra ahora una frase o pensamiento por vez. Se aplica a radio, anciana, amigos y protagonista, tanto en individual como en cooperativo. Se mantienen las 139 intervenciones y todos los acontecimientos del catálogo: el JSON del guion es idéntico en bytes a la copia previa. El terreno conserva su hash y la escena sólo incorpora los ajustes de diálogo y su estado serializado.

## Presentación y ritmo

- Las frases siguen la puntuación del texto: finales, preguntas y pensamientos separados por puntos suspensivos. En frases muy largas sólo se divide una cláusula en una coma escrita, con un mínimo de palabras a ambos lados. No hay cortes duros por cantidad de caracteres ni palabras inventadas.
- Ejemplo del guion individual: «No, la puta madre...» → «se pinchó.» → «La de auxilio está, pero no tengo cómo cambiarla.». Todas pertenecen al mismo turno; recién después continúa el siguiente personaje o la misión.
- El protagonista habla automáticamente, como subtítulo blanco. No aparece una opción ni «Siguiente [E]» en el modo automático. Las interacciones del mundo conservan E.
- Se conservan fuente, ubicación, fondos y escritura del presentador existente: 30 caracteres/s y pausas por puntuación. Cada frase termina de escribirse y queda al menos 1,25 s adicionales; las largas pueden quedar más, hasta 2,8 s. Al cambiar hacia una respuesta de jugador se añade una pausa de 0,4 s.
- En red se añaden 0,25 s al plazo del anfitrión para compensar transporte y presentación en clientes. No se rebajó el mínimo de comprobación de lectura remota.
- Radio: la emisora queda pausada durante todas las frases del locutor y luego continúa. No se reanuda en cada corte de frase.
- Las conversaciones en cola no consumen tiempo ocultas. Una interrupción personal reinicia el tiempo de la compartida antes de volver a escribirla. Los mensajes de avance manual atrasados se ignoran en automático.

## Ajustes conservados para editar

En el objeto **Historia · La casa del desvío**, componente **Story Director**, quedó desmarcado **Esperar E para avanzar (modo manual)**. Se puede volver a marcar para probar respuestas manuales. `Automatic Read Hold` controla la espera mínima tras terminar la escritura y `Automatic Reply Delay` la pausa antes de responder. Cambiar el modo reinicia el tiempo de lectura; no salta una frase ya envejecida.

La división la realiza `DialoguePhraseSequence.cs`; el director existente conserva el turno, la autoridad y los eventos. Se añadió un índice de frase al estado compartido y se amplió la identificación de versión de red para rechazar clientes de una revisión de diálogo anterior. El presentador existente se reutiliza sin crear un segundo sistema de diálogo. Las sondas nuevas sólo se ejecutan mediante sus acciones de QA.

## Verificación de esta revisión

- 153/153 comprobaciones de segmentación: casos de puntuación, decimales, abreviaturas y reconstrucción sin pérdidas de las 139 intervenciones reales.
- Unity Play/DirectX11, cadencia normal: 6 grupos aprobados. Intervención NPC de varias frases, respuesta propia automática, otro NPC, reacción de pinchadura y callback final, radio completa, cola compartida, interrupción personal y vuelta manual→automática. Menor tiempo registrado después del revelado: 1.240 s. Se inspeccionaron las capturas del NPC y del protagonista.
- Recorrido individual controlado hasta el final escrito: aprobado (10 grupos). Sólo se acelera la duración de subtítulos para cubrir estados; conserva interacciones, esperas de misión, movimiento físico hacia la puerta y E de InputSystem.
- Dos procesos reales locales conectados por Mirror/Telepathy: aprobado en ambos. Cada uno observó las cinco frases de radio y las dos de la primera respuesta automática, sin opción/Confirm/RevealAll, completas y con tiempo de lectura. Mínimos por proceso: 1.600 s, 1.517 s. El resto del recorrido se acelera y controla desde la sonda del anfitrión; ambos alcanzan el final de los PDF y sus tareas completadas.
- Compilación QA: Succeeded, 0 errores y 134 advertencias. El ejecutable QA usa variantes reducidas para verificación de red; no certifica una versión visual para distribuir.
- Escena guardada/reabierta y comprobación de referencias en `dialogue-auto-saved-check.json`. El proyecto queda fuera de Play, listo para probar desde el inicio.

No se declara una partida humana completa ni una prueba por Internet. Esta revisión no repitió los casos de tres y cuatro procesos: habían pasado en la integración anterior; el cambio compartido de presentación se verificó ahora en dos.

## Intentos y límites registrados

La primera sonda específica encontró un problema al pasar manual→automático: conservaba una edad anterior. Se corrigió el reinicio y se repitió hasta aprobar. Una carga de scripts durante una ejecución anterior la interrumpió; no cuenta como prueba terminada. El primer recorrido individual no recibió la E sintética con la ventana sin foco; se enfocó Game View, se verificó E de Windows en la puerta (pasó al paso 2) y se repitió el recorrido. No se alteró la mecánica de la puerta.

La primera prueba de dos procesos terminó completa en el anfitrión pero rechazó el cliente: una respuesta quedó 1,083 s tras revelarse, menos que el margen mínimo esperado. Ese fallo se conserva. La revisión final añade la gracia de transporte y la repetición aprueba sin relajar la comprobación.

Copia previa: `Evidence/dialogue-auto-before.txt`. Respaldo incremental verificado: `Evidence/dialogue-auto-backup.json`, aplicado después del respaldo de respuestas y pausas (`dialogue-turns-backup.json`) y su cadena anterior. Los informes anteriores describen el modo manual de esa revisión y se conservan como historial.
