using UnityEngine;

namespace ScratchCardAsset.Core.ScratchData
{
	public class Triangle
	{
		private readonly Vector3 v0;

		private readonly Vector3 v1;

		private readonly Vector3 v2;

		private readonly Vector2 uv0;

		private readonly Vector2 uv1;

		private readonly Vector2 uv2;

		public Triangle(Vector3 vertex0, Vector3 vertex1, Vector3 vertex2, Vector2 uv0, Vector2 uv1, Vector2 uv2)
		{
			v0 = vertex0;
			v1 = vertex1;
			v2 = vertex2;
			this.uv0 = uv0;
			this.uv1 = uv1;
			this.uv2 = uv2;
		}

		public Vector2 GetUV(Vector3 point)
		{
			Vector3 vector = v0 - point;
			Vector3 vector2 = v1 - point;
			Vector3 vector3 = v2 - point;
			Vector3 lhs = Vector3.Cross(v0 - v1, v0 - v2);
			Vector3 rhs = Vector3.Cross(vector2, vector3);
			Vector3 rhs2 = Vector3.Cross(vector3, vector);
			Vector3 rhs3 = Vector3.Cross(vector, vector2);
			float magnitude = lhs.magnitude;
			float num = rhs.magnitude / magnitude * Mathf.Sign(Vector3.Dot(lhs, rhs));
			float num2 = rhs2.magnitude / magnitude * Mathf.Sign(Vector3.Dot(lhs, rhs2));
			float num3 = rhs3.magnitude / magnitude * Mathf.Sign(Vector3.Dot(lhs, rhs3));
			return uv0 * num + uv1 * num2 + uv2 * num3;
		}
	}
}
