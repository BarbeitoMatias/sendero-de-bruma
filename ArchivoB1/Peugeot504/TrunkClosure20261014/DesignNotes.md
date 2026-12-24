# Cierres del baúl, tapa grafito y ancho — 2026-10-14

Resultado final guardado y recargado en `Assets/LakeStudy/ArtV2/Scenes/LakeStudy_02.unity` y `Assets/Vehicles/Peugeot504/Prefabs/Peugeot504_Vehicle.prefab`. Estado actual: rootScale(1.20,1,1); altura/largo1, mismo emplazamiento. La jerarquía completa se ensancha incluyendo carrocería, puertas, ruedas visuales, interior, puntos de interacción y asiento. Cuatro WheelCollider locales(.833333,1,1) dejan su escala mundial unitaria y radio/suspensión originales.

## Geometría y materiales

Sólo tres renderers nuevos bajo TrunkInteriorComplete20261012/TrunkClosure20261014, sin colliders. RearThresholdBridge68tri deriva límite real de RearInnerPanel activo de TrunkPolish y borde curvo de FittedThresholdCap. LeftJoinedHingeReturn57tri y RightJoinedHingeReturn53tri forman una L entre estante fijo, retorno interior de quarter y contorno de tabique enZ−1.213. Bordes medidos en DebuggerLRibbonBoundaries; quarter muestreado en proyecciónYZ. No emplear la primera pieza de bisagra colgante: no conectaba con el quarter y está sólo como historial de asset, sin binding activo.

La línea negra trasera visible en ángulo rasante es RubberSeal original: dos píxeles exactos trazados y puente físico debajo no dejan background visible. El gris claro sobre cámara inversa es estante/tabique fijo (UpperFrontBulkheadFinish), corroborado con3rayos; no confundir con tapa móvil grafito.

Cinco meshes de tapa privados cambian sólo UV de caras interiores: TrunkLid slot1, InnerLidLiner y3nervios. Mantienen malla exterior original1376v/UV0 y2416tri exactos. Materiales MAT_Lid_GraphiteWorn y MAT_Lid_GraphiteInwardOnly usan nueva textura grafito. Imagen2048 original byteexact; UV.065..935 omite borde horneado. Mapa claro/mohoso de resto de baúl aprobado permanece. Body44669v/normals/UV0/tangents exactos; nafta sóloizquierda permanece; fuentes/FBX intactos.

Textura `Textures/Lid_GraphiteEnamel_Higgsfield.png`: jobe6659628-f85c-4b3d-a850-d3b023071ac1, Seedream5Flash,0.5crédito exacto, sintrial. SHA256217CF05B75B76C09C3FC44F4B8E3C48D9C99533707F162399D3DE27B6B5A430C. Prompt y procedencia completos en work/trunk-closure-20261014/TextureProvenance.json. Intento GPTImage2.5 rechazado Requires basic plan or higher, nojob; no se compró plan. Se usó Higgsfield autorizado por usuario.

## Comprobaciones

QA visual independiente PASS Joined8/9/12/15 (huecos cerrados sin orejas), Motion_Mid25.00245°/Motion_Closed, WideDoors_Open/Closed, After10/11/13/14/16/17/18. Main revisó Saved12/8/9/15/16 tras recarga. After8/9 iniciales NO son resultado final. Veintiocho renderers de arte/seisvidrios/Finish34, primeras31refs preservadas y3nuevas; ocho bindings nuevos exactos en FinalPersistenceVerification.json.

Cuatro puertas SetOpen real y cierre real PASS; entrada/salida conductor, raíz al asientoerror0, escala mundial personaje1, errores contacto manos/pies<.000002m. Prueba acotada2s/92frames:1.0869m,3.83km/h,4ruedasgrounded,steer4.5°,upright.999843. No afirmar control físico de teclado: se ejercitaron rutas públicas de interacción apuntada/E y controles externos del vehículo. Baúl aimedAbrir/Cerrar consumidoTrue, cargo pickup/store/retrieve/drop/física PASS. Pruebas temporales restauradas al detenerPlay, incluyendo coche movido/jugador/puertas/motor.

936/937archivos previos idénticos, sólo prefab cambiado. Invariante18,980registros protegidos exactos autoriza rootScale,4WCscales yarte/taparefs; casa6,901 exactos. ConsolegroundTruth actual0errores0advertencias/compilationFailedfalse; historialPipeline de inspección contieneReadObjectThreaded on scene objects, no fue borrado. No nuevos scripts runtime ni cambios de iluminación/mundo.

Guardado acotado: ApplyAddedGameObject raíz3piezas,5m_Mesh+5m_Materials tapa, Finish34,rootScale+4WCscales. SaveScene y LoadPrefabContents/recarga PASS. Backup previo Backups/TrunkClosure_Before_20261014; RecoveryCheckpoint privado contiene copia final. HelpersBuild/Apply/Widen/Refine son de una ejecución e históricos: NO repetir sobre estado actual. Continuación normal desde escena principal guardada, verificando FinalPersistence antes de nuevos cambios.
