using System.Linq;
using UnityEngine;
using UnityEngine.Rendering;

namespace HorrorGame.Online
{
    /// <summary>
    /// Presentation-only copy of the approved local character. It never owns input,
    /// gameplay, an Animator writer, or physics simulation. The session owns its lifetime.
    /// </summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(1200)]
    public sealed class OnlineAvatarView : MonoBehaviour
    {
        public const int BoneCount = (int)HumanBodyBones.LastBone;
        public int peerId;
        public Transform GripAnchor => bones[(int)HumanBodyBones.RightHand];
        public Transform LeftGripAnchor => bones[(int)HumanBodyBones.LeftHand];
        public CapsuleCollider CollisionCapsule { get; private set; }
        public Animator VisualAnimator { get; private set; }
        public float interpolationSharpness = 16f;

        readonly Transform[] bones = new Transform[BoneCount];
        readonly Quaternion[] targetRotations = new Quaternion[BoneCount];
        readonly Vector3[] targetPositions = new Vector3[BoneCount];
        Vector3 targetPosition;
        Quaternion targetRotation = Quaternion.identity;
        Light remoteFlashlight;
        GameObject remoteProp;
        public void SetEquipmentVisible(bool visible) { if(remoteProp)remoteProp.SetActive(visible); }
        bool receivedPose;
        Transform visualRoot;
        Vector3 targetVisualPosition,targetVisualScale;
        Quaternion targetVisualRotation;
        static LakeFirstPerson cachedPlayer;
        static Animator cachedVisual;

        public static OnlineAvatarView Create(LakeFirstPerson localTemplate, int peerId)
        {
            Animator source = FindVisual(localTemplate);
            if (!source) return null;

            // Instantiate under an inactive parent: cloned local behaviours cannot
            // execute Awake/OnEnable before we remove them, nor bind global car APIs.
            var staging = new GameObject("RemotePlayer_" + peerId);
            staging.SetActive(false);
            var view = staging.AddComponent<OnlineAvatarView>();
            view.peerId = peerId;
            staging.transform.SetPositionAndRotation(localTemplate.transform.position,
                localTemplate.transform.rotation);
            GameObject visual = Instantiate(source.gameObject, staging.transform, false);
            visual.name = "RemoteVisual_" + peerId;visual.SetActive(true);
            visual.transform.localPosition = localTemplate.transform.InverseTransformPoint(source.transform.position);
            visual.transform.localRotation = Quaternion.Inverse(localTemplate.transform.rotation) * source.transform.rotation;
            Vector3 rootScale = localTemplate.transform.lossyScale;
            Vector3 visualScale = source.transform.lossyScale;
            visual.transform.localScale = new Vector3(SafeDivide(visualScale.x, rootScale.x),
                SafeDivide(visualScale.y, rootScale.y), SafeDivide(visualScale.z, rootScale.z));
            staging.transform.localScale = rootScale;

            foreach (Transform child in visual.GetComponentsInChildren<Transform>(true))
            {
                child.gameObject.tag = "Untagged";
                child.gameObject.isStatic = false;
            }
            foreach (Component component in visual.GetComponentsInChildren<Component>(true))
            {
                if (!component || component is Transform || component is Animator
                    || component is Renderer || component is MeshFilter || component is LODGroup) continue;
                // Only cloned, inactive components are destroyed. Destroy's deferred
                // lifetime would allow local OnEnable when activating this copy.
                DestroyImmediate(component);
            }
            foreach (Animator animator in visual.GetComponentsInChildren<Animator>(true))
            {
                animator.applyRootMotion = false;
                animator.enabled = false;
            }
            view.VisualAnimator = visual.GetComponent<Animator>();
            view.visualRoot=visual.transform;
            view.targetVisualPosition=visual.transform.localPosition;
            view.targetVisualRotation=visual.transform.localRotation;
            view.targetVisualScale=visual.transform.localScale;
            for (int i = 0; i < BoneCount; i++)
            {
                Transform bone = VisualBone(view.VisualAnimator,(HumanBodyBones)i);
                view.bones[i] = bone;
                view.targetRotations[i] = bone ? bone.localRotation : Quaternion.identity;
                view.targetPositions[i] = bone ? bone.localPosition : Vector3.zero;
            }
            foreach (Renderer renderer in visual.GetComponentsInChildren<Renderer>(true))
            {
                renderer.forceRenderingOff = false;
                if (renderer.shadowCastingMode == ShadowCastingMode.ShadowsOnly)
                    renderer.shadowCastingMode = ShadowCastingMode.On;
                if (renderer is SkinnedMeshRenderer skin) skin.updateWhenOffscreen = true;
            }

            var scratchBody=localTemplate.GetComponent<SenderoScratchBody>();if(scratchBody&&scratchBody.fullMesh)foreach(var skin in visual.GetComponentsInChildren<SkinnedMeshRenderer>(true))if(skin.sharedMesh==scratchBody.firstPersonMesh)skin.sharedMesh=scratchBody.fullMesh;
            view.CollisionCapsule = staging.AddComponent<CapsuleCollider>();
            var localBody = localTemplate.GetComponent<CharacterController>();
            if (localBody)
            {
                view.CollisionCapsule.center = localBody.center;
                view.CollisionCapsule.radius = localBody.radius;
                view.CollisionCapsule.height = localBody.height;
            }
            // The session explicitly enables this only where authoritative player
            // contact is desired. Non-authoritative replicas must not push props.
            view.CollisionCapsule.enabled = false;
            view.CreateFlashlight(source);
            view.targetPosition = staging.transform.position;
            view.targetRotation = staging.transform.rotation;
            visual.SetActive(true);
            staging.SetActive(true);
            return view;
        }

        static float SafeDivide(float value, float divisor) => Mathf.Abs(divisor) > .00001f ? value / divisor : value;

        static Animator FindVisual(LakeFirstPerson player)
        {
            if (!player) return null;
            if (cachedPlayer == player && cachedVisual && cachedVisual.gameObject.activeInHierarchy)
                return cachedVisual;
            var scratch=player.GetComponent<SenderoScratchBody>();if(scratch&&!scratch.animator&&scratch.model){var staticContainer=scratch.model.GetComponent<Animator>();if(!staticContainer)staticContainer=scratch.model.gameObject.AddComponent<Animator>();staticContainer.enabled=false;cachedPlayer=player;cachedVisual=staticContainer;return staticContainer;}if(scratch&&scratch.animator){cachedPlayer=player;cachedVisual=scratch.animator;return cachedVisual;}
            Animator fallback = null;
            foreach (Animator animator in player.GetComponentsInChildren<Animator>(true))
            {
                if (!animator || !animator.isHuman || !animator.avatar || !animator.avatar.isValid) continue;
                if (animator.name == "Player_Visual_UrbanMan" && animator.gameObject.activeInHierarchy)
                {
                    cachedPlayer = player;
                    cachedVisual = animator;
                    return animator;
                }
                if (!fallback && animator.gameObject.activeInHierarchy) fallback = animator;
            }
            cachedPlayer = player;
            cachedVisual = fallback;
            return fallback;
        }

        void CreateFlashlight(Animator source)
        {
            var localFlashlight = source.GetComponent<FlashlightAnimatorParameter>();
            Transform hand = GripAnchor;
            if (!localFlashlight || !localFlashlight.flashlight || !hand){CreateScratchFlashlight(source);return;}
            var originalProp=localFlashlight.HeldProp;
            if(originalProp)
            {
                remoteProp=GetComponentsInChildren<Transform>(true).FirstOrDefault(t=>t.name==originalProp.name)?.gameObject;
                if(!remoteProp)
                {
                    remoteProp=Instantiate(originalProp.gameObject,hand,false);
                    foreach(var c in remoteProp.GetComponentsInChildren<Component>(true))if(c&&!(c is Transform)&&!(c is Renderer)&&!(c is MeshFilter))DestroyImmediate(c);
                }
                remoteProp.transform.SetParent(hand,false);remoteProp.transform.localPosition=localFlashlight.propLocalPosition;remoteProp.transform.localRotation=Quaternion.Euler(localFlashlight.propLocalEuler);remoteProp.SetActive(true);
            }
            var lampObject = new GameObject("RemoteFlashlight");
            lampObject.transform.SetParent(hand, false);
            // Use the actual attached prop lens, avoiding the local camera-mounted
            // gameplay beam whose offset is deliberately first-person specific.
            Transform sourceHand = VisualBone(source,HumanBodyBones.RightHand);
            Transform prop = localFlashlight.HeldProp;
            Vector3 lens = prop ? prop.TransformPoint(localFlashlight.lensLocalPosition)
                : localFlashlight.flashlight.transform.position;
            Vector3 direction = prop ? prop.TransformDirection(localFlashlight.propBeamAxis)
                : localFlashlight.flashlight.transform.forward;
            lampObject.transform.localPosition = sourceHand.InverseTransformPoint(lens);
            lampObject.transform.localRotation = Quaternion.Inverse(sourceHand.rotation)
                * Quaternion.LookRotation(direction, source.transform.up);
            Light original = localFlashlight.flashlight;
            remoteFlashlight = lampObject.AddComponent<Light>();
            remoteFlashlight.type = LightType.Spot;
            remoteFlashlight.color = original.color;
            remoteFlashlight.intensity = original.intensity;
            remoteFlashlight.range = original.range;
            remoteFlashlight.spotAngle = original.spotAngle;
            remoteFlashlight.innerSpotAngle = original.innerSpotAngle;
            remoteFlashlight.cookie = original.cookie;
            remoteFlashlight.cullingMask = original.cullingMask;
            remoteFlashlight.shadows = LightShadows.None;
            remoteFlashlight.enabled = false;
        }

        /// <summary>Call after local LateUpdate pose owners have finished.</summary>
        public static void Capture(LakeFirstPerson player, out Quaternion[] humanoidLocalRotations,
            out Vector3[] boneLocalPositions)
        {
            humanoidLocalRotations = new Quaternion[BoneCount];
            boneLocalPositions = new Vector3[BoneCount];
            Capture(player, humanoidLocalRotations, boneLocalPositions);
        }

        /// <summary>Reusable buffers avoid per-snapshot allocations.</summary>
        public static bool Capture(LakeFirstPerson player, Quaternion[] rotations, Vector3[] positions)
        {
            if (rotations == null || positions == null || rotations.Length != BoneCount || positions.Length != BoneCount)
                return false;
            Animator animator = FindVisual(player);
            for (int i = 0; i < BoneCount; i++)
            {
                Transform bone = animator ? VisualBone(animator,(HumanBodyBones)i) : null;
                rotations[i] = bone ? bone.localRotation : Quaternion.identity;
                positions[i] = bone ? bone.localPosition : Vector3.zero;
            }
            return animator;
        }

        public void Apply(Vector3 position, Quaternion rotation, Quaternion[] humanoidLocalRotations,
            Vector3[] boneLocalPositions, bool flashlight)
        {
            if (!Finite(position) || !ValidRotation(rotation) || humanoidLocalRotations == null
                || boneLocalPositions == null || humanoidLocalRotations.Length != BoneCount
                || boneLocalPositions.Length != BoneCount) return;
            for (int i = 0; i < BoneCount; i++)
                if (!ValidRotation(humanoidLocalRotations[i]) || !Finite(boneLocalPositions[i])) return;

            targetPosition = transform.parent?transform.parent.InverseTransformPoint(position):position;
            targetRotation = transform.parent?Quaternion.Inverse(transform.parent.rotation)*rotation:rotation.normalized;
            for (int i = 0; i < BoneCount; i++)
            {
                targetRotations[i] = humanoidLocalRotations[i].normalized;
                targetPositions[i] = boneLocalPositions[i];
            }
            if (remoteFlashlight) remoteFlashlight.enabled = flashlight;
            if (!receivedPose)
            {
                receivedPose = true;
                Interpolate(1f);
            }
        }

        void LateUpdate()
        {
            if (receivedPose) Interpolate(1f - Mathf.Exp(-Mathf.Max(1f, interpolationSharpness) * Time.unscaledDeltaTime));
        }

        void Interpolate(float blend)
        {
            SenderoNetCompat.SetLocalPose(transform,Vector3.Lerp(transform.localPosition, targetPosition, blend),
                Quaternion.Slerp(transform.localRotation, targetRotation, blend));
            if(visualRoot){SenderoNetCompat.SetLocalPose(visualRoot,Vector3.Lerp(visualRoot.localPosition,targetVisualPosition,blend),Quaternion.Slerp(visualRoot.localRotation,targetVisualRotation,blend));visualRoot.localScale=targetVisualScale;}
            for (int i = 0; i < BoneCount; i++)
                if (bones[i])
                    SenderoNetCompat.SetLocalPose(bones[i],Vector3.Lerp(bones[i].localPosition, targetPositions[i], blend),
                        Quaternion.Slerp(bones[i].localRotation, targetRotations[i], blend));
        }

        Quaternion scratchPropRotation=Quaternion.identity;bool scratchLamp;
        static Transform VisualBone(Animator a,HumanBodyBones b){if(a&&a.isHuman&&a.avatar&&a.avatar.isValid)return a.GetBoneTransform(b);return null;}
        void CreateScratchFlashlight(Animator source){var player=source.GetComponentInParent<LakeFirstPerson>();var lamp=UnityEngine.Object.FindObjectsOfType<SenderoScratchFlashlight>(true).FirstOrDefault(l=>l.bridge&&l.bridge.vehiclePlayer==player);if(!lamp)return;remoteProp=Instantiate(lamp.gameObject,transform,false);remoteProp.name="RemoteScratchFlashlight";foreach(var c in remoteProp.GetComponentsInChildren<Component>(true))if(c&&!(c is Transform)&&!(c is Renderer)&&!(c is MeshFilter)&&!(c is Light))DestroyImmediate(c);remoteProp.transform.localPosition=player.transform.InverseTransformPoint(lamp.transform.position);scratchPropRotation=Quaternion.Inverse(player.eyes.transform.rotation)*lamp.transform.rotation;remoteProp.transform.rotation=lamp.transform.rotation;foreach(var l in remoteProp.GetComponentsInChildren<Light>(true)){if(!remoteFlashlight||l.type==LightType.Spot)remoteFlashlight=l;l.enabled=false;}scratchLamp=true;remoteProp.SetActive(true);}
        public void ApplyLook(Quaternion look){if(!scratchLamp)return;if(remoteProp)remoteProp.transform.rotation=look*scratchPropRotation;if(remoteFlashlight)remoteFlashlight.transform.rotation=look;}
        static bool Finite(float value) => !float.IsNaN(value) && !float.IsInfinity(value);
        public static void CaptureRoot(LakeFirstPerson player,out Vector3 position,out Quaternion rotation,out Vector3 scale)
        {
            var animator=FindVisual(player);if(!animator){position=Vector3.zero;rotation=Quaternion.identity;scale=Vector3.one;return;}var visual=animator.transform;
            position=player.transform.InverseTransformPoint(visual.position);
            rotation=Quaternion.Inverse(player.transform.rotation)*visual.rotation;
            var a=visual.lossyScale;var b=player.transform.lossyScale;
            scale=visual.parent==player.transform?visual.localScale:new Vector3(SafeDivide(a.x,b.x),SafeDivide(a.y,b.y),SafeDivide(a.z,b.z));
        }
        public void ApplyRoot(Vector3 position,Quaternion rotation,Vector3 scale)
        {targetVisualPosition=position;targetVisualRotation=rotation;targetVisualScale=scale;}
        public void SnapToCurrentTransform()
        {targetPosition=transform.localPosition;targetRotation=transform.localRotation;receivedPose=false;}
        static bool Finite(Vector3 value) => Finite(value.x) && Finite(value.y) && Finite(value.z);
        static bool ValidRotation(Quaternion value)
        {
            if (!Finite(value.x) || !Finite(value.y) || !Finite(value.z) || !Finite(value.w)) return false;
            float length = value.x * value.x + value.y * value.y + value.z * value.z + value.w * value.w;
            return length > .01f && length < 4f;
        }
    }
}


