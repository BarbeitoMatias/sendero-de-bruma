using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Samples only the imported tool art. VehicleJackLift owns the supported car pose.</summary>
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(850)]
    public sealed class VehicleHydraulicJackVisual : MonoBehaviour
    {
        public VehicleWheelTool tool;
        public VehicleWheelService service;
        public Transform modelRoot;
        public AnimationClip raiseClip;
        public AnimationClip lowerClip;
        public Transform threadedHead;
        public Transform piston;
        [Min(0f)] public float pistonStrokeSource = .36914843f;
        [Tooltip("Contact vertex in threadedHead local space; recorded by the Editor, with no runtime mesh reads.")]
        public Vector3 contactPointLocal;
        [Min(.001f)] public float collapsedContactHeightSource = .72311896f;
        [Min(0f)] public float maxThreadedExtraSource = .3454f;

        /// <summary>Signed height still missing after extension: positive is a remaining gap.</summary>
        public float LastContactError { get; private set; }
        public bool ExtensionClamped { get; private set; }
        public float LastExtensionWorld { get; private set; }
        public float FittedWorldScale { get; private set; }

        Transform cachedModel;
        Transform cachedHead;
        Vector3 foldedModelScale;
        Vector3 headUncorrectedLocalPosition;
        Transform cachedPiston;
        Vector3 pistonCollapsedLocalPosition;
        bool fittedThisDeployment;

        void Awake()
        {
            if (!tool) tool = GetComponent<VehicleWheelTool>();
            CacheArt();
        }

        void CacheArt()
        {
            if (modelRoot && cachedModel != modelRoot)
            {
                // Non-legacy clips require an Animator when sampled in a player build.
                if (Application.isPlaying && raiseClip && !raiseClip.legacy && !modelRoot.GetComponent<Animator>())
                {
                    var sampler = modelRoot.gameObject.AddComponent<Animator>();
                    sampler.applyRootMotion = false; sampler.cullingMode = AnimatorCullingMode.AlwaysAnimate; sampler.enabled = false;
                }
                cachedModel = modelRoot;
                foldedModelScale = modelRoot.localScale;
                fittedThisDeployment = false;
            }
            if (threadedHead && cachedHead != threadedHead)
            {
                cachedHead = threadedHead;
                headUncorrectedLocalPosition = threadedHead.localPosition;
            }
            if (!piston && modelRoot) piston = modelRoot.Find("Main_Piston_low");
            if (piston && cachedPiston != piston)
            {
                cachedPiston = piston;
                pistonCollapsedLocalPosition = piston.localPosition;
            }
        }

        void LateUpdate()
        {
            CacheArt();
            if (!modelRoot || !raiseClip) return;
            if (!tool) tool = GetComponent<VehicleWheelTool>();
            if (tool && tool.DeployedService) service = tool.DeployedService;
            var lift = service ? service.jackLift : null;
            bool deployed = tool && tool.DeployedService == service && service && service.JackTool == tool
                && lift && lift.Active;

            LastContactError = 0f;
            LastExtensionWorld = 0f;
            ExtensionClamped = false;
            // Erase last frame's additive extension before sampling, even if an imported clip
            // unexpectedly omits the head's position binding. No extension can accumulate.
            if (threadedHead) threadedHead.localPosition = headUncorrectedLocalPosition;

            if (!deployed)
            {
                fittedThisDeployment = false;
                modelRoot.localScale = foldedModelScale;
                FittedWorldScale = Mathf.Abs(modelRoot.lossyScale.y);
                raiseClip.SampleAnimation(modelRoot.gameObject, 0f);
                return;
            }

            if (!fittedThisDeployment)
            {
                float height = lift.SupportHeight;
                if (height > .001f)
                {
                    FittedWorldScale = height / Mathf.Max(.001f, collapsedContactHeightSource);
                    SetWorldUniformScale(FittedWorldScale);
                    fittedThisDeployment = true;
                }
            }

            var phase = lift.Phase;
            bool lowering = phase == VehicleJackLift.LiftPhase.Lowering
                || phase == VehicleJackLift.LiftPhase.Seating
                || phase == VehicleJackLift.LiftPhase.GroundedAwaitPickup;
            if (lowering && lowerClip)
            {
                float time = phase == VehicleJackLift.LiftPhase.Lowering
                    ? Mathf.Clamp01(lift.MotionTimeNormalized) : 1f;
                lowerClip.SampleAnimation(modelRoot.gameObject, time * lowerClip.length);
            }
            else
            {
                float time = phase == VehicleJackLift.LiftPhase.Raised
                    ? 1f : Mathf.Clamp01(lift.MotionTimeNormalized);
                raiseClip.SampleAnimation(modelRoot.gameObject, time * raiseClip.length);
            }
            // Clip sampling is confined to modelRoot's hierarchy. Restore the cycle's fixed
            // uniform scale in case an imported take contains a root-scale curve.
            if (fittedThisDeployment) SetWorldUniformScale(FittedWorldScale);
            MatchSupportContact(lift);
        }

        void SetWorldUniformScale(float worldScale)
        {
            Vector3 parentScale = modelRoot.parent ? modelRoot.parent.lossyScale : Vector3.one;
            modelRoot.localScale = new Vector3(worldScale / Mathf.Max(.0001f, Mathf.Abs(parentScale.x)),
                worldScale / Mathf.Max(.0001f, Mathf.Abs(parentScale.y)),
                worldScale / Mathf.Max(.0001f, Mathf.Abs(parentScale.z)));
        }

        void MatchSupportContact(VehicleJackLift lift)
        {
            if (!threadedHead || !threadedHead.parent || !lift.TryGetSupportContact(out Vector3 support)) return;
            // The real underside follows a curved path during roll. The take owns
            // the lever cadence; actual supported height owns the two sliding rods.
            // Translating the rigid rods avoids both stretching and penetrating the sill.
            float requested = support.y - lift.GroundFoot.y - collapsedContactHeightSource * FittedWorldScale;
            float stroke = Mathf.Max(0f, pistonStrokeSource) * FittedWorldScale;
            float maximum = stroke + Mathf.Max(0f, maxThreadedExtraSource) * FittedWorldScale;
            float rise = Mathf.Clamp(requested, 0f, maximum);
            float pistonRise = Mathf.Min(rise, stroke);
            ExtensionClamped = requested < -.002f || requested > maximum + .002f;
            if (piston && piston.parent)
                piston.localPosition = pistonCollapsedLocalPosition + piston.parent.InverseTransformVector(Vector3.up * pistonRise);
            threadedHead.localPosition = headUncorrectedLocalPosition
                + threadedHead.parent.InverseTransformVector(Vector3.up * rise);
            LastExtensionWorld = Mathf.Max(0f, rise - stroke);
            LastContactError = support.y - threadedHead.TransformPoint(contactPointLocal).y;
        }
    }
}

