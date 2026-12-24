using System;
using System.Collections.Generic;

[Serializable]
public class Character
{
	public enum CharacterName
	{
		Kayla = 0,
		Mitch = 1
	}

	public CharacterName characterName;

	public setAsLastSibling characterPanel;

	public List<BatchOfMessages> batches;
}
