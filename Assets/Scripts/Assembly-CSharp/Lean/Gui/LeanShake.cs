using System;
using Lean.Common;
using UnityEngine;
using UnityEngine.Serialization;

namespace Lean.Gui
{
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanShake")]
	[AddComponentMenu("Lean/GUI/Lean Shake")]
	public class LeanShake : MonoBehaviour
	{
		[SerializeField]
		private float speed = 0.5f;

		[SerializeField]
		private float strength = 20f;

		[SerializeField]
		private float multiplier = 1f;

		[FormerlySerializedAs("Dampening")]
		[SerializeField]
		private float damping;

		[SerializeField]
		private float reduction;

		[SerializeField]
		private Vector3 shakePosition = new Vector3(1f, 1f, 0f);

		[SerializeField]
		private Vector3 shakeRotation = new Vector3(0f, 0f, 1f);

		[SerializeField]
		private Vector3 offsetPosition;

		[SerializeField]
		private Vector3 offsetRotation;

		[SerializeField]
		private Vector3 localPosition;

		[SerializeField]
		private Quaternion localRotation;

		[SerializeField]
		private Vector3 expectedPosition;

		[SerializeField]
		private Quaternion expectedRotation;

		[NonSerialized]
		private RectTransform cachedRectTransform;

		public float Speed
		{
			get
			{
				return speed;
			}
			set
			{
				speed = value;
			}
		}

		public float Strength
		{
			get
			{
				return strength;
			}
			set
			{
				strength = value;
			}
		}

		public float Multiplier
		{
			get
			{
				return multiplier;
			}
			set
			{
				multiplier = value;
			}
		}

		public float Damping
		{
			get
			{
				return damping;
			}
			set
			{
				damping = value;
			}
		}

		public float Reduction
		{
			get
			{
				return reduction;
			}
			set
			{
				reduction = value;
			}
		}

		public Vector3 ShakePosition
		{
			get
			{
				return shakePosition;
			}
			set
			{
				shakePosition = value;
			}
		}

		public Vector3 ShakeRotation
		{
			get
			{
				return shakeRotation;
			}
			set
			{
				shakeRotation = value;
			}
		}

		public void Shake(float addedStrength)
		{
			strength += addedStrength;
		}

		protected virtual void Start()
		{
			offsetPosition.x = UnityEngine.Random.Range(0f, 2f);
			offsetPosition.y = UnityEngine.Random.Range(0f, 2f);
			offsetPosition.z = UnityEngine.Random.Range(0f, 2f);
			offsetRotation.x = UnityEngine.Random.Range(0f, 2f);
			offsetRotation.y = UnityEngine.Random.Range(0f, 2f);
			offsetRotation.z = UnityEngine.Random.Range(0f, 2f);
			Transform transform = base.transform;
			RectTransform rectTransform = base.transform as RectTransform;
			localRotation = (expectedRotation = transform.localRotation);
			if (rectTransform != null)
			{
				localPosition = (expectedPosition = rectTransform.anchoredPosition3D);
			}
			else
			{
				localPosition = (expectedPosition = transform.localPosition);
			}
		}

		protected virtual void Update()
		{
			float dampenFactor = LeanHelper.GetDampenFactor(damping, Time.deltaTime);
			Vector3 vector = default(Vector3);
			Vector3 vector2 = default(Vector3);
			strength = Mathf.Lerp(strength, 0f, dampenFactor);
			strength = Mathf.MoveTowards(strength, 0f, reduction * Time.deltaTime);
			vector.x = Sample(ref offsetPosition.x, 29f) * shakePosition.x;
			vector.y = Sample(ref offsetPosition.y, 31f) * shakePosition.y;
			vector.z = Sample(ref offsetPosition.z, 37f) * shakePosition.z;
			vector2.x = Sample(ref offsetRotation.x, 41f) * shakeRotation.x;
			vector2.y = Sample(ref offsetRotation.y, 43f) * shakeRotation.y;
			vector2.z = Sample(ref offsetRotation.z, 47.9f) * shakeRotation.z;
			Transform transform = base.transform;
			RectTransform rectTransform = base.transform as RectTransform;
			Quaternion quaternion = transform.localRotation;
			if (quaternion != expectedRotation)
			{
				localRotation = quaternion;
			}
			transform.localRotation = (expectedRotation = localRotation * Quaternion.Euler(vector2 * strength * multiplier));
			if (rectTransform != null)
			{
				Vector3 anchoredPosition3D = rectTransform.anchoredPosition3D;
				if (anchoredPosition3D != expectedPosition)
				{
					localPosition = anchoredPosition3D;
				}
				rectTransform.anchoredPosition3D = (expectedPosition = localPosition + vector * strength * multiplier);
			}
			else
			{
				Vector3 vector3 = transform.localPosition;
				if (vector3 != expectedPosition)
				{
					localPosition = vector3;
				}
				transform.localPosition = (expectedPosition = localPosition + vector * strength * multiplier);
			}
		}

		private float Sample(ref float x, float prime)
		{
			x = (x + speed * prime * Time.deltaTime) % 2f;
			return Mathf.SmoothStep(-1f, 1f, (x > 1f) ? (2f - x) : x);
		}
	}
}
