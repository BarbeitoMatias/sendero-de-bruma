using UnityEngine;
using UnityEngine.SceneManagement;

[RequireComponent(typeof(CharacterController))]
public class FPSController : MonoBehaviour
{
	[Header("Parameters")]
	[SerializeField]
	private float walkingSpeed = 3f;

	[SerializeField]
	private float gravity = 8f;

	[Header("Look Parameters")]
	[SerializeField]
	[Range(1f, 10f)]
	private float lookSpeedX = 2f;

	[SerializeField]
	[Range(1f, 10f)]
	private float lookSpeedY = 2f;

	[SerializeField]
	[Range(1f, 180f)]
	private float upperLookLimit = 80f;

	[SerializeField]
	[Range(1f, 180f)]
	private float lowerLookLimit = 80f;

	private Camera playerCamera;

	private CharacterController characterController;

	private Vector3 forward;

	private Vector3 right;

	private Vector3 moveDirection;

	private Vector2 currentInput;

	private float rotationX;

	private void Awake()
	{
		CacheComponents();
		LockCursor(CursorLockMode.Locked);
	}

	private void Update()
	{
		HandleMovementInput();
		HandleMouseLook();
		HandleResetCheck();
		ApplyFinalMovements();
	}

	private void CacheComponents()
	{
		playerCamera = GetComponentInChildren<Camera>();
		characterController = GetComponent<CharacterController>();
	}

	private void HandleMovementInput()
	{
		forward = base.transform.TransformDirection(Vector3.forward);
		right = base.transform.TransformDirection(Vector3.right);
		currentInput = new Vector2(walkingSpeed * Input.GetAxis("Vertical"), walkingSpeed * Input.GetAxis("Horizontal"));
		float y = moveDirection.y;
		moveDirection = forward * currentInput.x + right * currentInput.y;
		moveDirection.y = y;
	}

	private void HandleMouseLook()
	{
		rotationX += (0f - Input.GetAxis("Mouse Y")) * lookSpeedY;
		rotationX = Mathf.Clamp(rotationX, 0f - upperLookLimit, lowerLookLimit);
		playerCamera.transform.localRotation = Quaternion.Euler(rotationX, 0f, 0f);
		base.transform.rotation *= Quaternion.Euler(0f, Input.GetAxis("Mouse X") * lookSpeedX, 0f);
	}

	private void ApplyFinalMovements()
	{
		if (!characterController.isGrounded)
		{
			moveDirection.y -= gravity * Time.deltaTime;
		}
		characterController.Move(moveDirection * Time.deltaTime);
	}

	public void LockCursor(CursorLockMode lockMode)
	{
		Cursor.lockState = lockMode;
		Cursor.visible = lockMode != CursorLockMode.Locked;
	}

	public void HandleResetCheck()
	{
		if (Input.GetKeyDown(KeyCode.R))
		{
			SceneManager.LoadScene(0);
		}
	}
}
