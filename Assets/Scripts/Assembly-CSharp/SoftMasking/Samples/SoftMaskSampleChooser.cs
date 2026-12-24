using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

namespace SoftMasking.Samples
{
	public class SoftMaskSampleChooser : MonoBehaviour
	{
		public Dropdown dropdown;

		public Text fallbackLabel;

		public void Start()
		{
			string activeSceneName = SceneManager.GetActiveScene().name;
			dropdown.value = dropdown.options.FindIndex((Dropdown.OptionData x) => x.text == activeSceneName);
			dropdown.onValueChanged.AddListener(Choose);
		}

		public void Choose(int sampleIndex)
		{
			SceneManager.LoadScene(dropdown.options[sampleIndex].text);
		}
	}
}
