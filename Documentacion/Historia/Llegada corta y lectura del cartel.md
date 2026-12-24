# Llegada corta, estacionamiento y lectura del cartel — 02/11/2026

Revisión del proyecto existente Sendero de Bruma. Se acortó la aproximación por asfalto, se acercaron las paradas a sus destinos y se ordenó la búsqueda de ayuda. El camino de tierra, la casa y el cruce del ciervo aceptado mantienen su recorrido y funcionamiento.

## Recorrido y maniobras

- Inicio del auto z−380 en vez de z−880. Pinchadura z10 en vez de z−60: distancia inicial hasta el incidente de390 m en vez de820 m, aproximadamente52% menos. Se recortaron las colocaciones de asfalto recuperado y sus límites; no se cambió la malla fuente. El suelo lateral independiente ahora abarca z−450..0, con378árboles, sin superponerse con el terreno principal.
- Mientras habla la radio se limita suavemente la marcha a32km/h para que el aviso y las respuestas terminen antes de pinchar en el trayecto corto. Después se libera ese límite: se conservan60km/h normales y27,5km/h pinchado. Continúa la separación mínima de2s tras el diálogo. La reacción al pinchazo y el margen de control del conductor siguen disponibles.
- Referencia de banquina derecha x126,2/z126. La asistencia debe acercarse hasta z121 como mínimo y detenerse alineada dentro del corredor, evitando aceptar una parada automática muy anticipada. La parada voluntaria segura sigue admitida. La prueba física continua terminó en x126.25/z124.67, a aproximadamente20 m del desvío, sin contactos laterales registrados.
- Se desplazaron hacia fuera10representaciones de árboles que invadían el corredor de banquina y se alejó6m el poste de señal que interfería. Los árboles se reubicaron; no se eliminaron recursos originales. El terreno principal cambia por esas posiciones de árboles; no se afirma que conserve su hash anterior.
- Referencia frente a la casa x381,5/z316 en lugar de z314. Radio de captura reducido de7m a2,5m para no frenar demasiado lejos. Se detiene mediante el controlador y frenos existentes. En la prueba final quedó en z313.89, a2.11m de la referencia, sin contactos registrados. No se usó un teletransporte para completar la maniobra.

## Búsqueda de ayuda y cartel

Tras revisar la rueda, el protagonista dice: «Voy a buscar ayuda por acá. A ver si encuentro a alguien que tenga herramientas.». En cooperativo se adapta a plural. Ya no identifica la casa antes de investigarla.

La misión pide acercarse al cartel. Al usarlo, la cámara enfoca su texto y se presenta «Casa de Mirta... Hay una casa por este camino. Voy a preguntar si tienen un gato o alguna llave.». Se recupera el control al finalizar y se habilita seguir por el camino. No se salta directamente a la tranquera sin leerlo. La orientación del texto3D se corrigió para que no se lea invertido desde la ruta; usa una copia de su material tipográfico sin brillo añadido, conservando la fuente anterior.

Las intervenciones91/92son adaptaciones de transición solicitadas por el usuario y usan el presentador y la autoridad narrativa existentes. El catálogo original de139intervenciones permanece idéntico byte por byte. La conversación y su bloqueo puntual se replican a los compañeros. No se añadió un segundo sistema de diálogo ni se alteró el evento del ciervo.

## Verificación

- Play individual, aproximación física controlada con tiempos normales: radio terminada a22.78s y pinchadura a35.64s relativos al inicio de la prueba. Reacción en marcha, asistencia, salida e inspección aprobadas. Sin contactos laterales registrados por el testigo de colisiones.
- Prueba enfocada en Play: búsqueda antes de mencionar la casa, salida del auto mediante su puerta, desplazamiento físico del personaje hasta el cartel, lectura, enfoque de cámara (0.0°de desviación), liberación del control y estacionamiento físico frente a la casa. Aprobada. Las posiciones iniciales y ramas narrativas se preparan mediante QA; no representa una partida humana completa. Las capturas del cartel legible y la casa desde el asiento se inspeccionaron visualmente.
- Regresión individual hasta el final de los PDF: 11 grupos aprobados, incluida la nueva lectura del cartel, puerta, anciana, habitaciones, tareas y retirada. Subtítulos acelerados y posiciones preparadas para cobertura de estados; la aproximación física continua se comprueba por separado.
- Dos procesos reales locales de Mirror/Telepathy: anfitrión y cliente aprobados, con progresión completa y certificación independiente de presentación/estado compartido. La radio y primera respuesta usan tiempos normales; se acelera el resto de los subtítulos y se preparan posiciones para recorrer la historia. No constituye una sesión humana por Internet. Informes completos adjuntos al respaldo.
- Escena guardada y reabierta fuera de Play;8/8comprobaciones de historia aprobadas. Auditoría con0scripts o referencias faltantes y0materiales incompatibles.39muestras físicas del asfalto sin huecos y0troncos en el corredor comprobado de la banquina.
- Compilación QA: Succeeded, 0errores y415advertencias. El ejecutable QA usa variantes reducidas para pruebas sin gráficos y no es una versión visual distribuible.

No se repitieron pruebas con3/4procesos en esta revisión. No se certifican todas las maniobras de conducción posibles, modificaciones externas ni ausencia absoluta de contactos fuera del corredor comprobado.

## Incidencias durante la revisión

La primera prueba enfocada intentó caminar en línea recta contra la puerta abierta del auto. Se corrigió su recorrido para bordear la hoja, sin cambiar la mecánica de la puerta. Al editar el suelo de aproximación se detectó que se prolongaba sobre el terreno principal; quedó recortado a z0 antes de la verificación final. El primer giro del cartel seguía mostrando las letras invertidas y se corrigió tras inspeccionar la captura, repitiendo la prueba visual y física. La primera regresión cooperativa no abandonaba el asiento del anfitrión al reunir el grupo frente a la casa; se corrigió la sonda para solicitar la salida de cada actor que siga sentado mediante la API existente y comprobar que todos hayan salido. Ese intento fallido se conserva en shorter-arrival-first-network.json. La siguiente prueba detectó además que la colocación exacta z317 podía bloquear la salida del conductor junto al porche; se retrasó1m la referencia final y se añadieron comprobaciones de salida tanto después de frenar físicamente como al detenerse en el centro exacto. Se conserva ese fallo en shorter-arrival-second-network.json.

## Guardado y restauración

Proyecto: C:/Users/Barbeitoo/Sendero de Bruma. Escena Assets/Sendero/Scenes/Sendero de Bruma.unity. Unity queda abierto en edición. Copia previa en Evidence/shorter-arrival-before.txt. Respaldo incremental con comprobación de todos los archivos en Evidence/shorter-arrival-backup.json; se aplica sobre el respaldo de radio/banquina indicado en applyAfter y su cadena anterior. El respaldo incluye también los archivos previos de esta revisión para revertirla.
