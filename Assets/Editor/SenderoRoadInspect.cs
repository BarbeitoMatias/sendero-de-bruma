using System;using System.IO;using System.Linq;using UnityEngine;using UnityEditor;
namespace Sendero { public static partial class Tools {
 [Serializable]class RoadInfo{public Vector3[] vertices;public Vector2[] uv;public int[] triangles;public int count;public Bounds bounds;}
 [MenuItem("Sendero/Inspeccionar asfalto original")]
 public static string RoadData(){var m=AssetDatabase.LoadAssetAtPath<Mesh>("Assets/Mesh/ER Road Mesh.asset");var r=new RoadInfo{vertices=m.vertices.Take(60).ToArray(),uv=m.uv.Take(60).ToArray(),triangles=m.triangles.Take(90).ToArray(),count=m.vertexCount,bounds=m.bounds};File.WriteAllText(Path.Combine(Dir,"road-source.json"),JsonUtility.ToJson(r,true));return "Road geometry inspected";}
 }}
