using System;
using UnityEngine;

public class DialogueManager : MonoBehaviour
{
	public static DialogueManager instance;

	public event Action onDialogue1;

	public event Action onDialogue2;

	public event Action onDialogue3;

	private void Awake()
	{
		instance = this;
	}

	public void Dialogue1()
	{
		if (this.onDialogue1 != null)
		{
			this.onDialogue1();
		}
	}

	public void Dialogue2()
	{
		if (this.onDialogue2 != null)
		{
			this.onDialogue2();
		}
	}

	public void Dialogue3()
	{
		if (this.onDialogue3 != null)
		{
			this.onDialogue3();
		}
	}
}
