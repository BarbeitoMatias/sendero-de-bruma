# Ciervo cercano con frenada — 02/11/2026

El cruce existente se acercó al auto. Antes pasaba a más de15m durante la marcha; ahora el auto frena físicamente, el ciervo cruza a6m del centro del vehículo (unos pocos metros por delante del paragolpes) y el freno se libera después. Tamaño del ciervo aumentado12%, de1 a1,12. Se conservan el recurso recuperado, carrera de1,8s, activador en la mitad del camino, sonido, mirada coordinada y activación única.

La frenada utiliza SetStoryBrake del controlador existente: inhibe el par de motor y aplica los frenos de las ruedas. No se teletransporta ni se congela el Rigidbody. Se exige velocidad inferior a0,65km/h durante0,15s antes de fijar el cruce delante del auto detenido. Se mantiene el freno hasta terminar la carrera y liberar la cámara. Se restaura el valor previo de freno, sin cambiar motor, marcha ni freno de mano elegido por el jugador. Si no puede detenerse en8s, cancela el evento y libera el freno; desactivar/reiniciar el encuentro también lo libera. El estado de frenada viaja con el estado de historia y se actualizó la versión de compatibilidad de red.

No se modificaron el terreno, la vegetación, el guion ni los sistemas de diálogos. El ciervo sigue sin colliders ni daño. Ajustes en «Susto del ciervo · mitad del camino»: Minimum Lead6 y escala del hijo1,12.

Pruebas: Play/DirectX11 con aproximación controlada a25km/h, freno real de ruedas, cámara, animación, sonido, salida, liberación y una activación observada: aprobado. Distancia mínima5,9997m; velocidad máxima durante el cruce0,010km/h. Se inspeccionó deer-close.png desde el asiento con faros encendidos.

Dos procesos reales locales conectados por Mirror/Telepathy, conductor y acompañante: ambos aprobados. Distancia mínima6m en ambos; velocidades máximas durante carrera0,022 y0,012km/h, ambos registraron frenada y liberación, animación, sonido y mirada. La sonda controla la aproximación inicial y deja de imponer velocidad cuando comienza la frenada. No es una partida humana completa, ni una prueba por Internet ni con3/4 procesos.

Compilación QA Succeeded,0errores. Escena guardada y reabierta,8/8comprobaciones de historia; auditoría sin scripts, referencias ni materiales incompatibles. Terreno conserva hash. Las advertencias de recursos recuperados están en deer-close-build.json.

Copia previa en Evidence/Before-Deer-Close-20261102. Respaldo incremental verificado: Evidence/deer-close-backup.json, aplicado después de deer-backup.json y su cadena. La revisión anterior distante queda disponible para volver atrás. Unity queda abierto fuera de Play.
