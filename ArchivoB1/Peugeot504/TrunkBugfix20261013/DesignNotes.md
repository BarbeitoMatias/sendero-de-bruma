# TrunkBugfix20261013 — final guardado 2026-10-14

La escena principal y el prefab contienen el resultado final, comprobado mediante recarga real. `work/trunk-bugfix-20261013/FinalPersistenceVerification.json` es la lista autorizada de once bindings actuales. Body usa `VerifiedMeshes/BodyFinalCornerCoverage.asset`; tapa original usa `VerifiedMeshes/LidContinuousNativeEnamel.asset`. Los otros nueve bindings figuran en el informe.

La tarea corrige salientes junto a faros, huecos en paredes interiores, borde trasero, continuidad de tapa y pintura anterior visible en bisagras. Conserva el piso/arcos y acabado sucio previamente aprobados. No hay texturas generadas nuevas, créditos, cambios a puerta/ocupantes/E/cargo ni colliders añadidos. Art25,glass6,finish31 conservados.

Body4submeshes: original outer paint; pintura clara privada para cierre del alojamiento derecho; revestimiento interior CullBack; facetas interiores profundas CullOff. Original Body44669vertices/normals/UV0/tangents exactos; tapa original1376vertices/UV0 y2416triangles exactos. UV1/UV2 privados guardan coordenadas/normales del auto cerrado para que el esmalte no se deslice al mover tapa. No aproximar coordenadas mediante escala100: usar transforms reales y SetOpenImmediate(false).

El umbral tiene27muestras medidas contra superficie fuente:8mm dentro,3mm bajo el borde,12mm espesor. El farwall visible en perfiles altos es pared original, corroborada ocultando quarters nuevos. No bajar esa silueta por interpretación de perspectiva.

El último retoque añade once caras interiores de rincones exactas identificadas con rayos de píxeles; las caras exteriores originales siguen intactas. Separación interior0.1mm evita igualdad numérica de profundidad; no desplazamiento exterior. Los controles verdes eran sólo Play temporal, revertidos al detenerlo. La muestra inicial de rayos no cubría todos los píxeles rosa: posteriores trazados de píxeles exactos resuelven propiedad de triángulos; FinalCorner8/9 son evidencia final, no los sets Corner/Stable/CompleteCorner.

Nafta izquierda(-X) Peugeot504 sedán: manual fábrica Ref1212E, L.H.support/rear floor/fuel filler centering. Procedencia: `work/trunk-bugfix-20261013/FuelResearch.txt`, https://manualzz.com/doc/57428446/peugeot-504-coupe-1970--504-series-1970-workshop-manual . FuelFlapWhite_B/FuelHousingWhite_A izquierdos activos; FuelFlapWhite_A/FuelHousingWhite_B derechos desactivados; detalle izquierdo33tri. Fuente conservada; cierre de hueco derecho90tri y región local pintura privada. Puede distinguirse una variación tenue de pintura en el parche con iluminación lateral, coherente con un panel viejo reparado.

QA independiente PASS FinalCorner8/9/12/13/14, perfiles Seal10/11 con control de silueta, recorrido Seal_Mid25.19752° y Seal_ClosedSettled. Main verificó Saved12/11/13/14 después de recargar. Capturas bajo Assets/work/trunk-bugfix-20261013. Los Complete_* anteriores presentan regresión exterior gris y NO representan el resultado.

Prueba gameplay: prompt/handler apuntado real de E abre/cierra, carga/retirada/drop/física PASS. No afirmar prueba de tecla física inyectada: se comprobó la ruta real del handler con target/gate correcto. Informes PreparedAfterFix,Opening/ClosingAimedAction,CargoVerification y FinalMotionVerification.

Guardado acotado: once m_Mesh, dos arrays m_Materials Body/Lid, dos flags derechos m_Enabled. Sin aplicar referencias Finish ni todo el prefab. SaveScene y LoadPrefabContents/recarga PASS. Auto18,985 registros protegidos/casa6,901 exactos;797/798 archivos antiguos idénticos salvo prefab. Fuentes y FBX originales intactos.

Console groundTruth actual cero errores/advertencias, compilationFailed false; colección histórica Pipeline contiene ReadObjectThreaded on scene objects durante inspección y no se borró. Informes conservados para distinguir historial de estado actual. No errores de compilador del shader detectados. No cambios al renderer/iluminación del juego.

Reinicio comprobado por cambio de proceso Editor: assets privados persistieron, bindings recientes no guardados se recuperaron. Ahora resultado guardado/reload PASS. RecoveryCheckpoint es copia recuperable del trabajo; backup previo Backups/TrunkBugfix_Before_20261013. Helpers de aplicar/recuperar son históricos, de una sola ejecución; en particular RecoverTrunkBugfixAfterRestart representa un candidato anterior y NO debe repetirse. Continuación normal: abrir LakeStudy_02, verificar bindings finales y trabajar desde allí.
