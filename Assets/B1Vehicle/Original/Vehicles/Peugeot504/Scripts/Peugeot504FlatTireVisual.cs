using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>
    /// Deforms only the rubber of the right-front wheel. The contact patch follows
    /// the ground as the wheel rotates, while the original rim and source mesh stay intact.
    /// </summary>
    [ExecuteAlways]
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(200)]
    public sealed class Peugeot504FlatTireVisual : MonoBehaviour
    {
        public Peugeot504FlatTire flatTire;
        public Peugeot504VehicleController vehicle;
        public MeshFilter wheelMesh;
        [Tooltip("The exact original mesh reference, restored when healthy or disabled.")]
        public Mesh originalMesh;
        [Tooltip("A private readable copy of the healthy mesh. Never modified by this component.")]
        public Mesh healthyMesh;
        [Tooltip("Optional persistent preview asset used only outside Play Mode.")]
        public Mesh flatPreviewMesh;
        [Tooltip("Mostrar la forma pinchada fuera de Play")]
        public bool previewFlatInEditor = false;
        public Vector3 meshCenter;

        [Header("Rubber shape, in world metres")]
        [Min(.01f)] public float loadedRadius = .25504f;
        [Min(.01f)] public float rigidRadius = .245f;
        [Range(0f, .06f)] public float sidewallBulge = .045f;
        [Tooltip("Lower rubber shoulders sag toward the contact patch without moving the metal rim.")]
        [Range(0f, .075f)] public float lowerSidewallSag = .045f;
        [Tooltip("The collapsed lower tread spreads along the rolling direction, in world metres.")]
        [Range(0f, .04f)] public float contactPatchSpread = .016f;

        Mesh runtimeMesh;
        Mesh cachedSource;
        Vector3[] sourceVertices;
        Vector3[] sourceNormals;
        Vector4[] sourceTangents;
        Vector3[] vertices;
        Vector3[] normals;
        Vector4[] tangents;

        public Mesh ActiveRuntimeMesh => runtimeMesh;

        void OnEnable() => RefreshVisualForQA();

        void LateUpdate() => RefreshVisualForQA();

        void ResolveReferences()
        {
            if (!flatTire) flatTire = GetComponent<Peugeot504FlatTire>();
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!wheelMesh && vehicle && vehicle.frontRightVisual)
                wheelMesh = vehicle.frontRightVisual.GetComponentInChildren<MeshFilter>(true);
            if (!originalMesh && wheelMesh && wheelMesh.sharedMesh != runtimeMesh
                && wheelMesh.sharedMesh != flatPreviewMesh)
                originalMesh = wheelMesh.sharedMesh;
        }

        bool CacheGeometry()
        {
            if (!healthyMesh || !healthyMesh.isReadable || !wheelMesh) return false;
            if (cachedSource == healthyMesh && sourceVertices != null) return true;
            ReleaseRuntimeMesh();
            cachedSource = healthyMesh;
            sourceVertices = healthyMesh.vertices;
            sourceNormals = healthyMesh.normals;
            sourceTangents = healthyMesh.tangents;
            vertices = new Vector3[sourceVertices.Length];
            normals = sourceNormals.Length == sourceVertices.Length
                ? new Vector3[sourceVertices.Length] : null;
            tangents = sourceTangents.Length == sourceVertices.Length
                ? new Vector4[sourceVertices.Length] : null;
            return true;
        }

        public void RefreshVisualForQA()
        {
            ResolveReferences();
            if (!wheelMesh || !originalMesh) return;

            if (!Application.isPlaying)
            {
                // The editor only binds persistent assets, so saving cannot lose a transient mesh.
                wheelMesh.sharedMesh = previewFlatInEditor && flatTire && flatTire.IsFrontRightFlat && flatPreviewMesh
                    ? flatPreviewMesh : originalMesh;
                return;
            }

            float deflation = flatTire ? Mathf.Clamp01(flatTire.Deflation01) : 0f;
            if (deflation <= 0f)
            {
                if (wheelMesh.sharedMesh != originalMesh) wheelMesh.sharedMesh = originalMesh;
                return;
            }
            if (!CacheGeometry()) return;
            if (!runtimeMesh)
            {
                runtimeMesh = Instantiate(healthyMesh);
                runtimeMesh.name = "Peugeot504_FrontRight_Rubber_Runtime";
                runtimeMesh.hideFlags = HideFlags.HideAndDontSave;
                runtimeMesh.MarkDynamic();
            }
            Vector3 groundNormal = Vector3.up;
            if (flatTire.FrontRightCollider
                && flatTire.FrontRightCollider.GetGroundHit(out var hit))
                groundNormal = hit.normal;
            Deform(runtimeMesh, deflation, groundNormal);
            if (wheelMesh.sharedMesh != runtimeMesh) wheelMesh.sharedMesh = runtimeMesh;
        }

        /// <summary>Returns an unbound mesh for the Editor integration to save as a private asset.</summary>
        public Mesh CreateFlatPreviewMesh()
        {
            ResolveReferences();
            if (!CacheGeometry()) return null;
            var preview = Instantiate(healthyMesh);
            preview.name = "Peugeot504_FrontRight_Flat_Preview";
            preview.hideFlags = HideFlags.None;
            Deform(preview, 1f, Vector3.up);
            return preview;
        }

        void Deform(Mesh target, float amount, Vector3 groundNormal)
        {
            Matrix4x4 toWorld = wheelMesh.transform.localToWorldMatrix;
            Matrix4x4 toLocal = wheelMesh.transform.worldToLocalMatrix;
            Vector3 axle = toWorld.MultiplyVector(Vector3.right).normalized;
            Vector3 up = Vector3.ProjectOnPlane(groundNormal, axle).normalized;
            if (up.sqrMagnitude < .1f) up = Vector3.ProjectOnPlane(Vector3.up, axle).normalized;
            float radius = loadedRadius;
            if (flatTire && flatTire.HealthyRadius > 0f)
                radius = flatTire.HealthyRadius * flatTire.loadedRadiusFactor;
            // Source model units are centimetre-scaled. Use a world-size finite difference
            // to preserve the existing smooth normals and tangent basis on the bent rubber.
            float epsilon = .00025f / Mathf.Max(.001f,
                toWorld.MultiplyVector(Vector3.up).magnitude);
            for (int i = 0; i < sourceVertices.Length; i++)
            {
                Vector3 source = sourceVertices[i];
                vertices[i] = DeformedPoint(source, amount, radius, toWorld, toLocal, axle, up);
                bool unchanged = vertices[i] == source;
                if (normals != null)
                {
                    Vector3 n = sourceNormals[i];
                    if (unchanged) normals[i] = n;
                    else
                    {
                        Vector3 tangentA = Vector3.Cross(n,
                            Mathf.Abs(n.y) < .9f ? Vector3.up : Vector3.right).normalized;
                        Vector3 tangentB = Vector3.Cross(n, tangentA);
                        Vector3 a = Differential(source, tangentA, epsilon, amount, radius,
                            toWorld, toLocal, axle, up);
                        Vector3 b = Differential(source, tangentB, epsilon, amount, radius,
                            toWorld, toLocal, axle, up);
                        Vector3 deformedNormal = Vector3.Cross(a, b);
                        normals[i] = deformedNormal.sqrMagnitude > 1e-16f
                            ? deformedNormal.normalized : n;
                    }
                }
                if (tangents != null)
                {
                    Vector4 t = sourceTangents[i];
                    if (unchanged) tangents[i] = t;
                    else
                    {
                        Vector3 d = Differential(source, new Vector3(t.x, t.y, t.z),
                            epsilon, amount, radius, toWorld, toLocal, axle, up).normalized;
                        tangents[i] = new Vector4(d.x, d.y, d.z, t.w);
                    }
                }
            }
            target.vertices = vertices;
            if (normals != null) target.normals = normals;
            if (tangents != null) target.tangents = tangents;
            target.RecalculateBounds();
        }

        Vector3 Differential(Vector3 p, Vector3 direction, float epsilon, float amount,
            float radius, Matrix4x4 toWorld, Matrix4x4 toLocal, Vector3 axle, Vector3 up)
        {
            return DeformedPoint(p + direction * epsilon, amount, radius, toWorld, toLocal, axle, up)
                - DeformedPoint(p - direction * epsilon, amount, radius, toWorld, toLocal, axle, up);
        }

        Vector3 DeformedPoint(Vector3 p, float amount, float radius,
            Matrix4x4 toWorld, Matrix4x4 toLocal, Vector3 axle, Vector3 up)
        {
            Vector3 offset = toWorld.MultiplyVector(p - meshCenter);
            float axial = Vector3.Dot(offset, axle);
            Vector3 radial = offset - axle * axial;
            float r = radial.magnitude;
            // The metal rim shares this submesh. Its entire measured envelope is protected.
            if (r <= rigidRadius) return p;
            float rubber = Mathf.SmoothStep(0f, 1f,
                Mathf.InverseLerp(rigidRadius, Mathf.Max(rigidRadius + .005f, radius), r));
            float height = Vector3.Dot(radial, up);
            // Deform the lower third before it meets the ground: the shoulders droop
            // and spread, rather than merely cutting a straight line off a round tire.
            // The angular mask stays attached to the ground while the original UVs rotate.
            float lowerSidewall = Mathf.SmoothStep(0f, 1f,
                Mathf.InverseLerp(.18f, .75f, -height / Mathf.Max(.001f, r)));
            float saggedHeight = height - lowerSidewallSag * lowerSidewall;
            float collapsedHeight = Mathf.Max(-radius, saggedHeight);
            float heightDelta = collapsedHeight - height;
            Vector3 rollingDirection = Vector3.Cross(axle, up).normalized;
            float alongGround = Vector3.Dot(radial, rollingDirection);
            float spreadSign = Mathf.Clamp(alongGround / .08f, -1f, 1f);
            float sidewall = 1f - Mathf.SmoothStep(0f, 1f,
                Mathf.InverseLerp(.305f, .332f, r));
            float sideSign = Mathf.Clamp(axial / .035f, -1f, 1f);
            Vector3 worldDelta = up * (heightDelta * rubber)
                + rollingDirection * (spreadSign * contactPatchSpread * lowerSidewall * rubber)
                + axle * (sideSign * sidewallBulge * lowerSidewall * sidewall * rubber);
            return p + toLocal.MultiplyVector(worldDelta * amount);
        }

        void ReleaseRuntimeMesh()
        {
            if (!runtimeMesh) return;
            if (wheelMesh && wheelMesh.sharedMesh == runtimeMesh && originalMesh)
                wheelMesh.sharedMesh = originalMesh;
            if (Application.isPlaying) Destroy(runtimeMesh);
            else DestroyImmediate(runtimeMesh);
            runtimeMesh = null;
        }

        void OnDisable()
        {
            if (wheelMesh && originalMesh) wheelMesh.sharedMesh = originalMesh;
            ReleaseRuntimeMesh();
        }

        void OnDestroy() => ReleaseRuntimeMesh();
    }
}
