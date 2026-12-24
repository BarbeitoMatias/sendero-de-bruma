using System.Collections;
using UnityEngine;
using UnityEngine.UI;
using UnityEngine.Video;

public class VideoController : MonoBehaviour
{
	public VideoPlayer videoPlayer;

	public Slider videoSlider;

	public Slider volumeSlider;

	public bool videoOpen;

	public bool videoValueChanged;

	private bool videoSilderValueChanging;

	public RawImage videoImage;

	public Image playVideo;

	public Sprite playClicked;

	public Sprite playNotClicked;

	public Image pauseVideoButton;

	public Sprite pauseClicked;

	public Sprite pauseNotClicked;

	public Image stopVideoButton;

	public Sprite stopClicked;

	public Sprite stopNotClicked;

	public void Update()
	{
		if (videoOpen && !videoSilderValueChanging)
		{
			videoSlider.value = (float)videoPlayer.frame / (float)videoPlayer.frameCount;
		}
	}

	public void VideoValueChanged()
	{
		StartCoroutine(_VideoValueChanged());
		IEnumerator _VideoValueChanged()
		{
			videoOpen = false;
			_ = videoSlider.value;
			_ = videoPlayer.frameCount;
			videoSlider.value = (float)videoPlayer.frame / (float)videoPlayer.frameCount;
			if (!videoPlayer.isPlaying)
			{
				videoPlayer.Play();
			}
			yield return new WaitForEndOfFrame();
			videoOpen = true;
		}
	}

	public void VideoSliderDown()
	{
		videoSilderValueChanging = true;
		videoPlayer.Pause();
		MonoBehaviour.print("slider down");
	}

	public void VideoSliderUp()
	{
		float f = videoSlider.value * (float)videoPlayer.frameCount;
		videoPlayer.frame = Mathf.CeilToInt(f);
		videoPlayer.Play();
		videoSilderValueChanging = false;
		MonoBehaviour.print("slider up");
	}

	public void ChangeVideoVolume()
	{
		videoPlayer.SetDirectAudioVolume(0, volumeSlider.value);
	}

	public void StartVideo()
	{
		PlayVideo();
		videoOpen = true;
		videoImage.color = Color.white;
		playVideo.sprite = playClicked;
		stopVideoButton.sprite = stopNotClicked;
		pauseVideoButton.sprite = pauseNotClicked;
	}

	public void PlayVideo()
	{
		videoPlayer.Play();
		videoImage.color = Color.white;
		playVideo.sprite = playClicked;
		stopVideoButton.sprite = stopNotClicked;
		pauseVideoButton.sprite = pauseNotClicked;
		videoOpen = true;
	}

	public void PauseVideo()
	{
		videoPlayer.Pause();
		playVideo.sprite = playNotClicked;
		stopVideoButton.sprite = stopNotClicked;
		pauseVideoButton.sprite = pauseClicked;
	}

	public void StopVideo()
	{
		videoPlayer.Stop();
		videoOpen = false;
		videoImage.color = Color.black;
		playVideo.sprite = playNotClicked;
		stopVideoButton.sprite = stopClicked;
		pauseVideoButton.sprite = pauseNotClicked;
		videoSlider.value = 0f;
	}
}
