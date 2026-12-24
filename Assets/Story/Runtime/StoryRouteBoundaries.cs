using UnityEngine;

namespace Sendero.Story
{
    // New story-only collision layout. Original terrain, trees, art and roads are untouched.
    // Serialized walls are disabled in the saved Edit scene and in exploration mode.
    [DefaultExecutionOrder(-1300)]
    public sealed class StoryRouteBoundaries : MonoBehaviour
    {
        public BoxCollider[] walls;
        public Vector3[] dirtCenterline;
        public Vector2 asphaltZRange = new Vector2(4f, 190f);
        public float asphaltX = 120f, asphaltHalfWidth = 10f, dirtHalfWidth = 8f;
        public Vector3 parkingCenter;
        public Vector2 parkingSize = new Vector2(6f, 8f);
        public bool onlyDuringStory = true;
        bool applied;
        bool lastActive;

        void Awake() { Apply(false); }
        void Update()
        {
            var director = StoryDirector.Instance;
            Apply(!onlyDuringStory || (director && director.Active));
        }
        public void Apply(bool active)
        {
            if (applied && lastActive == active) return;
            applied = true; lastActive = active;
            if (walls == null) return;
            foreach (var wall in walls) if (wall) wall.enabled = active;
        }
        void OnDisable() { Apply(false); }

#if UNITY_EDITOR
        void OnDrawGizmosSelected()
        {
            if (walls == null) return;
            var previous = Gizmos.matrix;
            Gizmos.color = new Color(.85f, .47f, .13f, .55f);
            foreach (var wall in walls)
            {
                if (!wall) continue;
                Gizmos.matrix = wall.transform.localToWorldMatrix;
                Gizmos.DrawWireCube(wall.center, wall.size);
            }
            Gizmos.matrix = previous;
        }
#endif
    }
}
