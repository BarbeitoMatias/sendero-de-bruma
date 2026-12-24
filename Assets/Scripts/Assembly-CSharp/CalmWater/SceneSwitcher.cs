using UnityEngine;
using UnityEngine.SceneManagement;

namespace CalmWater
{
	public class SceneSwitcher : MonoBehaviour
	{
		public void SwitchLevel(string level)
		{
			SceneManager.LoadScene(level);
		}
	}
}
