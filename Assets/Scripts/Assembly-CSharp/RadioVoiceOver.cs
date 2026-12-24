using UnityEngine;
using Yarn.Unity;

public class RadioVoiceOver : MonoBehaviour
{
	public AudioSource radioVOAS;

	public AudioClip[] seq1RadioClips;

	public AudioClip[] seq3RadioClips;

	public AudioClip[] seq4RadioClips;

	public AudioClip[] seq5RadioClips;

	public AudioClip[] seq6RadioClips;

	public AudioClip[] seq7RadioClips;

	public AudioClip[] seq8RadioClips;

	public AudioClip[] hikerRadioClips;

	[YarnCommand("VO_SEQ1")]
	public void VO_Seq1(string index)
	{
		radioVOAS.clip = seq1RadioClips[int.Parse(index)];
		radioVOAS.Play();
	}

	[YarnCommand("VO_SEQ3")]
	public void VO_Seq3(string index)
	{
		radioVOAS.clip = seq3RadioClips[int.Parse(index)];
		radioVOAS.Play();
	}

	[YarnCommand("VO_SEQ4")]
	public void VO_Seq4(string index)
	{
		radioVOAS.clip = seq4RadioClips[int.Parse(index)];
		radioVOAS.Play();
	}

	[YarnCommand("VO_SEQ5")]
	public void VO_Seq5(string index)
	{
		radioVOAS.clip = seq5RadioClips[int.Parse(index)];
		radioVOAS.Play();
	}

	[YarnCommand("VO_SEQ6")]
	public void VO_Seq6(string index)
	{
		radioVOAS.clip = seq6RadioClips[int.Parse(index)];
		radioVOAS.Play();
	}

	[YarnCommand("VO_SEQ7")]
	public void VO_Seq7(string index)
	{
		radioVOAS.clip = seq7RadioClips[int.Parse(index)];
		radioVOAS.Play();
	}

	[YarnCommand("VO_SEQ8")]
	public void VO_Seq8(string index)
	{
		radioVOAS.clip = seq8RadioClips[int.Parse(index)];
		radioVOAS.Play();
	}

	[YarnCommand("VO_HIKER")]
	public void VO_Hiker(string index)
	{
		radioVOAS.clip = hikerRadioClips[int.Parse(index)];
		radioVOAS.Play();
	}
}
