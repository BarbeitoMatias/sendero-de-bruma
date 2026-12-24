using UnityEngine.Localization.Settings;

public static class F2FLocalizedText
{
	public static string GetLocalizedText(string table, string key)
	{
		return LocalizationSettings.StringDatabase.GetLocalizedString(table, key, null, FallbackBehavior.UseProjectSettings);
	}
}
