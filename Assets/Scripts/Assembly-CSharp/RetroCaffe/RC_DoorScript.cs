using UnityEngine;

namespace RetroCaffe
{
	public class RC_DoorScript : MonoBehaviour
	{
		public string playerTag = "Player";

		private bool inTrigger;

		private Animation doorAnim;

		public AnimationClip anim;

		private bool isOpen;

		private void Start()
		{
			if (GetComponent<Animation>() != null)
			{
				doorAnim = GetComponent<Animation>();
			}
		}

		private void Update()
		{
			if (inTrigger && Input.GetKeyDown(KeyCode.E))
			{
				if (isOpen)
				{
					OpenCloseDoor(1f, -1f);
					isOpen = false;
				}
				else
				{
					OpenCloseDoor(0f, 1f);
					isOpen = true;
				}
			}
		}

		public void OpenCloseDoor(float _time, float _speed)
		{
			doorAnim[anim.name].normalizedTime = _time;
			doorAnim[anim.name].speed = _speed;
			doorAnim.Play();
		}

		private void OnTriggerEnter(Collider other)
		{
			if (other.gameObject.tag == playerTag)
			{
				inTrigger = true;
			}
		}

		private void OnTriggerExit(Collider other)
		{
			if (other.gameObject.tag == playerTag)
			{
				inTrigger = false;
			}
		}
	}
}
