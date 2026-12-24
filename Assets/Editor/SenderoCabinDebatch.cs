// New editor conversion: separates only the original static-batch vertex/index ranges.
// No modeled geometry is invented. Scene object names, transforms and original meshes are preserved.
using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine.SceneManagement;
using Unity.Collections;
namespace Sendero {
 public static class CabinDebatch {
  class Item {public MeshRenderer renderer;public MeshFilter filter;public int first,count;public Transform root;}
  [Serializable]class Row {public string objectPath,sourceMesh,newMesh;public int firstSubmesh,submeshCount,vertices;public float maximumWorldVertexError;}
  [Serializable]class Report {public string scene,origin;public List<Row> objects=new List<Row>();}
  static string Hierarchy(Transform t)=>t.parent?Hierarchy(t.parent)+"/"+t.name:t.name;
  public static string Run(string destinationFolder=null){
   if(EditorApplication.isPlaying)throw new Exception("Stop Play first");var scene=SceneManager.GetActiveScene();var evidence=Tools.Dir;
   var backup=Path.Combine(evidence,"Before-StaticBatchSeparation",scene.name+".unity");Directory.CreateDirectory(Path.GetDirectoryName(backup));if(!File.Exists(backup))File.Copy(scene.path,backup);
   var items=new List<Item>();foreach(var root in scene.GetRootGameObjects())foreach(var renderer in root.GetComponentsInChildren<MeshRenderer>(true)){var so=new SerializedObject(renderer);var b=so.FindProperty("m_StaticBatchInfo");if(b==null||b.FindPropertyRelative("subMeshCount").intValue<=0)continue;var filter=renderer.GetComponent<MeshFilter>();if(!filter||!filter.sharedMesh)throw new Exception("Missing batched mesh "+renderer.name);items.Add(new Item{renderer=renderer,filter=filter,first=b.FindPropertyRelative("firstSubMesh").intValue,count=b.FindPropertyRelative("subMeshCount").intValue,root=so.FindProperty("m_StaticBatchRoot").objectReferenceValue as Transform});}
   var report=new Report{scene=scene.name,origin="Original combined vertex/index data, selected original submeshes; inverse original object transform for editable local coordinates"};
   var folder=destinationFolder??("Assets/ScratchCabin/SeparatedStaticMeshes/"+scene.name);Directory.CreateDirectory(folder);AssetDatabase.Refresh();int number=0;
   AssetDatabase.StartAssetEditing();try { foreach(var group in items.GroupBy(i=>i.filter.sharedMesh)){
    var source=group.Key;using(var dataArray=MeshUtility.AcquireReadOnlyMeshData(source)){
     var data=dataArray[0];int n=data.vertexCount;using(var positions=new NativeArray<Vector3>(n,Allocator.Temp)){data.GetVertices(positions);
      var normals=data.HasVertexAttribute(VertexAttribute.Normal)?new NativeArray<Vector3>(n,Allocator.Temp):default(NativeArray<Vector3>);if(normals.IsCreated)data.GetNormals(normals);
      var tangents=data.HasVertexAttribute(VertexAttribute.Tangent)?new NativeArray<Vector4>(n,Allocator.Temp):default(NativeArray<Vector4>);if(tangents.IsCreated)data.GetTangents(tangents);
      var colors=data.HasVertexAttribute(VertexAttribute.Color)?new NativeArray<Color>(n,Allocator.Temp):default(NativeArray<Color>);if(colors.IsCreated)data.GetColors(colors);
      var uvs=new Dictionary<int,NativeArray<Vector4>>();for(int channel=0;channel<8;channel++)if(data.HasVertexAttribute((VertexAttribute)((int)VertexAttribute.TexCoord0+channel))){var uv=new NativeArray<Vector4>(n,Allocator.Temp);data.GetUVs(channel,uv);uvs[channel]=uv;}
      foreach(var item in group){
       if(item.first+item.count>data.subMeshCount)throw new Exception("Original submesh range invalid: "+item.renderer.name);
       var originalIndices=new List<int[]>();var used=new HashSet<int>();for(int i=0;i<item.count;i++){var sub=data.GetSubMesh(item.first+i);using(var indices=new NativeArray<int>(sub.indexCount,Allocator.Temp)){data.GetIndices(indices,item.first+i,true);var original=indices.ToArray();originalIndices.Add(original);foreach(int index in original)used.Add(index);}}
       var vertexIndices=used.OrderBy(i=>i).ToArray();var remap=vertexIndices.Select((index,newIndex)=>new{index,newIndex}).ToDictionary(x=>x.index,x=>x.newIndex);
       var batchToWorld=item.root?item.root.localToWorldMatrix:Matrix4x4.identity;var matrix=item.renderer.transform.worldToLocalMatrix*batchToWorld;var normalMatrix=matrix.inverse.transpose;
       var mesh=new Mesh{name=item.renderer.name+" (original separated batch)",indexFormat=vertexIndices.Length>65535?IndexFormat.UInt32:IndexFormat.UInt16};mesh.vertices=vertexIndices.Select(i=>matrix.MultiplyPoint3x4(positions[i])).ToArray();
       if(normals.IsCreated)mesh.normals=vertexIndices.Select(i=>normalMatrix.MultiplyVector(normals[i]).normalized).ToArray();
       if(tangents.IsCreated)mesh.tangents=vertexIndices.Select(i=>{var t=tangents[i];var v=matrix.MultiplyVector(new Vector3(t.x,t.y,t.z)).normalized;return new Vector4(v.x,v.y,v.z,t.w*Mathf.Sign(matrix.determinant));}).ToArray();
       if(colors.IsCreated)mesh.colors=vertexIndices.Select(i=>colors[i]).ToArray();
       foreach(var uv in uvs){int dimension=data.GetVertexAttributeDimension((VertexAttribute)((int)VertexAttribute.TexCoord0+uv.Key));if(dimension==2)mesh.SetUVs(uv.Key,vertexIndices.Select(i=>new Vector2(uv.Value[i].x,uv.Value[i].y)).ToList());else if(dimension==3)mesh.SetUVs(uv.Key,vertexIndices.Select(i=>new Vector3(uv.Value[i].x,uv.Value[i].y,uv.Value[i].z)).ToList());else mesh.SetUVs(uv.Key,vertexIndices.Select(i=>uv.Value[i]).ToList());}
       mesh.subMeshCount=item.count;for(int i=0;i<item.count;i++)mesh.SetIndices(originalIndices[i].Select(index=>remap[index]).ToArray(),data.GetSubMesh(item.first+i).topology,i,false);mesh.RecalculateBounds();
       float maxError=0;var local=mesh.vertices;for(int i=0;i<local.Length;i++)maxError=Mathf.Max(maxError,Vector3.Distance(item.renderer.transform.TransformPoint(local[i]),batchToWorld.MultiplyPoint3x4(positions[vertexIndices[i]])));
       if(maxError>0.002f)throw new Exception("Vertex roundtrip mismatch "+item.renderer.name+" "+maxError);
       var asset=folder+"/"+(number++).ToString("D5")+".asset";if(File.Exists(asset))throw new Exception("Refusing overwrite "+asset);AssetDatabase.CreateAsset(mesh,asset);item.filter.sharedMesh=mesh;
       var rendererObject=new SerializedObject(item.renderer);rendererObject.FindProperty("m_StaticBatchInfo.firstSubMesh").intValue=0;rendererObject.FindProperty("m_StaticBatchInfo.subMeshCount").intValue=0;rendererObject.FindProperty("m_StaticBatchRoot").objectReferenceValue=null;rendererObject.ApplyModifiedPropertiesWithoutUndo();
       var flags=GameObjectUtility.GetStaticEditorFlags(item.renderer.gameObject);GameObjectUtility.SetStaticEditorFlags(item.renderer.gameObject,flags&~StaticEditorFlags.BatchingStatic);EditorUtility.SetDirty(item.filter);
       report.objects.Add(new Row{objectPath=Hierarchy(item.renderer.transform),sourceMesh=AssetDatabase.GetAssetPath(source),newMesh=asset,firstSubmesh=item.first,submeshCount=item.count,vertices=vertexIndices.Length,maximumWorldVertexError=maxError});
      }
      foreach(var uv in uvs.Values)uv.Dispose();if(normals.IsCreated)normals.Dispose();if(tangents.IsCreated)tangents.Dispose();if(colors.IsCreated)colors.Dispose();
     }
    }
   }
   }finally{AssetDatabase.StopAssetEditing();}
   EditorSceneManager.MarkSceneDirty(scene);EditorSceneManager.SaveScene(scene);AssetDatabase.SaveAssets();File.WriteAllText(Path.Combine(evidence,"static-batch-separation-"+scene.name+".json"),JsonUtility.ToJson(report,true));return "Separated "+report.objects.Count+" original batched renderers; world vertices verified within 0.002 units.";
  }
 }
}
