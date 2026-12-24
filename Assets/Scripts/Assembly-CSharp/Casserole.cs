using System.Collections;
using UnityEngine;

public class Casserole : MonoBehaviour
{
	public bool isPickable;

	public bool casseroleEmpty = true;

	public bool allIngredientsIn;

	public int ingredientsIn;

	public GameObject ingredientsParent;

	public GameObject cheese;

	public GameObject pasta;

	public GameObject pepperoni;

	public GameObject sauce;

	public GameObject tomato;

	public bool cheeseIn;

	public bool pastaIn;

	public bool pepperoniIn;

	public bool sauceIn;

	public bool tomatoIn;

	public AudioSource cheeseAS;

	public AudioSource pastaAS;

	public AudioSource pepperoniAS;

	public AudioSource sauceAS;

	public AudioSource tomatoAS;

	public GameObject finishedParent;

	public GameObject[] finishedGameobjects;

	public int finishedInt;

	public MeshRenderer meshRenderer;

	public Material casseroleBaked;

	public GameObject pointLight;

	public AudioSource eatingAS;

	public bool isEating;

	public bool isCold;

	public ParticleSystem smoke1;

	public ParticleSystem smoke2;

	public void SetCheese()
	{
		cheese.SetActive(value: true);
		cheeseIn = true;
		cheeseAS.Play();
		CheckIfIngredientsDone();
		casseroleEmpty = false;
		ingredientsIn++;
	}

	public void SetPasta()
	{
		pasta.SetActive(value: true);
		pastaIn = true;
		pastaAS.Play();
		CheckIfIngredientsDone();
		casseroleEmpty = false;
		ingredientsIn++;
	}

	public void SetPepperoni()
	{
		pepperoni.SetActive(value: true);
		pepperoniIn = true;
		pepperoniAS.Play();
		CheckIfIngredientsDone();
		casseroleEmpty = false;
		ingredientsIn++;
	}

	public void SetSauce()
	{
		sauce.SetActive(value: true);
		sauceIn = true;
		sauceAS.Play();
		CheckIfIngredientsDone();
		casseroleEmpty = false;
		ingredientsIn++;
	}

	public void SetTomato()
	{
		tomato.SetActive(value: true);
		tomatoIn = true;
		tomatoAS.Play();
		CheckIfIngredientsDone();
		casseroleEmpty = false;
		ingredientsIn++;
	}

	public void CheckIfIngredientsDone()
	{
		if (cheeseIn && pastaIn && pepperoniIn && sauceIn && tomatoIn)
		{
			allIngredientsIn = true;
			isPickable = true;
		}
	}

	public void FinishBaking()
	{
		ingredientsParent.SetActive(value: false);
		finishedParent.SetActive(value: true);
		finishedInt = 0;
		finishedGameobjects[finishedInt].SetActive(value: true);
		meshRenderer.material = casseroleBaked;
	}

	public void Eat()
	{
		if (!isEating)
		{
			if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4 && finishedInt == 4)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "AlreadyFull"), 5f);
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
			}
			else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6 && finishedInt == 8)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq6DoneWithIt"), 5f);
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
			}
			else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6 && isCold)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ColdFood"), 5f);
			}
			else if (finishedInt <= 7)
			{
				StartCoroutine(_Eat());
			}
		}
		IEnumerator _Eat()
		{
			GameManager.instance.uIManager.controlsText.text = "";
			isEating = true;
			eatingAS.Play();
			finishedGameobjects[finishedInt].SetActive(value: false);
			finishedInt++;
			if (finishedInt <= 7)
			{
				finishedGameobjects[finishedInt].SetActive(value: true);
			}
			yield return new WaitForSeconds(5f);
			eatingAS.Pause();
			isEating = false;
		}
	}

	public void HalfEaten()
	{
		ingredientsParent.SetActive(value: false);
		finishedParent.SetActive(value: true);
		finishedInt = 4;
		finishedGameobjects[0].SetActive(value: false);
		finishedGameobjects[finishedInt].SetActive(value: true);
		meshRenderer.material = casseroleBaked;
		isPickable = true;
		isCold = true;
	}

	public void PlayPS()
	{
		smoke1.Play();
		smoke2.Play();
	}

	public void StopPS()
	{
		smoke1.Stop();
		smoke2.Stop();
	}
}
