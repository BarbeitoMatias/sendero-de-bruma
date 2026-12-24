using UnityEngine;

/// <summary>Single owner of movement phase, pelvis support and humanoid foot contact.</summary>
[DefaultExecutionOrder(150)]
[RequireComponent(typeof(Animator))]
public sealed class HorrorCharacterAnimation : MonoBehaviour
{
    public LakeFirstPerson movement;
    [Tooltip("Distance travelled between alternating footfalls, in metres.")]
    public float walkStep = .76f, runStep = 1.13f, crouchStep = .43f;
    [Tooltip("Disable this when authored/mocap clips should own the legs.")]
    public bool useProceduralLegs = true;
    public LayerMask groundMask = ~0;
    public float soleHeight = .11f;
    public float FootPlantError { get; private set; }
    public Vector3 LeftTarget { get; private set; }
    public Vector3 RightTarget { get; private set; }
    public float CyclePhase => Mathf.Repeat(phase, 1f);
    public float RunBlend { get; private set; }
    public float MotionWeight { get; private set; }
    public bool LeftContact => left != null && !left.swing;
    public bool RightContact => right != null && !right.swing;
    Animator animator;
    Transform root;
    Vector3 previousRoot, smoothVelocity;
    float phase, contactWeight, landing, stepLength, stanceFraction;
    float bodyHeight, bodyHeightVelocity, idleTime;
    bool wasMoving, hasPhaseParameter, hasPackGaitParameter;
    int settleSide = -1;
    readonly RaycastHit[] hits = new RaycastHit[32];
    sealed class Foot
    {
        public Transform bone;
        public Vector3 home, plant, start, destination, target, normal = Vector3.up;
        public Quaternion rotation, startRotation, destinationRotation, targetRotation;
        public Quaternion boneFrame;
        public bool swing, settling;
        public float settle, swingEntry, stance;
    }
    Foot left, right;
    float leftLength, rightLength;

    void Awake()
    {
        animator = GetComponent<Animator>();
        if (!movement) movement = GetComponentInParent<LakeFirstPerson>();
        if (!movement || !animator.isHuman) { enabled = false; return; }
        root = movement.transform;
        left = Bind(HumanBodyBones.LeftFoot, -1);
        right = Bind(HumanBodyBones.RightFoot, 1);
        leftLength=LegLength(HumanBodyBones.LeftUpperLeg,HumanBodyBones.LeftLowerLeg,left.bone);
        rightLength=LegLength(HumanBodyBones.RightUpperLeg,HumanBodyBones.RightLowerLeg,right.bone);
        previousRoot = root.position;
        bodyHeight = .91f;
        foreach (var p in animator.parameters)
        {
            if (p.name == "LocomotionPhase") hasPhaseParameter = true;
            if (p.name == "PackGait") hasPackGaitParameter = true;
        }
    }

    Foot Bind(HumanBodyBones bone, int side)
    {
        var t = animator.GetBoneTransform(bone);
        // Bind from anatomy, never from the currently sampled stride pose.
        Vector3 local = root.InverseTransformPoint(t.position);
        local.x = side * Mathf.Clamp(Mathf.Abs(local.x), .105f, .16f);
        local.z = root.InverseTransformPoint(animator.GetBoneTransform(HumanBodyBones.Hips).position).z + .025f;
        var f = new Foot { bone = t, home = local, rotation = root.rotation };
        f.boneFrame=Quaternion.Inverse(root.rotation)*t.rotation;
        f.plant = Ground(root.TransformPoint(f.home), out f.normal);
        f.target = f.plant; f.targetRotation = f.rotation;
        return f;
    }

    void Update()
    {
        if (!root) return;
        float dt = Mathf.Min(Time.deltaTime, .05f);
        Vector3 displacement = root.position - previousRoot;
        previousRoot = root.position;
        if (useProceduralLegs && displacement.magnitude > 1.5f) ResetFeet();
        float crouch = movement.CrouchAmount;
        float speed = movement.HorizontalSpeed;
        bool moving = speed > .045f;
        Vector3 velocity = movement.ActualLocalVelocity;
        Vector2 animationDirection = new Vector2(velocity.x, velocity.z);
        if (animationDirection.sqrMagnitude > .001f) animationDirection.Normalize();
        else animationDirection = Vector2.zero;
        RunBlend = Mathf.MoveTowards(RunBlend, Mathf.InverseLerp(movement.walkSpeed*1.08f, movement.runSpeed, speed)*(1f-crouch), dt*4.5f);
        MotionWeight = Mathf.MoveTowards(MotionWeight, Mathf.Clamp01(speed/.45f), dt*(moving ? 5f : 3.5f));
        smoothVelocity = Vector3.Lerp(smoothVelocity, movement.CurrentPlanarVelocity, 1f-Mathf.Exp(-14f*dt));
        Vector3 direction = speed > .03f ? velocity.normalized : Vector3.forward;
        float directionalStep = Mathf.Lerp(walkStep, .34f, Mathf.Pow(Mathf.Abs(direction.x),3f));
        if (direction.z < 0) directionalStep = Mathf.Lerp(directionalStep, walkStep*.79f, -direction.z);
        stepLength = Mathf.Lerp(Mathf.Lerp(directionalStep, runStep, RunBlend), crouchStep, crouch);
        stanceFraction = Mathf.Lerp(.60f, .38f, RunBlend);
        if (moving && !wasMoving)
        {
            // Keep the phase clock for upper-body motion, but only touch
            // procedural foot state when procedural legs are enabled.
            phase = Mathf.Abs(velocity.x) > Mathf.Abs(velocity.z)*.6f
                ? (velocity.x > 0 ? .34f : .84f) : (settleSide < 0 ? .84f : .34f);
            if (useProceduralLegs && left != null && right != null)
            {
                left.swing = right.swing = left.settling = right.settling = false;
                left.plant = left.target; right.plant = right.target;
            }
        }
        if (movement.IsGrounded && moving)
            phase += new Vector2(displacement.x,displacement.z).magnitude/Mathf.Max(.1f,stepLength*2f);
        idleTime += dt;
        contactWeight = Mathf.MoveTowards(contactWeight,movement.IsGrounded ? 1f : 0f,dt*12f);
        if (movement.JustLanded)
        {
            landing=Mathf.Clamp01(movement.LandingSpeed/7f);
            if (useProceduralLegs) ResetFeet();
        }
        else landing = Mathf.MoveTowards(landing,0,dt*4f);
        animator.SetFloat("MoveX",animationDirection.x,.10f,dt);
        animator.SetFloat("MoveZ",animationDirection.y,.10f,dt);
        animator.SetFloat("Speed",speed,.10f,dt);
        animator.SetFloat("Crouch",crouch,.08f,dt);
        animator.SetFloat("Gait",Mathf.Clamp(speed/Mathf.Lerp(1.8f,1.25f,crouch),.15f,2.7f));
        if (hasPackGaitParameter)
            animator.SetFloat("PackGait", crouch > .35f ? 0f : Mathf.Lerp(.5f, 1f, RunBlend), .08f, dt);
        if (hasPhaseParameter) animator.SetFloat("LocomotionPhase",CyclePhase);
        animator.SetBool("Grounded",movement.IsGrounded);
        animator.SetFloat("VerticalSpeed",movement.VerticalSpeed);
        animator.SetFloat("Landing",landing);
        if (useProceduralLegs && !moving) SelectSettleFoot();
        wasMoving = moving;
    }

    void ResetFeet()
    {
        foreach (var f in new[] {left,right})
        {
            f.plant=f.target=Ground(root.TransformPoint(f.home),out f.normal);
            f.rotation=f.targetRotation=root.rotation;
            f.swing=f.settling=false;
        }
    }

    void SelectSettleFoot()
    {
        if (!movement.IsGrounded || left.settling || right.settling) return;
        // Finish an interrupted swing before requesting the other foot.
        Foot candidate = left.swing ? left : right.swing ? right : null;
        float ld=SettleError(left), rd=SettleError(right);
        if (candidate == null && Mathf.Max(ld,rd)>.055f)
            candidate=Mathf.Abs(ld-rd)<.015f ? (settleSide<0 ? left:right) : (ld>rd ? left:right);
        if (candidate == null) return;
        candidate.start=candidate.target;
        candidate.startRotation=candidate.targetRotation;
        candidate.destination=Ground(root.TransformPoint(candidate.home),out candidate.normal);
        candidate.destinationRotation=ContactRotation(candidate.normal,candidate==left ? -1:1);
        candidate.settle=0;
        candidate.settling=candidate.swing=true;
        settleSide=candidate==left ? 1:-1;
    }

    float SettleError(Foot f)
    {
        float translation=Vector3.ProjectOnPlane(root.TransformPoint(f.home)-f.plant,Vector3.up).magnitude;
        float angle=Quaternion.Angle(f.rotation,root.rotation);
        return Mathf.Max(translation,angle>22f ? angle*.0025f:0);
    }

    Vector3 Ground(Vector3 point,out Vector3 normal)
    {
        normal=Vector3.up;
        int count=Physics.RaycastNonAlloc(point+Vector3.up*.75f,Vector3.down,hits,1.65f,groundMask,QueryTriggerInteraction.Ignore);
        float nearest=float.PositiveInfinity;
        for(int i=0;i<count;i++)
        {
            var hit=hits[i];
            if(!hit.collider || hit.transform.IsChildOf(root) || hit.distance>=nearest || hit.normal.y<.45f)continue;
            nearest=hit.distance;point.y=hit.point.y+soleHeight;normal=hit.normal;
        }
        if(float.IsPositiveInfinity(nearest))point.y=root.position.y+soleHeight;
        return point;
    }

    Quaternion ContactRotation(Vector3 normal,int side)
    {
        float toeOut=side*Mathf.Lerp(4f,1.5f,RunBlend);
        return Quaternion.FromToRotation(Vector3.up,normal)*root.rotation*Quaternion.Euler(0,toeOut,0);
    }

    void OnAnimatorIK(int layer)
    {
        if(!root || layer!=0)return;
        LeftTarget=FootTarget(left,0,-1);
        RightTarget=FootTarget(right,.5f,1);
        animator.SetIKPositionWeight(AvatarIKGoal.LeftFoot,0);
        animator.SetIKPositionWeight(AvatarIKGoal.RightFoot,0);
        animator.SetIKRotationWeight(AvatarIKGoal.LeftFoot,0);
        animator.SetIKRotationWeight(AvatarIKGoal.RightFoot,0);
    }

    void SupportBody()
    {
        float crouch=movement.CrouchAmount;
        float p=CyclePhase*Mathf.PI*2f;
        float bounce=-Mathf.Cos(p*2f)*Mathf.Lerp(.016f,.033f,RunBlend)*MotionWeight;
        float breath=Mathf.Sin(idleTime*1.6f)*.002f*(1f-MotionWeight);
        float desiredHeight=Mathf.Lerp(.70f,.48f,crouch)+bounce*.55f+breath-RunBlend*.028f;
        bodyHeight=Mathf.SmoothDamp(bodyHeight,desiredHeight,ref bodyHeightVelocity,.055f,10f,Time.deltaTime);
        // Solve after Animator has written this frame's transforms, before
        // the upper-body layer. This avoids previous-frame pelvis feedback.
        var hips=animator.GetBoneTransform(HumanBodyBones.Hips);
        Vector3 currentHips=hips.position;
        float currentHip=currentHips.y-root.position.y;
        float hipOffset=(bodyHeight-currentHip)*contactWeight;
        Vector3 leftHip=animator.GetBoneTransform(HumanBodyBones.LeftUpperLeg).position+Vector3.up*hipOffset;
        Vector3 rightHip=animator.GetBoneTransform(HumanBodyBones.RightUpperLeg).position+Vector3.up*hipOffset;
        float excess=Mathf.Max(left.swing?0:ReachDrop(leftHip,LeftTarget,leftLength),right.swing?0:ReachDrop(rightHip,RightTarget,rightLength));
        float lateralLoad=Mathf.Sin(p)*.012f*MotionWeight*(1f-RunBlend*.65f)*(1f-crouch);
        hips.position+=Vector3.up*(hipOffset-Mathf.Clamp(excess,0,.3f)*contactWeight-landing*.055f)+root.right*lateralLoad*contactWeight;
        SolveLeg(left,HumanBodyBones.LeftUpperLeg,HumanBodyBones.LeftLowerLeg,-1);
        SolveLeg(right,HumanBodyBones.RightUpperLeg,HumanBodyBones.RightLowerLeg,1);
        LeftTarget=left.target;RightTarget=right.target;
    }

    void SolveLeg(Foot foot,HumanBodyBones upperBone,HumanBodyBones lowerBone,int side)
    {
        var upper=animator.GetBoneTransform(upperBone);var lower=animator.GetBoneTransform(lowerBone);
        Vector3 shoulder=upper.position,delta=foot.target-shoulder;
        float a=Vector3.Distance(upper.position,lower.position),b=Vector3.Distance(lower.position,foot.bone.position);
        if(foot.swing && delta.magnitude>(a+b)*.975f)
        {
            foot.target=shoulder+delta.normalized*(a+b)*.975f;
            delta=foot.target-shoulder;
        }
        float distance=Mathf.Clamp(delta.magnitude,Mathf.Abs(a-b)+.001f,a+b-.001f);
        Vector3 direction=delta.normalized;
        Vector3 hint=root.forward+root.right*side*.08f;
        Vector3 bend=Vector3.ProjectOnPlane(hint,direction).normalized;
        float along=(a*a-b*b+distance*distance)/(2f*distance);
        Vector3 knee=shoulder+direction*along+bend*Mathf.Sqrt(Mathf.Max(0,a*a-along*along));
        Quaternion u=Quaternion.FromToRotation(lower.position-shoulder,knee-shoulder)*upper.rotation;
        upper.rotation=Quaternion.Slerp(upper.rotation,u,contactWeight);
        Quaternion l=Quaternion.FromToRotation(foot.bone.position-lower.position,foot.target-lower.position)*lower.rotation;
        lower.rotation=Quaternion.Slerp(lower.rotation,l,contactWeight);
        foot.bone.rotation=Quaternion.Slerp(foot.bone.rotation,foot.targetRotation*foot.boneFrame,contactWeight);
    }

    float LegLength(HumanBodyBones upper,HumanBodyBones lower,Transform foot)
    {
        var u=animator.GetBoneTransform(upper);var l=animator.GetBoneTransform(lower);
        return Vector3.Distance(u.position,l.position)+Vector3.Distance(l.position,foot.position);
    }

    static float ReachDrop(Vector3 hip,Vector3 target,float length)
    {
        float planar=Vector3.ProjectOnPlane(hip-target,Vector3.up).sqrMagnitude;
        float maxHeight=Mathf.Sqrt(Mathf.Max(0,length*length*.955f-planar));
        return Mathf.Max(0,hip.y-target.y-maxHeight);
    }

    Vector3 FootTarget(Foot f,float offset,int side)
    {
        Vector3 localVelocity=movement.ActualLocalVelocity;
        float sideWeight=Mathf.InverseLerp(.8f,.99f,Mathf.Abs(localVelocity.normalized.x))*(1f-RunBlend);
        bool leading=localVelocity.x*side>0;
        float sideOffset=localVelocity.x>0 ? (side>0?.5f:.84f) : (side<0?0:.34f);
        float cycle=Mathf.Repeat(phase+Mathf.Lerp(offset,sideOffset,sideWeight),1f);
        float duty=Mathf.Lerp(stanceFraction,leading?.66f:.38f,sideWeight);
        f.stance=duty;
        bool moving=movement.HorizontalSpeed>.045f;
        if(!moving)
        {
            if(f.settling)
            {
                f.settle=Mathf.Min(1f,f.settle+Time.deltaTime/.24f);
                float t=Mathf.SmoothStep(0,1,f.settle);
                f.target=Vector3.Lerp(f.start,f.destination,t)+Vector3.up*Mathf.Sin(f.settle*Mathf.PI)*.045f;
                f.targetRotation=Quaternion.Slerp(f.startRotation,f.destinationRotation,t);
                if(f.settle>=1f){f.plant=f.destination;f.rotation=f.destinationRotation;f.swing=f.settling=false;}
            }
            else {f.target=f.plant;f.targetRotation=f.rotation;}
            return f.target;
        }
        bool swing=cycle>duty;
        if(swing)
        {
            float t=(cycle-duty)/(1f-duty);
            if(!f.swing || f.settling)
            {
                f.swingEntry=t;
                f.start=f.target;f.startRotation=f.targetRotation;
                f.destination=LandingPoint(f,side,t);
                f.destinationRotation=ContactRotation(f.normal,side);
            }
            // Follow velocity changes early in swing, then commit contact.
            if(t<.82f)
            {
                Vector3 predicted=LandingPoint(f,side,t);
                f.destination=Vector3.Lerp(f.destination,predicted,1f-Mathf.Exp(-18f*Time.deltaTime));
                f.destinationRotation=Quaternion.Slerp(f.destinationRotation,ContactRotation(f.normal,side),1f-Mathf.Exp(-18f*Time.deltaTime));
            }
            float swingProgress=Mathf.InverseLerp(f.swingEntry,1f,t);
            float ease=swingProgress*swingProgress*(3f-2f*swingProgress);
            f.target=Vector3.Lerp(f.start,f.destination,ease);
            float lift=Mathf.Lerp(Mathf.Lerp(.10f,.23f,RunBlend),.065f,movement.CrouchAmount);
            f.target.y+=Mathf.Pow(Mathf.Sin(swingProgress*Mathf.PI),1.35f)*lift;
            float roll=Mathf.Sin(swingProgress*Mathf.PI)*Mathf.Lerp(15f,32f,RunBlend)-Mathf.Sin(swingProgress*Mathf.PI*2f)*5f;
            f.targetRotation=Quaternion.Slerp(f.startRotation,f.destinationRotation,ease)*Quaternion.Euler(roll,0,0);
        }
        else
        {
            if(f.swing){f.plant=f.destination;f.rotation=f.destinationRotation;}
            f.target=f.plant;f.targetRotation=f.rotation;
        }
        f.swing=swing;f.settling=false;
        return f.target;
    }

    Vector3 LandingPoint(Foot f,int side,float swingTime)
    {
        float speed=Mathf.Max(.12f,movement.HorizontalSpeed);
        float duration=stepLength*2f/speed;
        float remaining=(1f-swingTime)*(1f-f.stance)*duration;
        Vector3 home=root.TransformPoint(f.home);
        Vector3 target=home+smoothVelocity.normalized*speed*(remaining+f.stance*duration*.5f);
        // Never clamp feet to root hemispheres: that causes lateral skating.
        float sideways=Mathf.Abs(root.InverseTransformDirection(smoothVelocity).normalized.x);
        target+=root.right*side*sideways*.025f;
        Foot support=side<0 ? right:left;
        if(sideways>.85f && RunBlend<.1f && !support.swing)
        {
            float separation=Vector3.Dot(target-support.plant,root.right)*side;
            if(separation<.17f)target+=root.right*side*(.17f-separation);
        }
        return Ground(target,out f.normal);
    }

    void ApplyFoot(Foot f,Vector3 target,AvatarIKGoal goal,AvatarIKHint hint,int side)
    {
        animator.SetIKPositionWeight(goal,contactWeight);animator.SetIKPosition(goal,target);
        animator.SetIKRotationWeight(goal,contactWeight);animator.SetIKRotation(goal,f.targetRotation);
        animator.SetIKHintPositionWeight(hint,contactWeight*.85f);
        Vector3 relative=root.InverseTransformPoint(target);
        animator.SetIKHintPosition(hint,root.TransformPoint(new Vector3(relative.x*.65f+side*.07f,.46f,.70f+relative.z*.25f)));
    }

    void LateUpdate()
    {
        if(left==null)return;
        if(!useProceduralLegs)
        {
            FootPlantError = 0f;
            return;
        }
        SupportBody();
        FootPlantError=Mathf.Max(Vector3.Distance(left.bone.position,LeftTarget),Vector3.Distance(right.bone.position,RightTarget))*contactWeight;
    }
}
