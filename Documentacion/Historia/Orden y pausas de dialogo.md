# Corrección del orden y las pausas de diálogo — 01/11/2026

Esta revisión se limita a la presentación y progresión de los diálogos de Sendero de Bruma. Se conservan las 139 intervenciones del catálogo, sin cambiar el guion, el mapa ni el auto. La escena guardada es idéntica en bytes a la copia anterior: **True**.

## Orden corregido

1. El NPC muestra su intervención completa. Ya no hay un corte automático a los 118 caracteres ni páginas que se intercalen con la respuesta.
2. Cuando corresponde al protagonista, aparece la opción de respuesta. E la selecciona.
3. Esa selección abre un turno propio del protagonista: su frase se escribe como subtítulo blanco, con las pausas correspondientes. No salta al próximo NPC al elegirla.
4. La respuesta permanece en pantalla. E puede completar la escritura; una nueva confirmación continúa al siguiente turno. El evento de fin de conversación espera también a esta confirmación.

Se conserva el estilo visual anterior aceptado. Se añadió una etapa explícita de respuesta hablada en el estado compartido. El comando incorpora tanto la intervención como esa etapa, de modo que una pulsación duplicada de la opción no pueda saltarse la frase recién seleccionada. Los permisos de responder se actualizan aunque el texto no cambie, para que un relevo de participante no herede una interfaz deshabilitada.

## Ritmo de escritura

La escritura sigue a 30 caracteres por segundo, con pausas internas que dependen de la puntuación: aproximadamente 0,25 s en comas/punto y coma, 0,35 s en dos puntos, 0,5 s al cerrar una frase, 0,55 s en preguntas/exclamaciones y 0,8 s en puntos suspensivos. Una elipsis se trata como una sola pausa. Los separadores decimales no provocan una pausa de frase. Las esperas usan tiempo independiente de la pausa del movimiento.

No se agregaron frases ni cortes narrativos inventados. La puntuación del guion determina dónde respira cada intervención. E permite completar la escritura si el jugador quiere leerla más rápido. No hay vencimiento automático en el modo normal.

## Verificación

- Play real en Unity/DirectX11, usando E de InputSystem: una intervención NPC de 137 caracteres permanece entera y termina en «colchón.». Se elige la respuesta, aparece como frase propia, se mantiene en pantalla y sólo otra confirmación pasa al siguiente NPC.
- En la reacción original de la pinchadura se comprobó una pausa visible tras«No,» y una pausa más larga en los puntos suspensivos. Intervalos registrados entre caracteres: 0.265 s y 0.815 s. La transición de misión no se ejecuta al seleccionar la opción; espera a que finalice el turno hablado.
- Se rechazó la repetición de un comando de selección viejo sin saltarse la respuesta.
- La regresión controlada del individual volvió a llegar al final del tramo escrito. Esa sonda acelera los tiempos de lectura para cubrir estados; la prueba específica anterior usa la cadencia normal.
- Dos procesos conectados por Mirror/Telepathy en esta computadora: el cliente eligió su respuesta mediante el presentador y el envío real de red; ambos participantes vieron el turno hablado y el siguiente interlocutor esperó su confirmación posterior. Después completaron el tramo escrito. No se afirma una sesión humana por Internet.
- Escena guardada y reabierta: 8/8 referencias/comprobaciones aprobadas. Se inspeccionaron las capturas del NPC completo y de la frase del protagonista escribiéndose.

El primer intento de la prueba específica detectó que una selección muy rápida se rechazaba por la espera mínima del servidor; se ajustó a 80 ms, manteniendo la protección por turno/etapa y por cuadro. Ese intento no cuenta como éxito. La repetición aprobó ambos grupos de comprobaciones.

La compilación QA finalizó como Succeeded. Continúan los 2 mensajes de datos recuperados del locale portugués que ya estaban documentados; no son errores C# de esta corrección. El ejecutable QA usa variantes reducidas y no certifica una versión visual para distribuir.

## Archivos y restauración

La cadencia se encuentra en `Assets/Story/Runtime/DialogueSpeechTiming.cs`; el presentador mantiene la interfaz existente y el director conserva la autoridad y los callbacks. Las sondas están identificadas como verificación y no se ejecutan en una partida normal.

Copia previa: `Evidence/dialogue-turns-before.txt`. Respaldo incremental verificado: `Evidence/dialogue-turns-backup.json`; se aplica después del respaldo de llegada y diálogos, conservando su cadena anterior. El proyecto queda guardado, abierto y fuera de Play para probar desde el inicio.
