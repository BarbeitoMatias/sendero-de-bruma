using System;
using System.CodeDom.Compiler;
using UnityEngine;

namespace Yarn.Unity.Generated
{
	[GeneratedCode("YarnActionAnalyzer", "1.0.0.0")]
	public class ActionRegistration
	{
		[RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
		public static void AddRegisterFunction()
		{
			Actions.AddRegistrationMethod(RegisterActions);
		}

		[GeneratedCode("YarnActionAnalyzer", "1.0.0.0")]
		public static void RegisterActions(IActionRegistration target)
		{
			target.AddCommandHandler("ExitConversationBG", typeof(BadGuyDiner).GetMethod("ExitConversation", new Type[0]));
			target.AddCommandHandler("HeStared", typeof(BadGuyDiner).GetMethod("HeStared", new Type[0]));
			target.AddCommandHandler("ExitConversationCamp", typeof(CampfireManager).GetMethod("ExitConversation", new Type[0]));
			target.AddCommandHandler("MoveBehindTree", typeof(CultistCamp).GetMethod("MoveBehindTree", new Type[0]));
			target.AddCommandHandler("PlayMid", typeof(CultistCamp).GetMethod("PlayMid", new Type[0]));
			target.AddCommandHandler("RadioOutOfService", typeof(dialogueSFX).GetMethod("RadioOutOfService", new Type[0]));
			target.AddCommandHandler("WhatWereYouDoing", typeof(dialogueSFX).GetMethod("WhatWereYouDoing", new Type[0]));
			target.AddCommandHandler("SubtleTension", typeof(dialogueSFX).GetMethod("SubtleTension", new Type[0]));
			target.AddCommandHandler("ScaryViolin", typeof(dialogueSFX).GetMethod("ScaryViolin", new Type[0]));
			target.AddCommandHandler("EerieStrings", typeof(dialogueSFX).GetMethod("EerieStrings", new Type[0]));
			target.AddCommandHandler("LowAndDeep", typeof(dialogueSFX).GetMethod("LowAndDeep", new Type[0]));
			target.AddCommandHandler("SetOrder", typeof(DinerManager).GetMethod("SetOrder", new Type[0]));
			target.AddCommandHandler("ExitConversationNPC", typeof(DinerNPC).GetMethod("ExitConversation", new Type[0]));
			target.AddCommandHandler("PlayCreepySFX", typeof(DinerNPC).GetMethod("PlayCreepyAS", new Type[0]));
			target.AddCommandHandler("ExitConversationPR", typeof(ParkRangerTrailStart).GetMethod("ExitConversation", new Type[1] { typeof(string) }));
			target.AddCommandHandler("TakeKeys", typeof(ParkRangerTrailStart).GetMethod("TakeKeys", new Type[0]));
			target.AddCommandHandler("TakeFlashLight", typeof(ParkRangerTrailStart).GetMethod("TakeFlashLight", new Type[0]));
			target.AddCommandHandler("EnableBadGuy", typeof(ParkRangerTrailStart).GetMethod("EnableBadGuy", new Type[0]));
			target.AddCommandHandler("VO_SEQ1", typeof(RadioVoiceOver).GetMethod("VO_Seq1", new Type[1] { typeof(string) }));
			target.AddCommandHandler("VO_SEQ3", typeof(RadioVoiceOver).GetMethod("VO_Seq3", new Type[1] { typeof(string) }));
			target.AddCommandHandler("VO_SEQ4", typeof(RadioVoiceOver).GetMethod("VO_Seq4", new Type[1] { typeof(string) }));
			target.AddCommandHandler("VO_SEQ5", typeof(RadioVoiceOver).GetMethod("VO_Seq5", new Type[1] { typeof(string) }));
			target.AddCommandHandler("VO_SEQ6", typeof(RadioVoiceOver).GetMethod("VO_Seq6", new Type[1] { typeof(string) }));
			target.AddCommandHandler("VO_SEQ7", typeof(RadioVoiceOver).GetMethod("VO_Seq7", new Type[1] { typeof(string) }));
			target.AddCommandHandler("VO_SEQ8", typeof(RadioVoiceOver).GetMethod("VO_Seq8", new Type[1] { typeof(string) }));
			target.AddCommandHandler("VO_HIKER", typeof(RadioVoiceOver).GetMethod("VO_Hiker", new Type[1] { typeof(string) }));
			target.AddCommandHandler("Talkative", typeof(steamAch).GetMethod("Talkative", new Type[0]));
			target.AddCommandHandler("Generous", typeof(steamAch).GetMethod("Generous", new Type[0]));
			target.AddCommandHandler("SetupName", typeof(UIManager).GetMethod("SetupName", new Type[1] { typeof(string) }));
			target.AddCommandHandler("HideName", typeof(UIManager).GetMethod("HideName", new Type[0]));
			target.AddCommandHandler("HideTitle", typeof(UIManager).GetMethod("HideTitle", new Type[0]));
			target.AddCommandHandler("ExitConversation", typeof(Waitress).GetMethod("ExitConversation", new Type[1] { typeof(string) }));
			target.AddCommandHandler("PayCheck", typeof(Waitress).GetMethod("PayCheck", new Type[0]));
			target.AddCommandHandler("WaitressPoint", typeof(Waitress).GetMethod("WaitressPoint", new Type[0]));
			target.AddCommandHandler("ExitRadio", typeof(WatchTowerManager).GetMethod("ExitRadio", new Type[0]));
			target.AddCommandHandler("PlaySFX1", typeof(WatchTowerManager).GetMethod("PlaySFX1", new Type[0]));
			target.AddCommandHandler("PlaySFX2", typeof(WatchTowerManager).GetMethod("PlaySFX2", new Type[0]));
			target.AddCommandHandler("PlayStatic", typeof(WatchTowerManager).GetMethod("PlayStatic", new Type[0]));
			target.AddCommandHandler("StopStatic", typeof(WatchTowerManager).GetMethod("StopStatic", new Type[0]));
			target.AddCommandHandler("TestStatic", typeof(WatchTowerManager).GetMethod("TestStatic", new Type[0]));
			target.AddCommandHandler("Blink", typeof(WatchTowerManager).GetMethod("Blink", new Type[0]));
			target.AddCommandHandler("StopUnintellegible", typeof(WatchTowerManager).GetMethod("StopUnintellegible", new Type[0]));
			target.AddCommandHandler("AnxiousConvo", typeof(WatchTowerManager).GetMethod("AnxiousConvo", new Type[0]));
			target.AddCommandHandler("PlayMysteryBuilder", typeof(WatchTowerManager).GetMethod("PlayMysteryBuilder", new Type[0]));
			target.AddCommandHandler("PlaySpookySiren", typeof(WatchTowerManager).GetMethod("PlaySpookySiren", new Type[0]));
			target.AddCommandHandler("PlayScaryViolin", typeof(WatchTowerManager).GetMethod("PlayScaryViolin", new Type[0]));
			target.AddCommandHandler("StartKnocking", typeof(WatchTowerManager).GetMethod("StartKnocking", new Type[0]));
			target.AddCommandHandler("TakeSupplies", typeof(WatchTowerManager).GetMethod("TakeSupplies", new Type[0]));
			target.AddCommandHandler("BillyLookAround", typeof(WatchTowerManager).GetMethod("BillyLookAround", new Type[0]));
			target.AddCommandHandler("ExitConvo", typeof(WatchTowerManager).GetMethod("ExitParkRangerConvo", new Type[0]));
			target.AddCommandHandler("AmbToZero", typeof(WatchTowerManager).GetMethod("AmbToZero", new Type[0]));
			target.AddCommandHandler("CamperNotDead", typeof(WatchTowerManager).GetMethod("CamperNotDead", new Type[0]));
			target.AddCommandHandler("CamperDead", typeof(WatchTowerManager).GetMethod("CamperDead", new Type[0]));
		}
	}
}
