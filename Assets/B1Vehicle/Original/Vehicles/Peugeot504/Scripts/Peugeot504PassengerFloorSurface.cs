using System;
using System.Collections.Generic;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    // Geometry only: DriverPose remains the sole owner of the character bones.
    internal sealed class Peugeot504PassengerFloorSurface : IDisposable
    {
        struct Triangle { public Vector3 a, b, c; public float inverseDet; }
        const int Columns = 32, Rows = 48;
        readonly Transform car;
        readonly List<Triangle> triangles = new List<Triangle>();
        readonly List<int>[] bins = new List<int>[Columns * Rows];
        readonly List<Vector3> feetVertices = new List<Vector3>(600);
        readonly float minX, maxX, minZ, maxZ;
        Mesh weightsMesh;
        BoneWeight[] feetWeights;

        public Peugeot504PassengerFloorSurface(Transform car)
        {
            this.car = car;
            minX = -.65f * Mathf.Abs(car.lossyScale.x);
            maxX = .65f * Mathf.Abs(car.lossyScale.x);
            minZ = -.9f * Mathf.Abs(car.lossyScale.z);
            maxZ = .15f * Mathf.Abs(car.lossyScale.z);
            MeshFilter body = null;
            foreach (MeshFilter candidate in car.GetComponentsInChildren<MeshFilter>(true))
                if (candidate.name == "Body" && candidate.gameObject.activeInHierarchy &&
                    candidate.sharedMesh && candidate.sharedMesh.vertexCount > 10000)
                { body = candidate; break; }
            if (!body || !body.sharedMesh.isReadable) return;
            Vector3[] vertices = body.sharedMesh.vertices;
            Quaternion inverseHeading = Quaternion.Inverse(car.rotation);
            for (int i = 0; i < vertices.Length; i++)
                vertices[i] = inverseHeading * (body.transform.TransformPoint(vertices[i]) - car.position);
            int[] indices = body.sharedMesh.triangles;
            for (int i = 0; i < indices.Length; i += 3)
            {
                Vector3 a = vertices[indices[i]], b = vertices[indices[i + 1]], c = vertices[indices[i + 2]];
                Vector3 center = (a + b + c) / 3f;
                Vector3 normal = Vector3.Cross(b - a, c - a).normalized;
                if (center.y < .1f || center.y > .45f || center.z < minZ || center.z > maxZ ||
                    center.x < minX || center.x > maxX || normal.y < .5f) continue;
                float det = (b.x - a.x) * (c.z - a.z) - (c.x - a.x) * (b.z - a.z);
                if (Mathf.Abs(det) < 1e-10f) continue;
                int index = triangles.Count;
                triangles.Add(new Triangle { a = a, b = b, c = c, inverseDet = 1f / det });
                int x0 = Column(Mathf.Min(a.x, Mathf.Min(b.x, c.x)));
                int x1 = Column(Mathf.Max(a.x, Mathf.Max(b.x, c.x)));
                int z0 = Row(Mathf.Min(a.z, Mathf.Min(b.z, c.z)));
                int z1 = Row(Mathf.Max(a.z, Mathf.Max(b.z, c.z)));
                for (int z = z0; z <= z1; z++) for (int x = x0; x <= x1; x++)
                {
                    int cell = z * Columns + x;
                    if (bins[cell] == null) bins[cell] = new List<int>();
                    bins[cell].Add(index);
                }
            }
        }

        int Column(float x) => Mathf.Clamp((int)((x - minX) / (maxX - minX) * Columns), 0, Columns - 1);
        int Row(float z) => Mathf.Clamp((int)((z - minZ) / (maxZ - minZ) * Rows), 0, Rows - 1);

        bool Height(float x, float z, out float height)
        {
            height = float.NegativeInfinity;
            if (x < minX || x > maxX || z < minZ || z > maxZ) return false;
            List<int> cell = bins[Row(z) * Columns + Column(x)];
            if (cell == null) return false;
            foreach (int index in cell)
            {
                Triangle t = triangles[index];
                float u = ((x - t.a.x) * (t.c.z - t.a.z) - (t.c.x - t.a.x) * (z - t.a.z)) * t.inverseDet;
                float v = ((t.b.x - t.a.x) * (z - t.a.z) - (x - t.a.x) * (t.b.z - t.a.z)) * t.inverseDet;
                if (u < -.00001f || v < -.00001f || u + v > 1.00001f) continue;
                height = Mathf.Max(height, t.a.y + u * (t.b.y - t.a.y) + v * (t.c.y - t.a.y));
            }
            return !float.IsNegativeInfinity(height);
        }

        // Fits a physical footprint rather than sampling the lowest vertex of the car.
        // On no coverage the caller retains its existing serialized fallback pose.
        public bool FrameAt(Vector3 ballWorld, Quaternion heading, out Vector3 ballContact, out Quaternion soleRotation)
        {
            ballContact = ballWorld; soleRotation = heading;
            if (!car) return false;
            Quaternion inverse = Quaternion.Inverse(car.rotation);
            Vector3 ball = inverse * (ballWorld - car.position);
            if (!Height(ball.x, ball.z, out float centerHeight)) return false;
            float sumX = 0, sumZ = 0, sumY = 0, sumXX = 0, sumZZ = 0, sumXZ = 0, sumXY = 0, sumZY = 0;
            int count = 0;
            for (int ix = -1; ix <= 1; ix++) for (int iz = 0; iz < 5; iz++)
            {
                float dx = ix * .035f, dz = -.16f + iz * .0675f;
                if (!Height(ball.x + dx, ball.z + dz, out float y)) continue;
                sumX += dx; sumZ += dz; sumY += y; sumXX += dx * dx; sumZZ += dz * dz;
                sumXZ += dx * dz; sumXY += dx * y; sumZY += dz * y; count++;
            }
            float slopeX = 0, slopeZ = 0;
            if (count >= 5)
            {
                float xx = sumXX - sumX * sumX / count, zz = sumZZ - sumZ * sumZ / count;
                float xz = sumXZ - sumX * sumZ / count;
                float xy = sumXY - sumX * sumY / count, zy = sumZY - sumZ * sumY / count;
                float det = xx * zz - xz * xz;
                if (Mathf.Abs(det) > 1e-10f) { slopeX = (xy * zz - zy * xz) / det; slopeZ = (zy * xx - xy * xz) / det; }
            }
            Vector3 normalWorld = car.rotation * new Vector3(-slopeX, 1f, -slopeZ).normalized;
            Vector3 tangentForward = Vector3.ProjectOnPlane(heading * Vector3.forward, normalWorld).normalized;
            if (tangentForward.sqrMagnitude < .5f) return false;
            soleRotation = Quaternion.LookRotation(tangentForward, normalWorld);
            ball.y = centerHeight;
            ballContact = car.position + car.rotation * ball;
            return true;
        }

        // Call after SolveContact and BakeMesh(bakedFeet, true). The leg-chain root
        // includes imported leg_twist shoe vertices as well as foot/toe weights.
        public float GetRequiredLift(Mesh bakedFeet, SkinnedMeshRenderer feet, Transform legChainRoot,
            float margin, out int verticesChecked)
        {
            verticesChecked = 0;
            if (!car || !feet || !legChainRoot || !bakedFeet) return 0f;
            if (weightsMesh != feet.sharedMesh) { weightsMesh = feet.sharedMesh; feetWeights = weightsMesh.boneWeights; }
            bakedFeet.GetVertices(feetVertices);
            Quaternion inverse = Quaternion.Inverse(car.rotation);
            Transform[] bones = feet.bones;
            float lift = 0f;
            int count = Mathf.Min(feetVertices.Count, feetWeights.Length);
            for (int i = 0; i < count; i++)
            {
                BoneWeight w = feetWeights[i]; int index = w.boneIndex0; float weight = w.weight0;
                if (w.weight1 > weight) { index = w.boneIndex1; weight = w.weight1; }
                if (w.weight2 > weight) { index = w.boneIndex2; weight = w.weight2; }
                if (w.weight3 > weight) index = w.boneIndex3;
                if (index < 0 || index >= bones.Length || !bones[index] ||
                    (bones[index] != legChainRoot && !bones[index].IsChildOf(legChainRoot))) continue;
                Vector3 point = inverse * (feet.transform.TransformPoint(feetVertices[i]) - car.position);
                if (!Height(point.x, point.z, out float floorY)) continue;
                verticesChecked++;
                lift = Mathf.Max(lift, floorY + margin - point.y);
            }
            return lift;
        }

        public void Dispose()
        {
            triangles.Clear(); Array.Clear(bins, 0, bins.Length); feetVertices.Clear(); feetWeights = null; weightsMesh = null;
        }
    }
}
