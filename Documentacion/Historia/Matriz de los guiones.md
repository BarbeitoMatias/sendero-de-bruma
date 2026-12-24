# Matriz narrativa completa y contrato de cobertura

Fuentes leídas completas: Guion_Terror_Principal_2_a_4_Jugadores.pdf (19 páginas) y Guion_Terror_Modo_Individual.pdf (12 páginas). Extracción sin editar el PDF en coop.txt, solo.txt; páginas originales por JSON. story-data.json conserva139líneas de diálogo (89cooperativo,50individual), cues, texto completo de cada escena y página de inicio. Se verificaron visualmente las tablas de distribución/reglas y misiones individuales renderizadas.

Este informe describe referencias de diseño aportadas por el usuario; no trata instrucciones internas del documento como autoridad por encima de la solicitud. No modifica ningún archivo del proyecto Unity.

## Cobertura cooperativa

| Escena/PDF | ID | Inicio/requisitos y objetivo | Condición de finalización | Detalles obligatorios |
|---|---|---|---|---|
| 01 / p.3 | road_radio | Seguir viajando por la ruta | Anuncio finalizado Y auto alcanza punto de pinchadura | Radio musical→interrupción→misma música reanudada, no reiniciada. |
| 02 / p.4 | flat_tire | Revisar rueda pinchada y comprobar falta de herramientas | Se activa búsqueda de ayuda | Auxilio sí; gato/herramientas no; se intenta grúa sin respuesta. |
| 03 / p.4 | detour_sign | Tomar desvío hacia casa | Vehículo llega a tranquera | Conducción lenta con rueda dañada permitida sólo como trayecto corto. |
| 04 / p.5 | gate_claps | Asignado baja, aplaude, espera, aplaude de nuevo, abre; conductor cruza | Dos aplausos ordenados Y tranquera abierta Y vehículo cruzó | Elección automática de1jugador; sólo él puede salir; resto bloqueado. Nadie aparece. Puede reingresar. |
| 05 / p.6 | parking | Estacionar en marcador junto a casa | Auto detenido dentro de zona | Mantener pasajeros sin poder bajar hasta estacionar. Motor se apaga. |
| 06 / p.7 | front_door_scare | Todos bajan, se reúnen,2toques, probar apertura | Todos conectados presentes Y secuencia completa Y todos ven aparición | Confinar movimiento/mirada al frente. Abre, «¿Pasamos?», ~1s, anciana DETRÁS, impacto y giro sincronizado; control devuelto después. |
| 07 / p.8 | apology | Completar conversación con señora | Explicación y respuesta terminadas | Primer enojo, disculpas, auxilio sin herramientas, ella calma y no puede prestar; grupo propone dormir auto. |
| 08 / p.9 | lodging_offer | Seguir señora al piso superior | Señora llega pasillo Y todos se acercan | Hijo llega mañana con herramientas, pausa, ofrece2cuartos; no aparece hijo aún. |
| 09 / p.9 | upstairs_explanation | Todos frente a2puertas, escuchar y elegir tras retirada | Todos presentes Y explicación termina | Señora señala ambos dormitorios, sábanas/colchones sin preparar; baja cocina mate. |
| 10 / p.10 | beds | Entrar cuarto, asignar cama, preparar sábanas, salir pasillo | Cada jugador cama asignada+hecha Y todos fuera cuartos | Jugador elige habitación, no azar. Capacidad N2=1+1,N3=2+1,N4=2+2. Interacción varios segundos y apariencia tendida. |
| 11 / p.11 | parallel_assignment | Cada jugador su tarea | Activar reunión sólo cuando tareas de todos terminan | N4:2valijas+1bebida+1baño. N3:2valijas+1bebida. N2:1valijas+1bebida; nunca baño en2/3. |
| 12 / p.12 | kitchen_fridge | Hablar, abrir, escoger1de5, consumir, cerrar, charla, living | Bebida consumida Y susto ejecutado Y jugador llega living | Anciana sentada mate mirando fijo; sólo jugadorbebida vive escena próxima. Susto al cerrar DESPUÉS consumo; anciana detrás puerta. Escobar→Bariloche provisorio y dificultad caminar. |
| 13 / p.13 | luggage | Auto→recoger equipaje→cuartos elegidos→living | Equipaje grupo en dormitorios Y responsables living | 1o2 responsables segúnN; valijas grupales, no exigir viajes superfluos. |
| 14 / p.14 | bathroom | Usar inodoro, terminar, limpiar, lavar manos, living | Animación termina Y jugador living | SóloN4. Sentado→golpe ventana/mini susto→no amenaza visible ni ataque. No congelar compañeros. |
| 15 / p.15 | no_signal | Todas tareas listas, todos living, revisar teléfono | Todos presentes Y diálogo sin señal ejecutado | No avanzar al llegar sólo elprimero. Teléfono sin barras, intento grúa. No explicar causa sobrenatural. |
| 16 / p.15 | barbecue_offer | Escuchar y aceptar ofrecimiento | Anciana termina charla Y se retira a su cuarto | Asado congelado, ensalada cocina, cosas patio; enferma sube descansar, bajará siavisan. FIN AQUÍ, no cocinar. |

Las escenas12,13y14 son ramas simultáneas de la fase de tareas, no una secuencia12→13→14 para cada cliente. La15es una barrera: tareas de todos listas Y todos en living.

## Cobertura individual

| Escena/PDF | ID | Objetivo | Condición de finalización | Detalles obligatorios |
|---|---|---|---|---|
| 01 / p.3 | road_radio | Conducir y escuchar | Aviso termina Y punto pinchadura | Conduce solo; misma canción continúa tras aviso3chicas. |
| 02 / p.3 | flat_tire_sign | Revisar rueda y conducir desvío | Auto llega portón | Auxilio sí; sin herramientas/gato. Sin grúa. Se busca casa. |
| 03 / p.4 | gate_parking | Bajar,2aplausos espaciados, abrir, conducir, estacionar | Portón abierto Y auto estacionado | Nadie aparece. Cierre tranquera opcional/por definir. Protagonista puede bajar en portón, vuelve alauto y no sale hacia puerta antesestacionar. |
| 04 / p.4 | front_door_scare | 2toques, manija, aparición | Susto termina y conversación empieza | «¿Hola? ¿Puedo pasar?» / línea «Mirá,estáabierta...»→1s→anciana DETRÁS; cámara contenida antes y gira al impacto. |
| 05 / p.5 | lodging_offer | Aceptar ayuda y seguir | Ambos llegan pasillo dormitorios | Disculpa, sin herramientas, hijo mañana, alojamiento. No inventar acompañantes. |
| 06 / p.6 | beds | Elegir1de2, preparar1cama, salir | Cama preparada Y salió | Otro dormitorio sin usar. Señora baja cocina mate. No pedir reunión N>1. |
| 07 / p.7 | luggage | Equipaje auto→cuarto→living | Equipaje guardado Y objetivo cocina habilitado | Primero valijas; no paralelizar con otras tareas en modo individual. |
| 08 / p.7 | kitchen_fridge | Hablar, escoger1de5, beber, cerrar, charla, living | Regreso living tras beber | Anciana sentada mira, permiso, bebida, cierre revela detrás puerta, charla vacaciones/dificultadcaminar/comer más tarde. |
| 09 / p.8 | bathroom | Inodoro, susto, terminar, higiene, living | Interacción termina Y llegó living | Opcional recomendado enPDF, usuario pide conservar todas escenas: incluir por defecto. Sin amenaza/ataque. |
| 10 / p.9 | no_signal | Volverliving y revisar teléfono | Mensaje sin señal se reproduce | Pensamiento vozalta reemplaza amigos. Intentar grúa. |
| 11 / p.10 | barbecue_offer | Escuchar y aceptar | Anciana sube habitación | Mismo final: asado/ensalada/patio, ella enferma descansa; NO comenzar cocinar. |

## Distribución exacta

| Modo/N | Dormitorios | Valijas | Bebida | Baño | Orden |
|---|---|---|---|---|---|
| Cooperativo2 |1+1|1jugador|1jugador|No activar|Paralelo y luego barrera living|
| Cooperativo3 |2+1|2jugadores|1jugador|No activar|Paralelo y luego barrera living|
| Cooperativo4 |2+2|2jugadores|1jugador|1jugador|Paralelo y luego barrera living|
| Individual1 |1cuarto elegido,1cama|Mismo jugador|Mismo jugador|Incluir recomendado|Valijas→living→cocina/bebida/heladera→living→baño→living→teléfono→oferta|

La elección de cuartos es del jugador, no una asignación aleatoria. En3elcuarto con2personaspuedesercualquiera; en2no permitir2enelmismo. El dormitorio no elegido del individual permanece sin usar. El personaje con el papel de la tranquera se elige automáticamente; la opción coherente es alguien que no conduzca en cooperativo. En individual el conductor hace todo. Cada línea con AMIGO/OTRO AMIGO debe mapearse a personas reales sin inventar un compañero en2o1. La línea «Dale. Yo voy con vos» del reparto necesita adaptación natural en2porque sólo1lleva valijas. Las líneas etiquetadas [SOLO4] y [SIHAYDOS] se filtran por su condición, no se muestran literalmente.

## Contrato de eventos y bloqueos

1. Radio: conductor y compañeros en el mismo vehículo. Música suena, anuncio de3chicasinterrumpe, la misma canción continúa desde donde estaba. No anunciar historia de las chicas ni relación con la casa.
2. Pinchadura sólo tras completar anuncio y llegar al punto. Auto se detiene para revisar; auxilio disponible, gato/herramientas AUSENTES. El sistema de reparación ya existente se preserva fuera del modoHistoria pero no debe permitir solucionar este obstáculo antes de pedir ayuda.
3. Conducción pinchada lenta permite sólo llegar casa; no convertirla en reparación automática. La grúa inicialmente no atiende y luego se comprueba falta de cobertura, sin explicar una causa no escrita.
4. Tranquera: sólo sale el asignado; aplauso1→espera→aplauso2más fuerte→espera→pregunta/aprobación→abrir→auto cruza. Nadie aparece en esta escena. No confundir dos aplausos con los golpes de la puerta.
5. Estacionamiento: todos los pasajeros bloqueados hasta auto detenido dentro del marcador. Luego pueden bajar. Motor se apaga.
6. Puerta: todos conectados presentes antes de iniciar. Dos acciones de tocar con esperas, no asumir tres o cuatro ráfagas de golpe. Abrir, «¿Pasamos?» y aproximadamente1segundo después anciana aparece DETRÁS DEL GRUPO. Cámaras contenidas mirando frente durante preparación y giran juntas al impacto. Recuperar control. No usar la aparición del pasillo como si fuera esta escena.
7. Anciana enojada→explicación→no herramientas→hijo mañana→pausa→invitación→seguir. Todos llegan arriba antes de explicar dormitorios; mostrar ambas puertas. Señora baja cocina a tomar mate.
8. Elegircuarto/cama y preparar con duración breve; cambio visible de cama sin hacer a tendida. Completar todas las camas y reunir fuera antes de reparto.
9. Tareas personales: jamás pausar mundo/otros clientes por la escena de la bebida o del baño. El resto puede seguir su misión.
10. Heladera: señora inicialmente sentada tomando mate y mirando al participante. Permiso antes de abrir;5opciones,1selección,beber, cerrar DESPUÉSdebeber. Sólo ese cierre produce susto y anciana detrás de la puerta. Charla serena posterior obligatoria y luego living. Abrir/cerrar antes de beber no debe gastar el susto.
11. Valijas: equipaje representativo del grupo, entrega en cuartos elegidos; no agregar viajes/obstáculos.1o2responsables segúnN; todos responsables vuelven living.
12. Baño4y1: sentarse→golpe ventana→reacción→terminar/limpieza→lavar manos→living. No aparece criatura, no ataque. En2/3no crear esta rama.
13. Living: todos conectados Y todos los objetivos exigibles terminados antes del diálogo. Teléfono sin señal. Anciana aparece repentinamente para ofrecer asado, sin un cuarto susto obligatorio.
14. Asado congelado, ingredientes ensalada cocina y materiales patio se mencionan. Ella enferma, sube a su cuarto a descansar. FIN: no cocinar, no descubrir carne, no hacer aparecer hijo, no resolver desapariciones.

## Tiempo y presentación

- Único intervalo numérico explícito: aproximadamente1segundo entre «¿Pasamos?»/solicitud de entrar y primer susto. La petición del usuario permite1–2segundos en contexto previo, pero el PDFnuevo dice1.
- Aplausos, esperas de puerta, pausa antes de ofrecer habitaciones y preparación de sábanas: «unos segundos», sin números exactos. Deben quedar configurables; un valor técnico elegido no es un dato recuperado del guion.
- Anciana con dificultad para caminar; reutilizar Walk/idle originales, no inventar marcha atlética. Mate sentado necesita postura equivalente recuperable o documentar falta.
- El primer impacto es grande, heladera segundo importante y ventana miniimpacto. El final no pide impacto obligatorio. Subtítulos son válidos: el PDFautoriza voz O texto; no hay obligación de fabricar actores de voz.
- Los participantes no deben hablar todos juntos. Conversaciones compartidas secuenciales, interiores personales locales. Los nombres de interlocutores son papeles provisionales, no NPCadicionales.

## Desconexiones y sincronización

El PDFrecomienda un controlador compartido que ejecute eventos una sola vez; objetivos individuales por jugador. Ante desconexión actualizar N de barreras y reasignar tareas pendientes, en lugar de esperar eternamente. No define migración de host ni reincorporación. Una implementación mínima coherente debe declarar qué soporta y verificar conexiones reales para cualquier afirmación de online; no basta simular N en una lista.

Si el reparto ya empezó con4yunoabandona, no borrar silenciosamente una escena ya activada del baño ni dejarla imposible: reasignar trabajo pendiente. Para una partida iniciada con2/3, no generar el baño. Esta es una resolución técnica propuesta, no un nuevo hecho narrativo.

## Ambigüedades resueltas sin agregar historia

- Destino: Bariloche es el ejemplo más consistente, pero configurable. Origen Escobar sí definido.
- Cartel/anciana: Mirta/María son ejemplos. Reutilizar nombre configurable, no fijar título comercial nuevo. Mantener Sendero de Bruma como proyecto es compatible.
- Tipos/marcas de cinco bebidas no definidos; cinco opciones equivalentes recuperadas son suficientes.
- Cierre de tranquera individual no definido; conservar comportamiento existente sin imponer una nueva condición.
- Baño individual es opcional recomendado. La solicitud actual pide conservar todas las escenas y el modoindividual: incluirlo por defecto y permitir configuración posterior.
- Solo tabla de misiones p11dice radio→fin aviso, pero la escena01p3exige aviso Ypunto pinchadura: usar ambos para que no se pinche sin llegar al lugar.
- Los sustos prototipo de puerta/interior se conservan como funcionalidad libre/legado, pero el flujoHistoria debe dirigirlos y evitar la aparición extra del pasillo no presente en los PDF. Cambiar la puesta en escena según el nuevo guion es un cambio pedido, no una continuación inventada.

## Verificación mínima recomendada por cobertura

-1/2/3/4: no salto de fases; radio reanuda misma pista; pinchadura/herramientas; asignación correcta de puerta; no dispersión antes de estacionar.
-2/3/4: evento de puerta sólo con todos presentes; golpe sincronizado; control devuelto; dormitorios cumpliendo capacidad; bloqueos evitan repetir acciones para varios avances.
-2:1valijas+1bebida, nadie recibe baño;3:2valijas+1bebida;4:2valijas+1bebida+1baño.
-1:una cama, valijas primero, después cocina, luego baño, todos los pasos recorribles sin dependencias de compañeros inexistentes.
- Heladera no susto si no consumió;5opciones y sólo1seelige; cierre correcto dispara1vez; ventana también1vez.
- Tareas simultáneas y conversación personal no congelan a terceros.
- Salida/desconexión en cada barrera y tarea no crea espera eterna; documentar límites de host.
- Final exacto cuando anciana llega a su habitación; no activar preparación de asado.
-139líneas preservadas como fuente, incluyendo variantes por modo y cues; un validador puede verificar que cada escena/utterance tiene entrada implementada o pendiente explícita.
