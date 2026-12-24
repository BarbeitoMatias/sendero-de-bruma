using UnityEngine;

public class micInput : MonoBehaviour
{
	public static float MicLoudness;

	private string _device;

	private AudioClip _clipRecord;

	private int _sampleWindow = 128;

	private bool _isInitialized;

	private void InitMic()
	{
		if (_device == null)
		{
			_device = Microphone.devices[0];
		}
		_clipRecord = Microphone.Start(_device, loop: true, 999, 44100);
	}

	private void StopMicrophone()
	{
		Microphone.End(_device);
	}

	private float LevelMax()
	{
		float num = 0f;
		float[] array = new float[_sampleWindow];
		int num2 = Microphone.GetPosition(null) - (_sampleWindow + 1);
		if (num2 < 0)
		{
			return 0f;
		}
		_clipRecord.GetData(array, num2);
		for (int i = 0; i < _sampleWindow; i++)
		{
			float num3 = array[i] * array[i];
			if (num < num3)
			{
				num = num3;
			}
		}
		return num;
	}

	private void Update()
	{
		MicLoudness = LevelMax();
	}

	private void OnEnable()
	{
		InitMic();
		_isInitialized = true;
	}

	private void OnDisable()
	{
		StopMicrophone();
	}

	private void OnDestroy()
	{
		StopMicrophone();
	}

	private void OnApplicationFocus(bool focus)
	{
		if (focus && !_isInitialized)
		{
			InitMic();
			_isInitialized = true;
		}
		if (!focus)
		{
			StopMicrophone();
			_isInitialized = false;
		}
	}
}
