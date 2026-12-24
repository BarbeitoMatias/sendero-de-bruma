using Steamworks;
using Steamworks.Data;
using UnityEngine;
using Yarn.Unity;

public class steamAch : MonoBehaviour
{
	private Achievement ach;

	public float readingTime;

	private bool once;

	private void Start()
	{
	}

	public void ReadingNow()
	{
		readingTime += Time.deltaTime;
	}

	private void Update()
	{
		if (readingTime > 120f && !once)
		{
			UnlockAchievement("READER");
			once = true;
		}
	}

	public void UnlockAchievement(string ID)
	{
		if (SteamClient.IsValid)
		{
			ach = new Achievement(ID);
			ach.Trigger();
			Debug.Log("Achievemnet Unlocked: " + ID);
		}
	}

	[YarnCommand("Talkative")]
	public void Talkative()
	{
		UnlockAchievement("TALKATIVE");
	}

	[YarnCommand("Generous")]
	public void Generous()
	{
		UnlockAchievement("GENEROUS");
	}
}
