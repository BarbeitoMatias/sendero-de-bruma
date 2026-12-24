# Auto completo: ubicación y uso

## Qué se transfiere

El proyecto incluye la escena serializada y los recursos del Peugeot 504: mallas, texturas, materiales, sonidos, clips, componentes físicos, controles de ocupantes y sistemas de mantenimiento. La transferencia conserva todos los archivos presentes del proyecto Sendero de Bruma. Además, `ArchivoB1/Peugeot504` contiene la carpeta original completa disponible del auto B1, con 51 scripts y sus variantes históricas. Esta carpeta de referencia no se importa automáticamente en Unity; la versión jugable sigue en la escena principal.

| Sistema | Componentes principales |
| --- | --- |
| Conducción | Peugeot504VehicleController, WheelColliders, Peugeot504ParkedStability |
| Ocupantes e interacción | Peugeot504OccupantSystem, Peugeot504RayInteractable, Peugeot504OpeningGesture |
| Pinchadura | Peugeot504FlatTire, Peugeot504FlatTireVisual, VehicleBlowoutSequence |
| Cambio de rueda | VehicleWheelService, VehicleWheelItem, VehicleWheelSocket, VehicleWheelTool, VehicleWheelToolDock |
| Gato | VehicleJackLift, VehicleHydraulicJackVisual |
| Batería | VehicleBatteryItem, VehicleBatterySocket, VehicleBatteryStoryTest |
| Cargadores y pinzas | VehicleBatteryCharger, VehicleBatterySimpleCharger, VehicleBatteryChargerPower, BatteryChargerCablePhysics, BatteryChargerClamp |
| Puertas y carrocería | Peugeot504DoorController, Peugeot504HoodController, Peugeot504TrunkController, Peugeot504ManualWindows |
| Tablero y luces | Peugeot504DashboardControls, Peugeot504DashboardButton, Peugeot504InstrumentCluster, Peugeot504RearLights |
| Sonido | Peugeot504Horn, Peugeot504Stereo y el adaptador de audio de motor en B1Vehicle/Integration |
| Online | Assets/B1Vehicle/Original/Online y Assets/Sendero/Story/Network |

Las propiedades guardadas en la escena pueden diferir de los valores iniciales escritos en un script; Unity utiliza los valores serializados de cada componente.

## Probarlo

Abrir la escena principal, entrar en Play y elegir **Exploración libre (sin historia)** para probar el auto sin restricciones narrativas. Apuntar a puertas, asiento, baúl, capó o herramientas y seguir los avisos de interacción. La historia oculta herramientas de mantenimiento mientras prepara su secuencia de búsqueda de ayuda.

Para revisar la batería en Editor o en una compilación Development, `VehicleBatteryStoryTest` conserva una prueba de descarga con **F7** si su opción `enableHotkey` está habilitada. En historia esa opción se deshabilita intencionalmente. No se alteró su configuración para esta publicación.

## Llevarlo a otro proyecto

La forma más segura de conservar todo es clonar y abrir este proyecto completo. Para una exportación selectiva futura, seleccionar el auto y los elementos asociados de la escena, crear un prefab y exportarlo desde Unity con sus dependencias. Revisar además jugador, sistema de interacción, audio, manos, puntos de montaje, herramientas, cargador y scripts de red. Un prefab aislado sin esos sistemas no garantiza que las mecánicas funcionen.

No se sustituyeron componentes ni se cambiaron parámetros de conducción durante la preparación para GitHub. La comprobación de esta transferencia verifica archivos y referencias, no vuelve a certificar cada mecánica en Play.
