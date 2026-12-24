# Cruce adaptable justo delante del capó — 02/11/2026

El ciervo ya no conserva una posición calculada al iniciar el encuentro. Durante la aproximación su recorrido lateral se calcula respecto del auto actual: avanza con él hasta el paso frontal y mantiene la misma separación si el conductor desacelera o frena antes. Es una puesta en escena relativa al vehículo, no una simulación independiente de inteligencia animal.

Se midió el frente del collider principal del Peugeot:2,06745m desde su origen. El centro del cruce queda1m por delante, a3,06745m del origen. La malla animada se midió mediante BakeMesh en el paso central: quedan aproximadamente0,74m respecto al frente físico. Cada cliente usa su auto replicado como referencia para evitar que el retardo de dos poses distintas aleje al animal del capó.

Se conserva la salida lateral con el auto en marcha y sin apuntar antes al bosque. El instante de reacción se calcula con la separación del capó y la posición adelantada de la cabeza del modelo. La cámara sigue ahora el hueso de la cabeza. El golpe de susto espera además a que la cabeza esté dentro de27grados del frente del vehículo; no se dispara simplemente por mostrar el animal entre árboles. El audio original sigue siendo el mismo; cambia su sincronización.

La reacción corta el par con el freno de servicio existente y aplica una desaceleración física de emergencia calculada para detenerse en unos0,12s. No se teletransporta ni se bloquea el Rigidbody. Se trata de una frenada cinematográfica breve, no de un cambio de la física general. El auto queda detenido cuando el cuerpo cruza por delante; se restaura el valor anterior de freno al terminar. Si el jugador seguía frenando, no se anula su decisión. Se conserva escala1,12, animación y texturas recuperadas, duración del cruce y ausencia de collider/daño del animal.

Se adaptó la exposición de los materiales del animal para la distancia corta y se añadió un relleno puntual que sólo afecta sus renderers en una capa vacía comprobada. No ilumina la casa, el bosque ni el auto. El terreno, vegetación, guion y sistemas de diálogos se conservan.

## Pruebas finales

Cinco casos en Unity Play/DirectX11: aproximación a25km/h, máxima configurada60km/h, soltar el acelerador antes del cruce aplicar el freno de servicio anticipadamente y comenzar ya detenido dentro de la zona. Todos pasaron. La sonda controla la aproximación, deja de imponer velocidad al desacelerar/frenar y comprueba geometría, tiempo del sonido, parada central, liberación, animación y cámara. No es una partida humana completa.

- normal: hueco de malla al frente 0.737m; velocidad de avance al paso central 0.006km/h; cabeza al sonar 18.36grados; velocidad al reaccionar 24.93km/h.
- max: hueco de malla al frente 0.737m; velocidad de avance al paso central 0.003km/h; cabeza al sonar 16.46grados; velocidad al reaccionar 59.89km/h.
- coast: hueco de malla al frente 0.737m; velocidad de avance al paso central 0.006km/h; cabeza al sonar 15.74grados; velocidad al reaccionar 23.19km/h.
- brake: hueco de malla al frente 0.735m; velocidad de avance al paso central 0.049km/h; cabeza al sonar 16.10grados; velocidad al reaccionar 0.61km/h.
- stopped: hueco de malla al frente 0.736m; velocidad de avance al paso central 0.009km/h; cabeza al sonar 17.04grados; velocidad al reaccionar 0.03km/h.

También pasaron dos procesos reales locales por Mirror/Telepathy: conductor y acompañante, tanto a máxima velocidad como con frenada anticipada. Se verificaron cercanía, cabeza/sonido, parada posterior y ausencia de repetición. No se probaron3/4 procesos ni Internet en esta revisión. El campo histórico stoppedThroughout=false es ahora esperable: el auto primero viene avanzando.

Compilación QA Succeeded sin errores, escena guardada/reabierta y auditoría sin scripts, referencias o materiales incompatibles. Advertencias de los recursos recuperados en deer-hood-build.json. Se inspeccionaron las capturas del asiento. La reproducción y tiempo del AudioSource se midieron; no se certifica una mezcla de volumen percibida por una persona.

## Interrupción y recuperación

La interrupción dejó SenderoTools.cs y el comando temporal del editor llenos de ceros. Se restauró el helper desde la copia previa y se reaplicaron sólo las acciones nuevas. Se comprobó que no quedaran archivos C# totalmente cero. Unity conservaba el error de compilación anterior en su arranque; se reinició la instancia recién abierta y se verificó la compilación del archivo recuperado. No se reemplazó el escenario ni se recuperaron scripts genéricos.

La prueba inicial de máxima con la frenada de0,16s detectó1,05km/h al paso central. Se corrigió a0,12s y se repitió hasta aprobar; no se rebajó el umbral de aceptación. El primer relleno visual rechazó una capa ocupada y se cambió a elegir una vacía, sin alterar objetos ajenos.

Copia previa: Evidence/Before-Deer-Hood-20261102. Respaldo incremental verificado en Evidence/deer-hood-backup.json; requiere deer-reaction-backup.json y su cadena anterior. Las versiones anteriores de cruce lejano permanecen como historial. Unity queda abierto fuera de Play.
