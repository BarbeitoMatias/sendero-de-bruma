using System.Collections;
using System.Collections.Generic;
using Lean.Gui;
using UnityEngine;
using UnityEngine.UI;

public class NotifSystem : MonoBehaviour
{
	public LeanPulse notif;

	public Text senderNameText;

	public Text notificationText;

	public AudioSource messageSentSFX;

	public AudioClip messageSentSound;

	public AudioSource notifSoundSFX;

	public AudioClip notifSound;

	public AudioSource messageNotDeliveredSFX;

	public AudioClip messageNotDeliveredSound;

	[SerializeField]
	public List<Character> characters;

	private int lastBatch;

	[SerializeField]
	public List<OpenAtStart> list;

	private string dummyName = "Kayla";

	public void Start()
	{
		foreach (Character character in characters)
		{
			foreach (BatchOfMessages batch in character.batches)
			{
				foreach (GameObject item in batch.message)
				{
					item.gameObject.SetActive(value: false);
				}
			}
		}
	}

	public void OpenPhone()
	{
		int num = 0;
		foreach (Character character in characters)
		{
			foreach (BatchOfMessages batch in character.batches)
			{
				if (batch.pendingReply && !batch.loadReplyOneByOne)
				{
					LoadReply("Kayla", num);
					batch.pendingReply = false;
				}
				else if (batch.pendingReply && batch.loadReplyOneByOne)
				{
					Debug.Log("LoadReplyOneByOne");
					batch.pendingReply = false;
					LoadReplyOneByOne("Kayla", num);
				}
				num++;
			}
		}
	}

	public void CreateNotifKayla(int batchNumber)
	{
		Debug.Log("created Notif: " + batchNumber);
		StartCoroutine(_CreateNotif(dummyName, batchNumber));
		IEnumerator _CreateNotif(string name, int num)
		{
			yield return new WaitForSeconds(0.5f);
			if (name == "Kayla")
			{
				senderNameText.text = "Kayla Nelson";
				notificationText.text = characters[0].batches[num].numberOfMessages + " Text Message";
				foreach (GameObject item in characters[0].batches[num].message)
				{
					item.SetActive(value: true);
				}
			}
			notif.Pulse();
			NotifSFX();
			GameManager.instance.phone.ResetScroll();
			if (GameManager.instance.isPaused)
			{
				LoadReply(name, num + 1);
			}
			else
			{
				characters[0].batches[num + 1].pendingReply = true;
			}
		}
	}

	public void CreateNotif(int batchNumber, string text = null)
	{
		Debug.Log("created Notif: " + batchNumber);
		StartCoroutine(_CreateNotif(dummyName, batchNumber));
		IEnumerator _CreateNotif(string name, int num)
		{
			yield return new WaitForSeconds(0.5f);
			if (name == "Kayla")
			{
				senderNameText.text = "Kayla Nelson";
				if (text == null)
				{
					notificationText.text = characters[0].batches[num].numberOfMessages + " Text Message";
				}
				else
				{
					notificationText.text = text;
				}
				foreach (GameObject item in characters[0].batches[num].message)
				{
					item.SetActive(value: true);
				}
			}
			notif.Pulse();
			NotifSFX();
			GameManager.instance.phone.ResetScroll();
			if (GameManager.instance.isPaused)
			{
				LoadReply(name, num + 1);
			}
			else
			{
				characters[0].batches[num + 1].pendingReply = true;
			}
		}
	}

	public void FakeNotif(string text)
	{
		StartCoroutine(_FakeNotif(text));
		IEnumerator _FakeNotif(string text2)
		{
			yield return new WaitForSeconds(0.5f);
			senderNameText.text = "Kayla Nelson";
			notificationText.text = text2;
			notif.GetComponent<LeanPulse>().Pulse();
			NotifSFX();
		}
	}

	public void CreateNewNotif(int batchNumber)
	{
		Debug.Log("created Notif: " + batchNumber);
		string text = "Kayla";
		StartCoroutine(_CreateNotif(text, batchNumber));
		IEnumerator _CreateNotif(string name, int num)
		{
			notif.GetComponent<RectTransform>();
			yield return new WaitForSeconds(0.5f);
			if (name == "Kayla")
			{
				notif.GetComponent<NewNotif>().senderNameText.text = "Kayla Nelson";
				notif.GetComponent<NewNotif>().notificationText.text = characters[0].batches[num].numberOfMessages + " Text Message";
				foreach (GameObject item in characters[0].batches[num].message)
				{
					item.SetActive(value: true);
				}
			}
			notif.GetComponent<LeanPulse>().Pulse();
			NotifSFX();
			GameManager.instance.phone.ResetScroll();
			if (GameManager.instance.isPaused)
			{
				LoadReply(name, num + 1);
			}
			else
			{
				characters[0].batches[num + 1].pendingReply = true;
			}
		}
	}

	public void LoadReply(string name, int batchNumber)
	{
		StartCoroutine(_LoadReply(name, batchNumber));
		IEnumerator _LoadReply(string text, int index)
		{
			yield return new WaitForSeconds(1.2f);
			characters[0].characterPanel.LastSibling();
			if (text == "Kayla")
			{
				foreach (GameObject item in characters[0].batches[index].message)
				{
					item.SetActive(value: true);
				}
			}
			GameManager.instance.phone.ResetScroll();
			MessageSentSFX();
			if (characters[0].batches[index].nextInSomeTime)
			{
				NextText(characters[0].batches[index].timeTillNext);
			}
			lastBatch = index;
		}
	}

	public void LoadReplyOneByOne(string name, int batchNumber)
	{
		StartCoroutine(_LoadReply(name, batchNumber));
		IEnumerator _LoadReply(string text, int index)
		{
			yield return new WaitForSeconds(1.2f);
			characters[0].characterPanel.LastSibling();
			float timer = 0.5f;
			bool done = false;
			int messageValue = 0;
			while (!done)
			{
				timer -= Time.deltaTime;
				if (timer <= 0f)
				{
					timer = Random.Range(0.1f, 0.5f);
					if (characters[0].batches[index].notDeliveredBatch && characters[0].batches[index].message[messageValue].name.Contains("Player"))
					{
						MessageNotDeliveredSFX();
					}
					characters[0].batches[index].message[messageValue].SetActive(value: true);
					if (messageValue == characters[0].batches[index].message.Count - 1)
					{
						done = true;
					}
					else
					{
						messageValue++;
					}
					GameManager.instance.phone.ResetScroll();
					if (!characters[0].batches[index].notDeliveredBatch)
					{
						MessageSentSFX();
					}
				}
				yield return null;
			}
			if (characters[0].batches[index].nextInSomeTime)
			{
				NextText(characters[0].batches[index].timeTillNext);
			}
			lastBatch = index;
		}
	}

	public void MessageSentSFX()
	{
		messageSentSFX.PlayOneShot(messageSentSound, 0.75f);
	}

	public void MessageNotDeliveredSFX()
	{
		messageNotDeliveredSFX.PlayOneShot(messageNotDeliveredSound, 0.75f);
	}

	public void NotifSFX()
	{
		notifSoundSFX.PlayOneShot(notifSound, 1f);
	}

	public void NextText(float time)
	{
		StartCoroutine(_NextText(time));
	}

	public IEnumerator _NextText(float time)
	{
		yield return new WaitForSeconds(time);
		GameManager.instance.uIManager.notifSystem.CreateNotif(lastBatch + 1);
	}
}
