using UnityEngine;

namespace HorrorGame.Vehicles
{
    // Keep the lower end of the moving shaft inside the console throughout
    // the handbrake arc. The grip and its hand-contact geometry stay rigid.
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(900)]
    public sealed class Peugeot504HandbrakeShaft : MonoBehaviour
    {
        public Peugeot504VehicleController vehicle;

        MeshFilter filter;
        Mesh instance;
        Vector3[] restVertices;
        Vector3[] movedVertices;
        Vector3 capCentreLocal;
        Vector3 anchorCarLocal;
        float[] shaftWeights;
        Vector3 lastDelta = new Vector3(float.PositiveInfinity, 0f, 0f);

        void Awake()
        {
            filter = GetComponent<MeshFilter>();
            if (!filter || !filter.sharedMesh || !vehicle) return;
            instance = Instantiate(filter.sharedMesh);
            instance.name = filter.sharedMesh.name + "_RuntimeHinge";
            instance.MarkDynamic();
            filter.sharedMesh = instance;
            restVertices = instance.vertices;
            movedVertices = new Vector3[restVertices.Length];
            shaftWeights = new float[restVertices.Length];
            float capY = float.NegativeInfinity;
            foreach (Vector3 vertex in restVertices)
                if (vertex.z >= .00008f && vertex.z <= .00036f && vertex.y > -.00145f)
                    capY = Mathf.Max(capY, vertex.y);
            if (float.IsNegativeInfinity(capY)) return;
            int capCount = 0;
            for (int i = 0; i < restVertices.Length; i++)
            {
                Vector3 vertex = restVertices[i];
                if (vertex.z < .00008f || vertex.z > .00036f || vertex.y < -.00145f) continue;
                if (Mathf.Abs(vertex.y - capY) < .000001f)
                {
                    capCentreLocal += vertex;
                    capCount++;
                }
                float t = Mathf.Clamp01((vertex.y + .00145f) / .00085f);
                shaftWeights[i] = t * t * (3f - 2f * t);
            }
            if (capCount == 0) return;
            capCentreLocal /= capCount;
            anchorCarLocal = vehicle.transform.InverseTransformPoint(transform.TransformPoint(capCentreLocal));
        }

        void LateUpdate()
        {
            if (!instance || !vehicle) return;
            Vector3 fixedAnchor = vehicle.transform.TransformPoint(anchorCarLocal);
            Vector3 delta = transform.InverseTransformPoint(fixedAnchor) - capCentreLocal;
            if ((delta - lastDelta).sqrMagnitude < 1e-12f) return;
            lastDelta = delta;
            for (int i = 0; i < restVertices.Length; i++)
                movedVertices[i] = restVertices[i] + delta * shaftWeights[i];
            instance.vertices = movedVertices;
            instance.RecalculateNormals();
            instance.RecalculateBounds();
        }

        void OnDestroy()
        {
            if (instance) Destroy(instance);
        }
    }
}
