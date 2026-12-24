using System;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>
    /// Late IK moves hands and shoes outside their imported animation bounds.
    /// Keep the real skinned renderers updating throughout occupancy, including
    /// entry/exit; restore normal walking culling when the occupant leaves.
    /// </summary>
    public sealed class SeatedCharacterVisibility : IDisposable
    {
        readonly Animator animator;
        readonly AnimatorCullingMode previousCulling;
        readonly RendererState[] states;
        readonly Bounds characterEnvelope;
        bool disposed;

        struct RendererState
        {
            public SkinnedMeshRenderer renderer;
            public bool updateOffscreen, occlusion;
            public Bounds bounds;
        }

        public SeatedCharacterVisibility(Animator character)
        {
            animator = character;
            if (!animator) { states = Array.Empty<RendererState>(); return; }
            previousCulling = animator.cullingMode;
            animator.cullingMode = AnimatorCullingMode.AlwaysAnimate;
            float height = 2f;
            if (animator.isHuman)
            {
                var head = animator.GetBoneTransform(HumanBodyBones.Head);
                if (head) height = Mathf.Max(1f, animator.transform.InverseTransformPoint(head.position).y + .35f);
            }
            // One conservative, character-sized envelope covers every body part
            // during the doorway turn, seated IK and the full head-look range.
            characterEnvelope = new Bounds(new Vector3(0f, height * .5f, 0f),
                new Vector3(height * 1.5f, height + .7f, height * 1.6f));
            var renderers = animator.GetComponentsInChildren<SkinnedMeshRenderer>(true);
            states = new RendererState[renderers.Length];
            for (int i = 0; i < renderers.Length; i++)
            {
                var r = renderers[i];
                states[i] = new RendererState { renderer = r, updateOffscreen = r.updateWhenOffscreen,
                    occlusion = r.allowOcclusionWhenDynamic, bounds = r.localBounds };
                r.updateWhenOffscreen = true;
                r.allowOcclusionWhenDynamic = false;
            }
            UpdateBounds();
        }

        public void UpdateBounds()
        {
            if (disposed || !animator) return;
            foreach (var state in states)
            {
                var r = state.renderer;
                if (!r) continue;
                Bounds coverage = default;
                for (int corner = 0; corner < 8; corner++)
                {
                    Vector3 point = characterEnvelope.center + Vector3.Scale(characterEnvelope.extents,
                        new Vector3((corner & 1) == 0 ? -1f : 1f,
                            (corner & 2) == 0 ? -1f : 1f, (corner & 4) == 0 ? -1f : 1f));
                    point = r.transform.InverseTransformPoint(animator.transform.TransformPoint(point));
                    if (corner == 0) coverage = new Bounds(point, Vector3.zero);
                    else coverage.Encapsulate(point);
                }
                r.localBounds = coverage;
            }
        }

        public void Dispose()
        {
            if (disposed) return;
            disposed = true;
            if (animator) animator.cullingMode = previousCulling;
            foreach (var state in states)
            {
                if (!state.renderer) continue;
                state.renderer.updateWhenOffscreen = state.updateOffscreen;
                state.renderer.allowOcclusionWhenDynamic = state.occlusion;
                state.renderer.localBounds = state.bounds;
            }
        }
    }
}
