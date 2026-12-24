using UnityEngine;

namespace HorrorGame.Vehicles
{
    // The original camouflage gaiter is a separate mesh. Its base stays planted
    // in the console while its top follows the existing moving gear stick.
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(900)]
    public sealed class Peugeot504GearBoot : MonoBehaviour
    {
        public Transform gearLever;

        MeshFilter filter;
        Mesh instance;
        Vector3[] restVertices;
        Vector3[] deformedVertices;
        Vector3 leverTopLocal;
        Vector3 restTopLocal;
        float bottomZ;
        float inverseHeight;
        Vector3 lastOffset;

        void Awake()
        {
            filter = GetComponent<MeshFilter>();
            if (!filter || !filter.sharedMesh || !gearLever) return;

            instance = Instantiate(filter.sharedMesh);
            instance.name = filter.sharedMesh.name + "_RuntimeFlex";
            instance.MarkDynamic();
            filter.sharedMesh = instance;
            restVertices = instance.vertices;
            deformedVertices = new Vector3[restVertices.Length];
            var bounds = instance.bounds;
            // Imported dashboard local Z is car up; local Y is fore/aft.
            bottomZ = bounds.min.z;
            inverseHeight = 1f / Mathf.Max(.00001f, bounds.size.z);

            Vector3 topCentre = Vector3.zero;
            int topCount = 0;
            foreach (Vector3 vertex in restVertices)
                if (vertex.z >= bounds.max.z - .00005f)
                {
                    topCentre += vertex;
                    topCount++;
                }
            if (topCount == 0) return;
            restTopLocal = topCentre / topCount;
            leverTopLocal = gearLever.InverseTransformPoint(transform.TransformPoint(restTopLocal));
        }

        void LateUpdate()
        {
            if (!instance || !gearLever) return;
            // Both endpoints must be compared in the gaiter's own space. A cached
            // world point makes every metre driven look like lever deformation.
            Vector3 offset = transform.InverseTransformPoint(
                gearLever.TransformPoint(leverTopLocal)) - restTopLocal;
            if ((offset - lastOffset).sqrMagnitude < 1e-11f) return;
            lastOffset = offset;
            for (int i = 0; i < restVertices.Length; i++)
            {
                float t = Mathf.Clamp01((restVertices[i].z - bottomZ) * inverseHeight);
                float weight = t * t * (3f - 2f * t);
                deformedVertices[i] = restVertices[i] + offset * weight;
            }
            instance.vertices = deformedVertices;
            instance.RecalculateNormals();
            instance.RecalculateBounds();
        }

        void OnDestroy()
        {
            if (instance) Destroy(instance);
        }
    }
}
