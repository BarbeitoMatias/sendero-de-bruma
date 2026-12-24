# Sistema de cables con física V57 conservado

Prefab reutilizable: `BatteryChargingStation_PhysicsV57.prefab` (creado con PrefabUtility antes de simplificar la estación activa).

Conserva pinzas independientes, cables físicos V56, conexión manual y modo de mesa V57. El prefab archivado NO usa VehicleBatterySimpleCharger ni fixedInstallation. Sus mallas, materiales y scripts originales siguen presentes en el proyecto. No colocar ambas estaciones superpuestas.

Para reutilizarlo en este proyecto, instanciar este prefab con el Editor en otra escena/zona y conectar el jugador y la batería existentes. VehicleBatteryCharger sigue admitiendo la ruta original cuando simple es null. Los campos nuevos tienen valores predeterminados compatibles con el archivo.

Copia adicional de los scripts y del prefab originales: `work/charger-simple-v58-20261021/PhysicsV57_Backup.zip`. Es referencia/recuperación; no copiar los .cs duplicados dentro de Assets. Incluye BatteryChargerCablePhysics (también define BatteryChargerMainsPlug), pinzas, tubos, chispas, sesión de mesa, movimiento/interacción y pose de mano. Para trasladarlo a otro proyecto, exportar este prefab con sus dependencias desde Unity; el ZIP de fuentes no sustituye esa exportación.

La estación activa usa el prefab BatteryChargerV49_20261020/BatteryChargingStation.prefab, con tubos estáticos V58. El sistema archivado no se ejecuta en la escena principal.
