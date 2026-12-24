using System.Collections;
using DG.Tweening;
using UnityEngine;

public class FoodTray : MonoBehaviour
{
	public enum FoodOrder
	{
		Burger = 0,
		Sandwich = 1,
		MeatballSub = 2
	}

	public enum DrinkOrder
	{
		Soda = 0,
		Coffee = 1,
		Slush = 2
	}

	public FoodOrder foodOrder;

	public DrinkOrder drinkOrder;

	public bool mainEaten;

	public bool sideEaten;

	public bool drinkDrunk;

	public GameObject orderTray;

	public GameObject burger;

	public GameObject sandwich;

	public GameObject meatball;

	public GameObject soda;

	public GameObject coffee;

	public GameObject slush;

	public GameObject burgerCollider;

	public GameObject friesCollider;

	public GameObject sandwichCollider;

	public GameObject onionringsCollider;

	public GameObject meatballSubCollider;

	public GameObject nuggetsSubCollider;

	public GameObject coffeeCollider;

	public GameObject sodaCollider;

	public GameObject sodaFull;

	public GameObject sodaEmpty;

	public GameObject slushCollider;

	public GameObject slushFull;

	public GameObject slushEmpty;

	public AudioSource eatMainAudioSource;

	public AudioSource eatSideAudioSource;

	public AudioSource drinkAudioSource;

	public AudioSource trayDownAudioSource;

	public LayerMask layerMask;

	public bool eating;

	public bool inCooldown;

	public bool doneEating;

	private int itemsConsumed;

	public void SetFoodTray()
	{
		trayDownAudioSource.Play();
		orderTray.SetActive(value: true);
		float num = GameManager.instance.dinerManager.foodOrder;
		if (num != 1f)
		{
			if (num != 2f)
			{
				if (num == 3f)
				{
					meatball.SetActive(value: true);
					foodOrder = FoodOrder.MeatballSub;
				}
			}
			else
			{
				sandwich.SetActive(value: true);
				foodOrder = FoodOrder.Sandwich;
			}
		}
		else
		{
			burger.SetActive(value: true);
			foodOrder = FoodOrder.Burger;
		}
		num = GameManager.instance.dinerManager.drinkOrder;
		if (num != 1f)
		{
			if (num != 2f)
			{
				if (num == 3f)
				{
					slush.SetActive(value: true);
					drinkOrder = DrinkOrder.Slush;
				}
			}
			else
			{
				coffee.SetActive(value: true);
				drinkOrder = DrinkOrder.Coffee;
			}
		}
		else
		{
			soda.SetActive(value: true);
			drinkOrder = DrinkOrder.Soda;
		}
	}

	public void EatFood()
	{
		if (eating || !Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) || !GameManager.instance.inputHandler.mouseLeftClickDown)
		{
			return;
		}
		if (!mainEaten)
		{
			switch (foodOrder)
			{
			case FoodOrder.Burger:
				if (hitInfo.collider.gameObject == burgerCollider.gameObject)
				{
					mainEaten = true;
					StartCoroutine(Cooldown(eatMainAudioSource, burgerCollider.gameObject));
				}
				break;
			case FoodOrder.Sandwich:
				if (hitInfo.collider.gameObject == sandwichCollider.gameObject)
				{
					mainEaten = true;
					StartCoroutine(Cooldown(eatMainAudioSource, sandwichCollider.gameObject));
				}
				break;
			case FoodOrder.MeatballSub:
				if (hitInfo.collider.gameObject == meatballSubCollider.gameObject)
				{
					mainEaten = true;
					StartCoroutine(Cooldown(eatMainAudioSource, meatballSubCollider.gameObject));
				}
				break;
			}
		}
		if (!sideEaten)
		{
			switch (foodOrder)
			{
			case FoodOrder.Burger:
				if (hitInfo.collider.gameObject == friesCollider.gameObject)
				{
					sideEaten = true;
					StartCoroutine(Cooldown(eatSideAudioSource, friesCollider.gameObject));
				}
				break;
			case FoodOrder.Sandwich:
				if (hitInfo.collider.gameObject == onionringsCollider.gameObject)
				{
					sideEaten = true;
					StartCoroutine(Cooldown(eatSideAudioSource, onionringsCollider.gameObject));
				}
				break;
			case FoodOrder.MeatballSub:
				if (hitInfo.collider.gameObject == nuggetsSubCollider.gameObject)
				{
					sideEaten = true;
					StartCoroutine(Cooldown(eatSideAudioSource, nuggetsSubCollider.gameObject));
				}
				break;
			}
		}
		if (drinkDrunk)
		{
			return;
		}
		switch (drinkOrder)
		{
		case DrinkOrder.Soda:
			if (hitInfo.collider.gameObject == sodaCollider.gameObject)
			{
				drinkDrunk = true;
				StartCoroutine(Cooldown(drinkAudioSource, sodaCollider, hide: false, DrinkOrder.Soda));
			}
			break;
		case DrinkOrder.Coffee:
			if (hitInfo.collider.gameObject == coffeeCollider.gameObject)
			{
				drinkDrunk = true;
				StartCoroutine(Cooldown(drinkAudioSource, coffeeCollider, hide: false));
			}
			break;
		case DrinkOrder.Slush:
			if (hitInfo.collider.gameObject == slushCollider.gameObject)
			{
				drinkDrunk = true;
				StartCoroutine(Cooldown(drinkAudioSource, slushCollider, hide: false, DrinkOrder.Slush));
			}
			break;
		}
	}

	public void ItemsConsumed()
	{
		itemsConsumed++;
		if (itemsConsumed == 1)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "WhileBeforeMeal"));
		}
		else if (itemsConsumed == 2)
		{
			GameManager.instance.uIManager.notifSystem.CreateNotifKayla(4);
		}
	}

	public IEnumerator Cooldown(AudioSource sfx, GameObject gameObject, bool hide = true, DrinkOrder? drinkOrder = null)
	{
		StartCoroutine(GameManager.instance.dinerManager.activeBooth.fovFood.ZoomIn(sfx.clip.length));
		GameManager.instance.dinerManager.activeBooth.movingCam.enabled = false;
		gameObject.GetComponent<BoxCollider>().enabled = false;
		eating = true;
		Vector3 originalPos = gameObject.transform.position;
		gameObject.transform.DOMoveY(gameObject.transform.position.y + 0.05f, 1f).SetEase(Ease.InOutCubic);
		StartCoroutine(Hover(gameObject.transform));
		sfx.Play();
		GameManager.instance.uIManager.consumeSlider.Slider(sfx.clip.length);
		yield return new WaitForSeconds(sfx.clip.length);
		ItemsConsumed();
		sfx.Stop();
		eating = false;
		if (mainEaten && sideEaten && drinkDrunk)
		{
			doneEating = true;
			GameManager.instance.dinerManager.FinishEating();
		}
		if (hide)
		{
			gameObject.gameObject.SetActive(value: false);
			GameManager.instance.dinerManager.activeBooth.movingCam.enabled = true;
			GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = true;
			yield break;
		}
		gameObject.transform.DOMoveY(originalPos.y, 1f).SetEase(Ease.InOutCubic);
		if (drinkOrder.HasValue)
		{
			if (drinkOrder == DrinkOrder.Soda)
			{
				sodaFull.SetActive(value: false);
				sodaEmpty.SetActive(value: true);
			}
			else if (drinkOrder == DrinkOrder.Slush)
			{
				slushFull.SetActive(value: false);
				slushEmpty.SetActive(value: true);
			}
		}
		GameManager.instance.dinerManager.activeBooth.movingCam.enabled = true;
		GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = true;
		StopAllCoroutines();
	}

	public IEnumerator Hover(Transform transform)
	{
		yield return new WaitForSeconds(1f);
		transform.DOMoveY(transform.position.y + 0.01f, 1f).SetEase(Ease.Linear);
		yield return new WaitForSeconds(1f);
		transform.DOMoveY(transform.position.y - 0.01f, 1f).SetEase(Ease.Linear);
		yield return new WaitForSeconds(1f);
		StartCoroutine(Hover(transform));
	}
}
