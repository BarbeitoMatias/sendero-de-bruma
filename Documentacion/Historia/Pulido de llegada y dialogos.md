# Revisión de llegada, diálogos y guía — 01/11/2026

Se corrigió esta revisión directamente en el proyecto existente **Sendero de Bruma**. No se creó un proyecto nuevo ni se reemplazaron el escenario, el auto, la casa o el sistema de caminar. La copia de código/configuración/escena anterior está indicada en `Evidence/arrival-polish-before.txt`; la escena nativa anterior, en `Evidence/arrival-polish-scene-before.txt`.

## Bloqueo de la puerta

La causa era que `Present` congelaba al jugador durante toda la fase FrontDoor. Esa fase podía comenzar desde el borde exterior de la zona de reunión, antes de alcanzar la interacción. También se forzaba la mirada desde ese punto. Ahora se puede caminar y mirar durante la aproximación y las llamadas; el bloqueo empieza al abrir y preparar el susto, y continúa sólo en las escenas que lo requieren. Las conversaciones de aproximación se pueden leer sin inmovilizarse lejos del marco.

La regresión empieza en el borde exterior de llegada, comprueba que caminar esté habilitado y el juego no esté pausado, recorre físicamente el tramo con CharacterController y toca la puerta mediante una pulsación real de E en InputSystem. Luego sigue hasta el final escrito del modo individual. La colocación previa del auto/personaje en otros tramos está controlada por la sonda; no se declara un recorrido manual completo desde la ruta.

## Auto y estacionamiento

- Inicio más atrás en el asfalto: z12, frente a z95 anterior. Radio en z28.
- Pinchadura física en z112, unos 33 m antes de la entrada de tierra situada en z145. El evento no espera a que el jugador termine de leer la radio.
- Se utilizan los frenos originales de las ruedas mediante una prioridad breve de historia. En la prueba real desde el inicio, a una velocidad máxima observada de 60.2 km/h, se pinchó en z112.83 y se detuvo en z126.73; el frente del auto quedó antes del cruce. No se teletransportó el auto durante ese ensayo.
- El límite pinchado pasa de 25 a **27,5 km/h**, exactamente 10% más. La conducción saludable y la reparación se conservan.
- La llegada a la casa usa una zona tolerante de7 m y una guía de esquinas proyectadas sobre el suelo, con distancia. Al aproximarse a 20 km/h o menos, frena de forma gradual con los frenos del auto, apaga el motor y pone el freno de mano.
- La prueba de estacionamiento, preparando sólo su aproximación, terminó a 6.50 m del centro y 0.004 km/h. Se pudo bajar por la salida original. El punto de guía se alineó con el final del sendero, delante de la casa; no se añadió una playa de estacionamiento nueva.

## Diálogos y objetivos

Se compararon Yarn.Unity.View, OptionView, Dialogue.prefab, las fuentes y una captura funcional del Ironbark recuperado. Se reutilizan Dogica Pixel, los subtítulos blancos, las respuestas amarillas subrayadas, el sonido de escritura y el esquema inferior de pantalla. Se mantienen tamaño y estilo de fuente originales, con ancho y separación adaptados al guion español.

La fuente exportada tenía métricas que apretaban las líneas. Además, el marcado negro terminaba dibujándose encima de los caracteres principales, mientras que las tildes de otra fuente quedaban blancas. Se corrigió la separación y se reemplazó exclusivamente esa representación del fondo por rectángulos translúcidos detrás de cada línea. Los materiales derivados son blancos opacos y no cambian los materiales fuente. El control de conducción se oculta mientras hay diálogo para que su fondo no oscurezca los subtítulos.

**Las frases ya no vencen solas.** E completa primero la escritura; otra pulsación pasa de página o confirma la respuesta. Las intervenciones largas se dividen en páginas de aproximadamente 118 caracteres, sin quitar ni reescribir las 139 intervenciones del catálogo. Las palabras del jugador aparecen en la fila de respuesta original. En cooperativo confirma el participante asignado a la frase; las otras personas reciben la misma página. El servidor valida quién puede avanzar y rechaza una pulsación ajena o de una página anterior.

Se creó un atlas complementario usando la fuente Public Pixel que ya estaba en el proyecto para los caracteres españoles ausentes. Las fuentes originales no se sobrescribieron. La comprobación detecta los 63 caracteres distintos de los guiones en ambas fuentes de presentación, incluidas tildes, ñ y signos.

Los objetivos e interacciones ahora usan texto TMP simple, sin la caja genérica anterior. La interacción de mantener E tiene una barra discreta. La guía de estacionamiento incluye distancia y un contorno abierto en las esquinas. Las instrucciones de cada tarea permanecen conectadas al mismo director.

## Aplausos y límites

No se encontró una animación ni una grabación específica de aplauso en los dos juegos locales inspeccionados; HandRaise de Scratch es otro gesto. Se usan los brazos, huesos y malla originales de Marcus con un movimiento procedural nuevo de tres palmadas por interacción. El sonido suave se genera en memoria y es **recreado**, no un archivo original recuperado. No se reinstaló el Animator ni las animaciones de caminar que el usuario había pedido quitar.

Se comprobaron tres golpes, manos dentro de la imagen y restauración exacta de las rotaciones originales (error máximo 0.000 grados). Mientras aplaude, la malla de linterna equipada se aparta temporalmente; la luz y su estado no se eliminan. El gesto se activa también en el avatar remoto por el evento compartido. Cada participante de la prueba final de cuatro procesos confirmó ambos aplausos.

Se añadieron 102 paredes invisibles editables para orientar el recorrido de la ruta, el sendero y el patio. Dejan hombros para explorar, cierran los extremos y conectan con las paredes estructurales de la casa para impedir rodearla por fuera. Sólo están activas durante Historia; en exploración libre permanecen apagadas. No se modificaron terreno, árboles o recursos originales del bosque. El terreno conserva su hash anterior.

La verificación geométrica pasó 290 comprobaciones: gálibo completo del auto por el camino, empalmes sin huecos, acceso a la puerta, estacionamiento, dormitorios y rutas de la señora. Es una comprobación contra las paredes nuevas; no certifica cada elemento decorativo del bosque ni todos los posibles saltos del jugador.

## Pruebas de esta revisión

| Comprobación | Resultado |
|---|---|
| Conducción física inicio→pinchadura→parada | Aprobada, sin saltos de posición durante ese tramo. |
| Diálogo normal con E y sin vencimiento | Aprobado con InputSystem real, páginas y captura visual. |
| Estacionamiento tolerante y salida del auto | Aprobados, usando el tren motriz y la salida existentes. |
| Gesto de tres palmadas y restauración | Aprobado; capturas inspeccionadas. |
| Individual hasta el final del PDF | Aprobado con colocaciones controladas, lectura acelerada sólo en la sonda y aproximación física a la puerta. |
| Cooperativo de 2 procesos | Aprobado; incluye espera manual, rechazo de otro jugador y avance del responsable. |
| Cooperativo de 4 procesos, versión final | Anfitrión y 3 clientes aprobados hasta el final, tareas, objetos en mano y aplausos compartidos. Registros de estos procesos sin excepciones de referencia o de estado detectadas. |
| Paredes invisibles | 290/290. |
| Referencias y escena guardada | 8/8; auditoría sin scripts, referencias, materiales incompatibles ni prefabs de árbol faltantes. |
| Selección de camas y bebidas | 9/9 rayos aprobados. |
| Caracteres del guion | 63 caracteres distintos, ninguno faltante. |

Estas pruebas de red se ejecutan en procesos distintos de esta misma computadora. No equivalen a una sesión humana por Internet entre varias PCs. Los recorridos generales usan colocación controlada, y la sonda acelera subtítulos para cubrir estados; el modo normal guardado espera E y no utiliza ese valor de prueba.

El build de red de esta revisión finalizó como **Succeeded**. Unity registra 2 errores de datos y 455 avisos; el mensaje concreto repetido es una referencia interna rota del recurso recuperado `Assets/Localization/Locales/Portuguese (Brazil) (pt-BR).asset`. No es un error de compilación C# y no se sustituyó esa traducción ajena al cambio; se conserva documentado. El guion español actual usa su catálogo propio. El ejecutable QA reduce variantes y se usa sin gráficos: no se entrega como build visual de distribución.

## Para volver a probar

Usar el acceso **Sendero de Bruma - Editar** del escritorio, entrar en Play y elegir Historia individual. El auto comienza sentado al fondo de la ruta. I prende el motor; Espacio quita el freno de mano; W/S y A/D conducen. E completa/avanza el diálogo y realiza la interacción indicada. Cuando se detiene junto a la casa, terminar la frase y usar la salida original del auto para acercarse a la puerta. Ahora se puede recorrer toda esa aproximación sin quedar congelado lejos.

El proyecto queda guardado en Edit Mode. Esta revisión no pide apagar el equipo. La siguiente mejora puede partir de esta versión; los archivos de respaldo permiten volver a la anterior si se desea.
