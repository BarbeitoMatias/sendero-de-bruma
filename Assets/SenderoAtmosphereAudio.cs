// NEW placement/proximity mix; all AudioClips are recovered Ironbark recordings.
using UnityEngine;
public sealed class SenderoAtmosphereAudio:MonoBehaviour {
 public Transform player,house;public AudioSource drone,creaks;public AudioClip[] creakClips;
 [System.NonSerialized]public int creaksPlayed;[System.NonSerialized]public float proximity;
 System.Random random=new System.Random(9137);float next;
 void Start(){drone.volume=0;drone.loop=true;if(!drone.isPlaying)drone.Play();next=Time.time+18;}
 void Update(){if(!player||!house)return;var delta=player.position-house.position;delta.y=0;proximity=1-Mathf.SmoothStep(0,1,Mathf.InverseLerp(24,95,delta.magnitude));drone.volume=Mathf.MoveTowards(drone.volume,.09f*proximity,Time.deltaTime*.025f);
  if(Time.time>=next){next=Time.time+22+(float)random.NextDouble()*20;if(proximity>.2f&&creakClips.Length>0){creaks.PlayOneShot(creakClips[random.Next(creakClips.Length)],.7f+(float)random.NextDouble()*.2f);creaksPlayed++;}}
 }
}
