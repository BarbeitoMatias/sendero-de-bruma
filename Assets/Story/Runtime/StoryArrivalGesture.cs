// New short procedural gesture; Marcus bones/materials remain the recovered Scratch assets.
// No dedicated recovered clap clip or recording was identified in the inspected exports.
using System;
using System.Collections.Generic;
using UnityEngine;

namespace Sendero.Story
{
    [DefaultExecutionOrder(3000)]
    public sealed class StoryArrivalGesture : MonoBehaviour
    {
        public SenderoScratchBody body;
        public SenderoVehiclePlayerBridge bridge;
        public Transform rigRoot;
        public Camera eyes;
        public Transform remoteFrame;
        public bool firstPerson = true;
        public bool useProceduralAudio = true;
        public AudioClip clapRecording;
        public AudioSource source;
        public float raiseSeconds = .16f, clapInterval = .26f, lowerSeconds = .18f;
        public float forwardDistance = .4f, belowEye = .05f;
        public float openHalfGap = .23f, contactHalfGap = .035f;
        public int Bursts { get; private set; }
        public int CompletedStrikes { get; private set; }
        public bool IsPlaying { get; private set; }
        public string Diagnostic { get; private set; }
        public Vector3 LeftHandWorld => left != null && left.hand ? left.hand.position : Vector3.zero;
        public Vector3 RightHandWorld => right != null && right.hand ? right.hand.position : Vector3.zero;
        public float CurrentHandDistance => left != null && right != null ? Vector3.Distance(LeftHandWorld, RightHandWorld) : 0;

        sealed class Arm
        {
            public Transform upper, lower, hand, index, pinky, middle;
            public Quaternion upperRest, lowerRest, handRest, wristFromFrame;
        }
        Arm left, right;
        float started;
        int strikes, nextStrike;
        Renderer[] lampRenderers;
        bool[] lampStates;
        SenderoScratchFlashlight lamp;
        bool audioOnly, destroyAfter;
        static AudioClip proceduralClap;

        Transform Bone(string suffix)
        {
            if (!rigRoot) return null;
            foreach (var t in rigRoot.GetComponentsInChildren<Transform>(true))
                if (t.name.EndsWith(":" + suffix, StringComparison.Ordinal) || t.name == suffix) return t;
            return null;
        }
        Arm FindArm(string side)
        {
            var a = new Arm { upper = Bone(side + "Arm"), lower = Bone(side + "ForeArm"), hand = Bone(side + "Hand"),
                index = Bone(side + "HandIndex1"), pinky = Bone(side + "HandPinky1"), middle = Bone(side + "HandMiddle1") };
            return a.upper && a.lower && a.hand ? a : null;
        }
        bool Bind()
        {
            if (!body) body = GetComponent<SenderoScratchBody>();
            if (!bridge) bridge = GetComponent<SenderoVehiclePlayerBridge>();
            if (!rigRoot) rigRoot = body ? body.model : transform;
            if (!eyes && bridge) eyes = bridge.vehiclePlayer.eyes;
            if (!remoteFrame) remoteFrame = transform;
            left = FindArm("Left"); right = FindArm("Right");
            if (left == null || right == null) { Diagnostic = "Original Marcus arm/forearm/hand bones were not found."; return false; }
            return true;
        }
        static void Capture(Arm a)
        {
            a.upperRest = a.upper.localRotation; a.lowerRest = a.lower.localRotation; a.handRest = a.hand.localRotation;
            Vector3 finger = a.middle ? a.middle.position - a.hand.position : a.hand.forward;
            Vector3 across = a.index && a.pinky ? a.index.position - a.pinky.position : a.hand.right;
            Vector3 normal = Vector3.Cross(finger, across);
            a.wristFromFrame = finger.sqrMagnitude > .00001f && normal.sqrMagnitude > .00001f
                ? Quaternion.Inverse(Quaternion.LookRotation(finger.normalized, normal.normalized)) * a.hand.rotation
                : Quaternion.identity;
        }
        static void Restore(Arm a)
        {
            if (a == null) return;
            if (a.upper) a.upper.localRotation = a.upperRest;
            if (a.lower) a.lower.localRotation = a.lowerRest;
            if (a.hand) a.hand.localRotation = a.handRest;
        }
        public bool PlayLocal(int count = 3)
        {
            firstPerson = true;
            return PlayClaps(count);
        }
        public bool PlayClaps(int count = 3)
        {
            if (IsPlaying) return false;
            if (!audioOnly)
            {
                if (!Bind()) return false;
                if (firstPerson && bridge && bridge.occupants && bridge.occupants.LocalPlayerSeated)
                { Diagnostic = "Clapping is not allowed while seated."; return false; }
                Capture(left); Capture(right);
                lamp = bridge ? bridge.originalFlashlight as SenderoScratchFlashlight : null;
                if (firstPerson && lamp && !lamp.IsDropped)
                {
                    lampRenderers = lamp.GetComponentsInChildren<Renderer>(true);
                    lampStates = new bool[lampRenderers.Length];
                    for (int i = 0; i < lampRenderers.Length; i++) lampStates[i] = lampRenderers[i].enabled;
                }
            }
            strikes = Mathf.Clamp(count, 1, 4); nextStrike = 0; started = Time.unscaledTime;
            CompletedStrikes = 0; Bursts++; IsPlaying = true; Diagnostic = "Procedural clap over recovered Marcus bones; original static pose will be restored.";
            return true;
        }
        void Strike()
        {
            CompletedStrikes++;
            var clip = clapRecording ? clapRecording : useProceduralAudio ? ProceduralClap() : null;
            if (!clip) return;
            if (!source)
            {
                source = gameObject.AddComponent<AudioSource>(); source.playOnAwake = false;
                source.spatialBlend = firstPerson && !audioOnly ? 0 : 1; source.minDistance = 1.5f; source.maxDistance = 18;
                source.rolloffMode = AudioRolloffMode.Linear; source.volume = .42f;
            }
            source.enabled = true; source.PlayOneShot(clip);
        }
        void LateUpdate()
        {
            if (!IsPlaying) return;
            float t = Time.unscaledTime - started;
            while (nextStrike < strikes && t >= raiseSeconds + (nextStrike + .5f) * clapInterval)
            { nextStrike++; Strike(); }
            float end = raiseSeconds + strikes * clapInterval + lowerSeconds;
            if (t >= end) { Finish(); return; }
            if (audioOnly) return;
            if (left == null || right == null || !rigRoot || !rigRoot.gameObject.activeInHierarchy)
            { Finish(); return; }
            Restore(left); Restore(right);
            float weight = Mathf.SmoothStep(0, 1, Mathf.Clamp01(t / Mathf.Max(.01f, raiseSeconds)))
                * Mathf.SmoothStep(0, 1, Mathf.Clamp01((end - t) / Mathf.Max(.01f, lowerSeconds)));
            float cycle = Mathf.Clamp(t - raiseSeconds, 0, strikes * clapInterval) / Mathf.Max(.05f, clapInterval);
            float closure = .5f - .5f * Mathf.Cos(cycle * Mathf.PI * 2);
            float gap = Mathf.Lerp(openHalfGap, contactHalfGap, closure);
            Transform frame = firstPerson && eyes ? eyes.transform : remoteFrame ? remoteFrame : transform;
            var head = !firstPerson ? Bone("Head") : null;
            Vector3 origin = firstPerson && eyes ? eyes.transform.position : head ? head.position : transform.position + Vector3.up * 1.6f;
            Vector3 center = origin + frame.forward * forwardDistance - frame.up * belowEye;
            Solve(left, center - frame.right * gap, center - frame.right * .7f - frame.up * .25f, frame, true, weight);
            Solve(right, center + frame.right * gap, center + frame.right * .7f - frame.up * .25f, frame, false, weight);
            if (lampRenderers != null && lamp && !lamp.IsDropped)
                foreach (var r in lampRenderers) if (r) r.enabled = false;
        }
        static void Solve(Arm a, Vector3 desiredHand, Vector3 pole, Transform frame, bool leftSide, float blend)
        {
            Vector3 shoulder = a.upper.position;
            float upperLength = Vector3.Distance(shoulder, a.lower.position), lowerLength = Vector3.Distance(a.lower.position, a.hand.position);
            Vector3 delta = desiredHand - shoulder;
            float distance = Mathf.Clamp(delta.magnitude, Mathf.Abs(upperLength - lowerLength) + .005f, upperLength + lowerLength - .005f);
            if (distance < .01f || upperLength < .01f || lowerLength < .01f) return;
            Vector3 direction = delta.normalized;
            Vector3 bend = Vector3.ProjectOnPlane(pole - shoulder, direction).normalized;
            if (bend.sqrMagnitude < .01f) bend = -frame.up;
            float along = (upperLength * upperLength - lowerLength * lowerLength + distance * distance) / (2 * distance);
            float height = Mathf.Sqrt(Mathf.Max(0, upperLength * upperLength - along * along));
            Vector3 elbow = shoulder + direction * along + bend * height;
            a.upper.rotation = Quaternion.FromToRotation(a.lower.position - shoulder, elbow - shoulder) * a.upper.rotation;
            a.lower.rotation = Quaternion.FromToRotation(a.hand.position - a.lower.position, desiredHand - a.lower.position) * a.lower.rotation;
            Vector3 palmNormal = leftSide ? frame.right : -frame.right;
            a.hand.rotation = Quaternion.LookRotation((frame.up + frame.forward * .15f).normalized, palmNormal) * a.wristFromFrame;
            var ur = a.upper.localRotation; var lr = a.lower.localRotation; var hr = a.hand.localRotation;
            a.upper.localRotation = Quaternion.Slerp(a.upperRest, ur, blend);
            a.lower.localRotation = Quaternion.Slerp(a.lowerRest, lr, blend);
            a.hand.localRotation = Quaternion.Slerp(a.handRest, hr, blend);
        }
        public void Finish()
        {
            if (!IsPlaying) return;
            Restore(left); Restore(right); IsPlaying = false;
            if (lampRenderers != null)
                for (int i = 0; i < lampRenderers.Length; i++) if (lampRenderers[i]) lampRenderers[i].enabled = lampStates[i];
            lampRenderers = null; lampStates = null;
            if (destroyAfter) Destroy(gameObject);
        }
        void OnDisable() { Finish(); }
        void OnDestroy() { Finish(); }

        public static StoryArrivalGesture PlayRemote(Transform actor, int count = 3)
        {
            if (!actor) return null;
            var gesture = actor.GetComponent<StoryArrivalGesture>();
            if (!gesture) gesture = actor.gameObject.AddComponent<StoryArrivalGesture>();
            gesture.rigRoot = actor; gesture.remoteFrame = actor; gesture.firstPerson = false;
            gesture.PlayClaps(count); return gesture;
        }
        public static void EchoAt(Vector3 position, int count = 3)
        {
            var go = new GameObject("Palmadas procedurales · eco temporal"); go.transform.position = position;
            var gesture = go.AddComponent<StoryArrivalGesture>(); gesture.audioOnly = true; gesture.firstPerson = false; gesture.destroyAfter = true;
            gesture.PlayClaps(count);
        }
        static AudioClip ProceduralClap()
        {
            if (proceduralClap) return proceduralClap;
            const int rate = 44100; var samples = new float[(int)(rate * .12f)];
            var random = new System.Random(59382); float low = 0;
            for (int n = 0; n < samples.Length; n++)
            {
                float t = n / (float)rate, noise = (float)(random.NextDouble() * 2 - 1);
                low += (noise - low) * .15f;
                float attack = Mathf.Clamp01(t / .0006f);
                float envelope = Mathf.Exp(-t * 64) * attack;
                samples[n] = (noise - low * .65f) * envelope * .65f;
            }
            proceduralClap = AudioClip.Create("Palmada procedural · sonido recreado", samples.Length, 1, rate, false);
            proceduralClap.SetData(samples, 0); return proceduralClap;
        }
    }
}
