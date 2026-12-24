using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Renders the service lead's existing path as round rubber. No ownership or charging logic.</summary>
    [DisallowMultipleComponent, RequireComponent(typeof(MeshFilter), typeof(MeshRenderer))]
    [DefaultExecutionOrder(230)]
    public sealed class BatteryChargerCableMesh : MonoBehaviour
    {
        public LineRenderer path;
        [Range(.001f, .01f)] public float radius = .0035f;
        [Range(6, 16)] public int radialSides = 12;
        Mesh generated, authored;
        MeshFilter filter;
        Vector3[] vertices, normals;
        Vector2[] uv;
        int[] triangles;
        int rings, sides;
        Vector3[] renderPoints;
        BatteryChargerCablePhysics physics;

        void OnEnable()
        {
            if (!Application.isPlaying) return;
            filter = GetComponent<MeshFilter>();
            authored = filter.sharedMesh;
            generated = new Mesh { name = "Runtime_RoundBatteryLead" };
            generated.MarkDynamic();
            filter.sharedMesh = generated;
            RefreshVisual();
        }

        void LateUpdate() => RefreshVisual();

        public void RefreshVisual()
        {
            if (!generated || !path || path.positionCount < 2) return;
            Fill(generated);
        }

        /// <summary>One-time editor bake for the parked prefab; runtime always owns a private mesh.</summary>
        public Mesh BakeParkedMesh()
        {
            var mesh = new Mesh { name = "RoundBatteryLead_Parked" };
            Fill(mesh);
            return mesh;
        }

        void Fill(Mesh mesh)
        {
            if (!path || path.positionCount < 2) return;
            int count = (path.positionCount-1)*3+1, radial = Mathf.Clamp(radialSides, 6, 16), stride = radial + 1;
            if(renderPoints==null||renderPoints.Length!=count)renderPoints=new Vector3[count];
            if(!physics)physics=path.GetComponent<BatteryChargerCablePhysics>();
            for(int i=0;i<count;i++){
                var p=SamplePath(i/3f);
                renderPoints[i]=physics&&i>0&&i<count-1?physics.ProjectVisualPoint(p,radius):p;
            }
            bool changed = vertices == null || rings != count || sides != radial;
            if (changed)
            {
                rings = count; sides = radial;
                vertices = new Vector3[count * stride + 2 * (radial + 2)];
                normals = new Vector3[vertices.Length]; uv = new Vector2[vertices.Length];
                triangles = new int[((count - 1) * radial * 2 + radial * 2) * 3];
                int k = 0;
                for (int i = 0; i < count - 1; i++) for (int j = 0; j < radial; j++)
                {
                    int a = i * stride + j, b = a + stride, c = b + 1, d = a + 1;
                    triangles[k++] = a; triangles[k++] = c; triangles[k++] = b;
                    triangles[k++] = a; triangles[k++] = d; triangles[k++] = c;
                }
                int cap = count * stride;
                for (int end = 0; end < 2; end++) for (int j = 0; j < radial; j++)
                {
                    int center = cap + end * (radial + 2), a = center + 1 + j, b = a + 1;
                    triangles[k++] = center; triangles[k++] = end == 0 ? b : a; triangles[k++] = end == 0 ? a : b;
                }
            }
            Vector3 previousNormal = Vector3.zero, previousPoint = Point(0);
            float distance = 0;
            for (int i = 0; i < count; i++)
            {
                Vector3 p = Point(i);
                if (i > 0) distance += Vector3.Distance(previousPoint, p);
                Vector3 tangent = (Point(Mathf.Min(count - 1, i + 1)) - Point(Mathf.Max(0, i - 1))).normalized;
                if (tangent.sqrMagnitude < .1f) tangent = Vector3.forward;
                Vector3 normal = Vector3.ProjectOnPlane(previousNormal, tangent).normalized;
                if (normal.sqrMagnitude < .1f)
                    normal = Vector3.Cross(tangent, Mathf.Abs(Vector3.Dot(tangent, Vector3.up)) < .95f ? Vector3.up : Vector3.right).normalized;
                Vector3 binormal = Vector3.Cross(tangent, normal).normalized;
                for (int j = 0; j <= radial; j++)
                {
                    float angle = j * Mathf.PI * 2f / radial;
                    Vector3 radialNormal = normal * Mathf.Cos(angle) + binormal * Mathf.Sin(angle);
                    int index = i * stride + j;
                    vertices[index] = p + radialNormal * radius; normals[index] = radialNormal;
                    uv[index] = new Vector2(j / (float)radial, distance * 8f);
                }
                if (i == 0 || i == count - 1)
                {
                    int end = i == 0 ? 0 : 1, cap = count * stride + end * (radial + 2);
                    vertices[cap] = p; normals[cap] = tangent * (end == 0 ? -1 : 1); uv[cap] = Vector2.one * .5f;
                    for (int j = 0; j <= radial; j++)
                    {
                        vertices[cap + j + 1] = vertices[i * stride + j]; normals[cap + j + 1] = normals[cap];
                        uv[cap + j + 1] = new Vector2(.5f + .5f * Mathf.Cos(j*Mathf.PI*2/radial), .5f + .5f * Mathf.Sin(j*Mathf.PI*2/radial));
                    }
                }
                previousNormal = normal; previousPoint = p;
            }
            // A fresh editor bake needs indices even when these reusable buffers were already allocated.
            bool topology = changed || mesh.vertexCount != vertices.Length;
            if (topology) mesh.Clear();
            mesh.vertices = vertices; mesh.normals = normals; mesh.uv = uv;
            if (topology) mesh.triangles = triangles;
            mesh.RecalculateBounds();
        }

        Vector3 Point(int index)
        {
            return transform.InverseTransformPoint(renderPoints[index]);
        }

        Vector3 WorldPoint(int index)
        {
            Vector3 p=path.GetPosition(Mathf.Clamp(index,0,path.positionCount-1));
            if (!path.useWorldSpace) p = path.transform.TransformPoint(p);
            return p;
        }

        Vector3 SamplePath(float index)
        {
            int last=path.positionCount-1;
            if(physics && last>=4 && physics.pinTangents && (index<2f || index>last-2f)){
                bool tail=index>last-2f;
                float t=tail?(index-(last-2f))/2f:index/2f;
                Vector3 a=tail?CurvePoint(last-2):WorldPoint(0),b=tail?WorldPoint(last):CurvePoint(2);
                float length=Mathf.Min(.035f,Vector3.Distance(a,b));
                Vector3 along=(b-a).normalized*length;
                Vector3 ma=tail?along:physics.start.TransformDirection(physics.startLocalDirection).normalized*length;
                Vector3 mb=tail?-physics.end.TransformDirection(physics.endLocalDirection).normalized*length:along;
                float t2=t*t,t3=t2*t;
                return (2*t3-3*t2+1)*a+(t3-2*t2+t)*ma+(-2*t3+3*t2)*b+(t3-t2)*mb;
            }
            return CurvePoint(index);
        }

        Vector3 CurvePoint(float index)
        {
            // Approximate the flexible lead with a C2 curve instead of forcing
            // the rubber through every discrete contact hinge.
            int first=Mathf.FloorToInt(index);
            float t=index-first,t2=t*t,t3=t2*t,one=1-t;
            Vector3 smooth=(WorldPoint(first-1)*(one*one*one)
                +WorldPoint(first)*(3*t3-6*t2+4)
                +WorldPoint(first+1)*(-3*t3+3*t2+3*t+1)
                +WorldPoint(first+2)*t3)/6f;
            return smooth;
        }

        void OnDisable()
        {
            if (filter && generated) filter.sharedMesh = authored;
            if (!generated) return;
            if (Application.isPlaying) Destroy(generated); else DestroyImmediate(generated);
            generated = null;
        }
    }
}
