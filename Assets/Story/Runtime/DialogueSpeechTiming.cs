using System;
namespace Sendero.Story {
 // Presentation timing only. Text and narrative turn ownership remain unchanged.
 public sealed class DialogueSpeechTiming {
  public readonly float[] revealAt;public readonly float duration;
  DialogueSpeechTiming(float[] times,float total){revealAt=times;duration=total;}
  public static DialogueSpeechTiming Build(string text,float charactersPerSecond){text=text??"";float step=1f/Math.Max(1,charactersPerSecond),clock=0;var times=new float[text.Length];for(int i=0;i<text.Length;i++){clock+=char.IsWhiteSpace(text[i])?step*.45f:step;times[i]=clock;clock+=PauseAfter(text,i);}return new DialogueSpeechTiming(times,clock);}
  public static float PauseAfter(string text,int i){char c=text[i],previous=i>0?text[i-1]:'\0',next=i+1<text.Length?text[i+1]:'\0';if((c=='.'||c==',')&&char.IsDigit(previous)&&char.IsDigit(next))return 0;
   if(c=='…')return .8f;if(c=='.'){if(next=='.')return 0;return previous=='.'?.8f:.5f;}if(c==','||c==';')return .25f;if(c==':')return .35f;if(c=='?'||c=='!')return next=='?'||next=='!'?0:.55f;if(c=='—'||c=='–')return .3f;if(c=='\n')return .4f;return 0;
  }
 }
}
