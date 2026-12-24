# Ciervo primero, reacción frente al parabrisas — 02/11/2026

Se corrigió el orden del encuentro existente. El ciervo empieza a correr mientras el auto sigue en marcha; no se frena ni se dirige antes la cámara hacia su salida entre los árboles. Cuando llega al borde cercano del carril, unos0,614s después de comenzar a correr, se activan el golpe de susto, la frenada y el seguimiento de cámara. La mirada entra en0,12s y se libera suavemente tras el cruce. Se conserva escala1,12, animación original, cruce1,8s, activador a mitad del camino y ausencia de colliders.

La posición inicial se calcula con velocidad planar actual: recorrido previsto hasta la reacción + distancia de frenado + margen6m. No existe la espera anterior a que el vehículo se detenga para mostrar al animal. El controlador del auto conserva su velocidad máxima, motor, transmisión y mandos. La reacción aplica su freno de servicio existente y una asistencia física de desaceleración de18m/s², sólo durante este evento, mediante AddForce/Acceleration. No se teletransporta el auto ni se congela su Rigidbody. Se libera el freno restaurando el valor previo y también al desactivar/reiniciar el encuentro.

El anfitrión comparte tiempos futuros de comienzo/reacción con el reloj de red; cada cliente presenta su cámara y sonido según esos tiempos. El estado replicado de frenada puede llegar más tarde que su comienzo físico en el anfitrión; la cámara y sonido no esperan ese booleano. Etiqueta de versión actualizada para evitar mezclas con la revisión anterior.

## Verificación

- Play/DirectX11 a25km/h: animal ya visible con el auto a25;30muestras previas sin cámara, golpe ni freno anticipados. Reacción a0,616s, posición lateral3,47m respecto al eje de cruce. Se detuvo después, separación mínima6,32m, animación/sonido/mirada y liberación aprobados.
- Play a60km/h, máxima configurada del auto: animal visible a60;28muestras previas correctas. Reacción a0,630s, lateral3,30m; parada posterior y separación mínima8,80m. Aprobado. Se inspeccionaron las capturas antes de la reacción y durante el cruce.
- Dos procesos locales reales por Mirror/Telepathy a60km/h: conductor y acompañante aprobados,35muestras previas cada uno sin anticipar mirada, sonido ni freno. Separaciones mínimas9,00 y8,83m; ambos registraron carrera, reacción, parada posterior y liberación. No se ejecutaron3/4 procesos ni sesión humana por Internet en esta revisión.
- La sonda mantiene únicamente la velocidad de aproximación; deja de imponerla cuando llega el instante de reacción. La desaceleración la ejecutan el freno real y la asistencia del encuentro. El campo histórico stoppedThroughout=false es ahora el resultado esperado: se comprueba movingBeforeReaction y stoppedAfterReaction en el informe complementario .reaction.json.
- Compilación QA Succeeded,0errores; escena guardada/reabierta,8/8comprobaciones. Auditoría:0scripts, referencias o materiales incompatibles. Terreno conserva su hash. No se repitió toda la campaña porque el cambio está limitado a este encuentro.

Las pruebas verifican los casos indicados, no todas las colisiones ni modificaciones de velocidad/terreno posibles. El ciervo mantiene ausencia de colliders y daño, además del margen visual probado a la máxima actual.

Copia previa: Evidence/Before-Deer-Reaction-20261102. Respaldo incremental verificado: Evidence/deer-reaction-backup.json; requiere deer-close-backup.json y su cadena anterior. Los informes previos describen la secuencia de frenar primero, que ya no es la vigente. Unity queda abierto y fuera de Play.
