using UnityEngine;

public class GunParent : MonoBehaviour
{
	public Gun gun;

	public void ShellParticles()
	{
		gun.CreateParticles();
	}

	public void SetState(Gun.State state)
	{
		gun.state = state;
	}
}
