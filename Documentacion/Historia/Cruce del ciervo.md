# Cruce del ciervo — 01/11/2026

Se añadió un encuentro al escenario existente Sendero de Bruma. A mitad del camino de tierra, al avanzar hacia la casa con ocupantes en el auto, un ciervo corre de un lado al otro por delante. Funciona en Historia (etapa del desvío) y exploración libre. Es una sola activación por partida/recorrido reiniciado.

Se reutilizaron el ciervo completo de Scratch Creek (NPCs/Deer), su esqueleto, dos mallas, Avatar, controlador, animaciones de carrera/reposo, texturas de cuerpo/astas y audio de carrera. Se reutiliza el golpe de susto ya existente en el encuentro de la anciana. El disparador, recorrido, distancia de seguridad y coordinación de cámara son código nuevo. No se copiaron comportamientos narrativos antiguos ni colliders del animal. Los materiales Standard son adaptaciones para Unity2021 con las texturas originales; no se afirma equivalencia exacta del shader de Scratch.

## Escena y ajustes

Objeto «Susto del ciervo · mitad del camino», componente Story Deer Crossing. Activador en (280,21;3,98;190,93), 50% de longitud del trazado. Radio9m, requiere auto ocupado, velocidad mayor a2km/h y rumbo hacia la casa. Distancia por delante mínima23m, aumentada con la velocidad para dejar margen al terminar el cruce. Aviso sincronizado0,3s antes de comenzar; carrera de1,8s a través de22m, a la altura del terreno. No hay colliders ni daño ni impulso aplicado al auto.

La cámara local de cada ocupante enfoca el ciervo, incluso si estaba mirando hacia otro lado, con entrada breve y liberación de0,35s. No gira el vehículo ni bloquea sus mandos. Los jugadores de a pie conservan su vista. El anfitrión decide posición, dirección y tiempo usando el reloj de red existente; cada cliente presenta la misma carrera y sonido. No se envían eventos desde clientes sin autoridad. El estado se comparte mediante el transporte de historia existente y se actualizó la etiqueta de compatibilidad de red. Se conservan el guion, diálogos, misiones, terreno, vegetación y sistemas del auto.

## Pruebas realizadas

- Unity Play/DirectX11: aproximación física controlada del auto a25km/h, jugador sentado. Carrera animada, sonido reproducido, cámara alineada, retirada del animal, liberación de cámara y ausencia de colliders: aprobado. Una activación observada, distancia mínima15,47m. Captura inspeccionada con faros encendidos: deer-crossing.png. La sonda controla la colocación y velocidad; no es una partida humana completa.
- Dos procesos locales reales por Mirror/Telepathy, conductor y acompañante: ambos aprobaron carrera, sonido, mirada, salida y control liberado. Distancias mínimas15,66m y15,41m; ambos observaron una activación. No se afirma prueba por Internet ni se ejecutaron3/4 procesos en esta revisión.
- Compilación QA Succeeded,0errores. Auditoría de escena:0scripts faltantes,0referencias faltantes,0materiales incompatibles. Comprobación de historia guardada8/8. Terreno conserva su hash.

Primero se corrigió una referencia de textura: la recuperación usa un asset Texture2D nativo, no PNG. La repetición y la compilación final incluyen cuerpo y astas con sus texturas correctas. Las pruebas comprueban reproducción del AudioSource; no certifican percepción humana del volumen.

## Restauración

Copia previa en Evidence/Before-Deer-Crossing. Respaldo incremental verificado en Evidence/deer-backup.json; requiere el respaldo automático de diálogos y su cadena anterior. La procedencia detallada de los recursos figura en Assets/DeerCrossing/provenance.json. Las sondas de QA no se ejecutan durante una partida normal.
