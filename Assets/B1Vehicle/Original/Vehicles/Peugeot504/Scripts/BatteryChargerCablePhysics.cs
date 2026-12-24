using System.Collections.Generic;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>One PhysX chain owns both the flexible lead and the load at its actual lug.</summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(220)]
    public sealed class BatteryChargerCablePhysics : MonoBehaviour
    {
        public LineRenderer path;
        public Transform start, end;
        public Transform[] ignoredRoots;
        public LayerMask collisionMask = ~0;
        [Range(13,97)] public int particleCount=49;
        [Range(.001f,.015f)] public float radius=.0035f;
        [Min(0f)] public float cableLength;
        [Range(6,32)] public int constraintIterations=18;
        [Min(0f)] public float velocityDamping=2.5f;
        [Range(0f,1f)] public float contactFriction=.45f;
        [Range(0f,.2f)] public float bendStiffness=.025f;
        public bool pinTangents=true;
        public Vector3 startLocalDirection=Vector3.back,endLocalDirection=Vector3.back;
        public Vector3 gravity=new Vector3(0,-9.81f,0);
        static readonly List<CapsuleCollider> cableShapes=new List<CapsuleCollider>();
        public static bool IsCableCollider(Collider c)=>c is CapsuleCollider capsule&&cableShapes.Contains(capsule);
        readonly Collider[] nearby=new Collider[128];
        Rigidbody[] links;
        CapsuleCollider[] shapes;
        Rigidbody anchor, endBody;
        ConfigurableJoint endJoint;
        GameObject chainRoot,probeRoot;
        SphereCollider probe;
        PhysicMaterial rubber;
        Vector3[] positions,previous;
        float measuredRestLength,segmentLength;
        Transform playerRoot;
        bool initialized;
        public float RestLength {get;private set;}
        public float CurrentLength {get;private set;}
        public float MaxSegmentStretch {get;private set;}
        public int ContactCount {get;private set;}
        public bool BroadphaseOverflow {get;private set;}
        public Vector3 EndTensionCorrection=>Vector3.zero;
        public float Extension=>Mathf.Max(0,CurrentLength-RestLength);
        public bool IsTaut=>start&&end&&(end.position-start.position).magnitude>=RestLength*.97f;
        public bool IsSleeping {get{if(links==null)return false;foreach(var b in links)if(b&&!b.IsSleeping())return false;return true;}}
        public float ParticleSpeed {get;private set;}
        public int ParticleCount=>positions==null?0:positions.Length;
        public Vector3 GetParticlePosition(int i)=>positions==null?Vector3.zero:positions[Mathf.Clamp(i,0,positions.Length-1)];
        void OnEnable(){initialized=false;}
        public void ResetSimulation(){Cleanup();if(Application.isPlaying)Initialize();}
        // The native end joint is the sole tension owner. Kept for existing free-prop callers.
        public void ApplyEndLoad(Rigidbody body){}
        static Vector3 BendTorque(Vector3 from,Vector3 to,float stiffness)
        {
            Vector3 axis=Vector3.Cross(from,to);float sine=axis.magnitude;
            return sine>.00001f?axis*(Mathf.Atan2(sine,Vector3.Dot(from,to))*stiffness/sine):Vector3.zero;
        }
        static Quaternion Along(Vector3 delta)=>delta.sqrMagnitude>.0000001f?Quaternion.FromToRotation(Vector3.up,delta.normalized):Quaternion.identity;
        ConfigurableJoint Joint(Rigidbody link,Rigidbody connected,Vector3 local,Vector3 connectedLocal)
        {
            var j=link.gameObject.AddComponent<ConfigurableJoint>();j.autoConfigureConnectedAnchor=false;
            j.connectedBody=connected;j.anchor=local;j.connectedAnchor=connectedLocal;
            j.xMotion=j.yMotion=j.zMotion=ConfigurableJointMotion.Locked;
            j.angularXMotion=j.angularYMotion=j.angularZMotion=ConfigurableJointMotion.Free;
            j.enableCollision=false;j.enablePreprocessing=true;
            j.projectionMode=JointProjectionMode.PositionAndRotation;j.projectionDistance=.0005f;j.projectionAngle=180;
            return j;
        }
        bool Initialize()
        {
            if(!path||!start||!end||path.positionCount<2)return false;
            var seed=new Vector3[path.positionCount];float measured=0;
            for(int i=0;i<seed.Length;i++)seed[i]=path.useWorldSpace?path.GetPosition(i):path.transform.TransformPoint(path.GetPosition(i));
            Vector3 startShift=start.position-seed[0],endShift=end.position-seed[seed.Length-1];
            for(int i=0;i<seed.Length;i++){seed[i]+=Vector3.Lerp(startShift,endShift,i/(float)(seed.Length-1));if(i>0)measured+=Vector3.Distance(seed[i-1],seed[i]);}
            if(measuredRestLength<.001f)measuredRestLength=Mathf.Max(measured,Vector3.Distance(start.position,end.position)*1.02f);
            RestLength=Mathf.Max(.025f,cableLength>.001f?cableLength:measuredRestLength);
            // Give slack its actual arc length before enabling locked joints. A
            // compressed straight seed makes the chain eject itself at startup.
            if(measured<RestLength*.995f){
                var original=(Vector3[])seed.Clone();float low=0,high=RestLength;
                for(int attempt=0;attempt<18;attempt++){
                    float amplitude=(low+high)*.5f;measured=0;
                    for(int i=0;i<seed.Length;i++){float t=i/(float)(seed.Length-1);seed[i]=original[i]+Vector3.up*(Mathf.Sin(t*Mathf.PI)*amplitude);if(i>0)measured+=Vector3.Distance(seed[i-1],seed[i]);}
                    if(measured<RestLength)low=amplitude;else high=amplitude;
                }
            }
            int count=Mathf.Clamp(Mathf.CeilToInt(RestLength/.04f),16,26);segmentLength=RestLength/count;
            var points=new Vector3[count+1];
            int source=1;float walked=0;
            for(int i=0;i<=count;i++){float target=measured*i/count;while(source<seed.Length-1&&walked+Vector3.Distance(seed[source-1],seed[source])<target){walked+=Vector3.Distance(seed[source-1],seed[source]);source++;}float length=Vector3.Distance(seed[source-1],seed[source]);points[i]=Vector3.Lerp(seed[source-1],seed[source],length>.000001f?(target-walked)/length:0);}
            points[0]=start.position;points[count]=end.position;
            playerRoot=FindAnyObjectByType<LakeFirstPerson>()?.transform.root;
            endBody=end.GetComponentInParent<Rigidbody>();if(!endBody)return false;
            endBody.solverIterations=Mathf.Max(endBody.solverIterations,96);endBody.solverVelocityIterations=Mathf.Max(endBody.solverVelocityIterations,32);
            chainRoot=new GameObject("BatteryCable_NativeChain");
            var ag=new GameObject("StartAnchor");ag.transform.SetParent(chainRoot.transform);ag.transform.position=start.position;
            anchor=ag.AddComponent<Rigidbody>();anchor.isKinematic=true;anchor.useGravity=false;
            rubber=new PhysicMaterial("BatteryLead_Rubber_Runtime"){dynamicFriction=.45f,staticFriction=.65f,bounciness=0,frictionCombine=PhysicMaterialCombine.Average};
            links=new Rigidbody[count];shapes=new CapsuleCollider[count];
            var ignored=new List<Collider>();
            if(playerRoot)ignored.AddRange(playerRoot.GetComponentsInChildren<Collider>(true));
            foreach(var other in Object.FindObjectsOfType<Collider>())if((collisionMask.value & (1 << other.gameObject.layer))==0)ignored.Add(other);
            ignored.AddRange(endBody.GetComponentsInChildren<Collider>(true));
            if(ignoredRoots!=null)foreach(var root in ignoredRoots)if(root)ignored.AddRange(root.GetComponentsInChildren<Collider>(true));
            for(int i=0;i<count;i++){
                var g=new GameObject("CableLink_"+i){layer=2};g.transform.SetParent(chainRoot.transform);
                g.transform.SetPositionAndRotation((points[i]+points[i+1])*.5f,Along(points[i+1]-points[i]));
                var shape=g.AddComponent<CapsuleCollider>();shape.direction=1;shape.radius=radius;shape.height=segmentLength+2*radius;shape.sharedMaterial=rubber;shape.contactOffset=.001f;// Unity2021: layer exclusion is preserved through explicit ignored collision pairs below.
                var body=g.AddComponent<Rigidbody>();body.mass=.01f;body.drag=1.2f;body.angularDrag=8f;body.solverIterations=96;body.solverVelocityIterations=32;body.maxDepenetrationVelocity=1f;body.maxAngularVelocity=12f;body.sleepThreshold=.001f;
                // A round lead has no visible twist frame. Use an isotropic joint
                // inertia so tiny axial contact inertia cannot dominate its positional solve.
                body.inertiaTensor=Vector3.one*(body.mass*segmentLength*segmentLength*2f);
                body.interpolation=RigidbodyInterpolation.Interpolate;body.collisionDetectionMode=CollisionDetectionMode.ContinuousDynamic;
                links[i]=body;shapes[i]=shape;
                foreach(var other in cableShapes)if(other)Physics.IgnoreCollision(shape,other);
                foreach(var other in ignored)if(other)Physics.IgnoreCollision(shape,other);
                cableShapes.Add(shape);
                Joint(body,i==0?anchor:links[i-1],Vector3.down*segmentLength*.5f,i==0?Vector3.zero:Vector3.up*segmentLength*.5f);
            }
            endJoint=Joint(endBody,links[count-1],endBody.transform.InverseTransformPoint(end.position),Vector3.up*segmentLength*.5f);
            // Equalize the terminal load in this joint solve without changing the
            // prop mass used for gravity, collisions, or ordinary pickup.
            endJoint.massScale=Mathf.Clamp(endBody.mass/.01f,1f,10f);
            probeRoot=new GameObject("BatteryCable_CollisionProbe"){hideFlags=HideFlags.HideAndDontSave,layer=2};probeRoot.transform.position=Vector3.down*10000;
            probe=probeRoot.AddComponent<SphereCollider>();probe.isTrigger=true;probe.radius=radius;
            positions=new Vector3[count*2+1];previous=new Vector3[positions.Length];path.useWorldSpace=true;path.positionCount=positions.Length;
            initialized=true;ReadPath();System.Array.Copy(positions,previous,positions.Length);Physics.SyncTransforms();return true;
        }
        void FixedUpdate()
        {
            if(!Application.isPlaying||(!initialized&&!Initialize())||!start||!end)return;
            if((anchor.position-start.position).sqrMagnitude>.00000001f)anchor.MovePosition(start.position);
            if((gravity-Physics.gravity).sqrMagnitude>.0001f)foreach(var b in links)b.AddForce(gravity-Physics.gravity,ForceMode.Acceleration);
            // Soft bending resistance keeps a rubber lead from folding at a single hinge.
            float stiffness=bendStiffness*.08f;
            for(int i=1;i<links.Length;i++){var torque=BendTorque(links[i-1].rotation*Vector3.up,links[i].rotation*Vector3.up,stiffness);links[i-1].AddTorque(torque);links[i].AddTorque(-torque);}
            links[0].AddTorque(BendTorque(links[0].rotation*Vector3.up,start.TransformDirection(startLocalDirection),stiffness));
            var endTorque=BendTorque(links[links.Length-1].rotation*Vector3.up,-(endBody.rotation*endBody.transform.InverseTransformDirection(end.TransformDirection(endLocalDirection))),stiffness);
            links[links.Length-1].AddTorque(endTorque);if(!endBody.isKinematic)endBody.AddTorque(-endTorque);
        }
        void LateUpdate(){if(!Application.isPlaying||(!initialized&&!Initialize()))return;if(!start||!end)return;ReadPath();}
        void ReadPath()
        {
            int count=links.Length;positions[0]=start.position;positions[positions.Length-1]=end.position;
            for(int i=0;i<count;i++){
                var t=links[i].transform;positions[i*2+1]=t.position;
                if(i<count-1)positions[i*2+2]=(t.TransformPoint(Vector3.up*segmentLength*.5f)+links[i+1].transform.TransformPoint(Vector3.down*segmentLength*.5f))*.5f;
            }
            CurrentLength=0;MaxSegmentStretch=0;ParticleSpeed=0;ContactCount=0;
            for(int i=0;i<positions.Length;i++){ParticleSpeed=Mathf.Max(ParticleSpeed,Vector3.Distance(previous[i],positions[i])/Mathf.Max(.001f,Time.deltaTime));previous[i]=positions[i];if(i>0){float d=Vector3.Distance(positions[i-1],positions[i]);CurrentLength+=d;MaxSegmentStretch=Mathf.Max(MaxSegmentStretch,d/(segmentLength*.5f)-1);}}
            // Near-contact count is independent of sleeping; suspended links are not supports.
            foreach(var body in links){var t=body.transform;int found=Physics.OverlapCapsuleNonAlloc(t.TransformPoint(Vector3.down*segmentLength*.5f),t.TransformPoint(Vector3.up*segmentLength*.5f),radius+.001f,nearby,collisionMask,QueryTriggerInteraction.Ignore);for(int i=0;i<found;i++)if(Allowed(nearby[i])){ContactCount++;break;}}
            path.SetPositions(positions);
        }
        bool Allowed(Collider c)
        {
            if(!c||!c.enabled||c.isTrigger||!c.gameObject.activeInHierarchy||c==probe||c.transform.IsChildOf(chainRoot.transform))return false;
            if(playerRoot&&c.transform.IsChildOf(playerRoot))return false;
            if(c.GetComponentInParent<Rigidbody>()==endBody)return false;
            if(c.name.StartsWith("CableLink_"))return false;
            if(ignoredRoots!=null)foreach(var r in ignoredRoots)if(r&&c.transform.IsChildOf(r))return false;
            return true;
        }
        bool Penetrates(Vector3 p,float tolerance)
        {
            int count=Physics.OverlapSphereNonAlloc(p,radius,nearby,collisionMask,QueryTriggerInteraction.Ignore);BroadphaseOverflow|=count==nearby.Length;
            for(int i=0;i<count;i++){var c=nearby[i];if(Allowed(c)&&Physics.ComputePenetration(probe,p,Quaternion.identity,c,c.transform.position,c.transform.rotation,out _,out float depth)&&depth>tolerance)return true;}return false;
        }
        public Vector3 ProjectVisualPoint(Vector3 point,float visualRadius)
        {
            if(!initialized||!probe)return point;
            float difference=Mathf.Max(0f,radius-visualRadius);
            for(int pass=0;pass<3;pass++){
                int count=Physics.OverlapSphereNonAlloc(point,visualRadius,nearby,collisionMask,QueryTriggerInteraction.Ignore);
                bool moved=false;
                for(int i=0;i<count;i++){var c=nearby[i];if(!Allowed(c))continue;
                    if(Physics.ComputePenetration(probe,point,Quaternion.identity,c,c.transform.position,c.transform.rotation,out var normal,out float depth)&&depth>difference){point+=normal*(depth-difference+.0001f);moved=true;}
                }
                if(!moved)break;
            }
            return point;
        }
        public int CountPenetratingParticles(float tolerance=.0005f){if(!initialized||!probe)return 0;int count=0;for(int i=1;i<positions.Length-1;i++)if(Penetrates(positions[i],tolerance))count++;return count;}
        public int CountPenetratingSegments(float tolerance=.0005f){if(!initialized||!probe)return 0;int count=0;for(int i=0;i<positions.Length-1;i++){int samples=Mathf.Clamp(Mathf.CeilToInt(Vector3.Distance(positions[i],positions[i+1])/radius),2,48);for(int n=1;n<samples;n++)if(Penetrates(Vector3.Lerp(positions[i],positions[i+1],n/(float)samples),tolerance)){count++;break;}}return count;}
        void Cleanup()
        {
            initialized=false;
            if(endJoint){DestroyImmediate(endJoint);endJoint=null;}
            if(shapes!=null)foreach(var s in shapes)if(s){cableShapes.Remove(s);s.enabled=false;}
            if(chainRoot){chainRoot.SetActive(false);if(Application.isPlaying)Destroy(chainRoot);else DestroyImmediate(chainRoot);}
            if(probeRoot){if(Application.isPlaying)Destroy(probeRoot);else DestroyImmediate(probeRoot);}
            if(rubber){if(Application.isPlaying)Destroy(rubber);else DestroyImmediate(rubber);}
            chainRoot=probeRoot=null;links=null;shapes=null;anchor=null;probe=null;rubber=null;
        }
        void OnDisable()=>Cleanup();
        void OnDestroy()=>Cleanup();
    }
}
