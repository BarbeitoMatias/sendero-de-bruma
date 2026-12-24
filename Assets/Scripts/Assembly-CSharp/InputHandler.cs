using UnityEngine;

public class InputHandler : MonoBehaviour
{
	public bool mouseInteraction;

	public float horizontalInput { get; private set; }

	public float verticalInput { get; private set; }

	public float mouseX { get; private set; }

	public float mouseY { get; private set; }

	public Vector2 mousePosition { get; private set; }

	public bool mouseLeftClick { get; private set; }

	public bool mouseLeftClickUp { get; private set; }

	public bool mouseLeftClickDown { get; private set; }

	public bool mouseRightClick { get; private set; }

	public bool mouseRightClickUp { get; private set; }

	public bool mouseRightClickDown { get; private set; }

	public bool spaceInput { get; private set; }

	public bool gDown { get; private set; }

	public bool fDown { get; private set; }

	private void Update()
	{
		horizontalInput = Input.GetAxis("Horizontal");
		verticalInput = Input.GetAxis("Vertical");
		mouseX = Input.GetAxis("Mouse X");
		mouseY = Input.GetAxis("Mouse Y");
		mousePosition = Input.mousePosition;
		mouseLeftClick = Input.GetMouseButton(0);
		mouseLeftClickDown = Input.GetMouseButtonDown(0);
		mouseLeftClickUp = Input.GetMouseButtonDown(0);
		mouseRightClick = Input.GetMouseButton(1);
		mouseRightClickDown = Input.GetMouseButtonDown(1);
		mouseRightClickUp = Input.GetMouseButtonUp(1);
		spaceInput = Input.GetKeyDown(KeyCode.Space);
		gDown = Input.GetKeyDown(KeyCode.G);
		fDown = Input.GetKeyDown(KeyCode.F);
		if (mouseLeftClickDown)
		{
			mouseInteraction = true;
		}
	}
}
