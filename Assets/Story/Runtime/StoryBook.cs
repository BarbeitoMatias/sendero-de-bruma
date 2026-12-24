using System;
namespace Sendero.Story
{
    [Serializable]
    public sealed class StoryBook
    {
        public StorySceneText[] coop = new StorySceneText[0];
        public StorySceneText[] solo = new StorySceneText[0];
        public StorySceneText Find(StoryMode mode, int number)
        {
            var list = mode == StoryMode.Solo ? solo : coop;
            return list == null ? null : Array.Find(list, scene => scene != null && scene.number == number);
        }
    }
    [Serializable]
    public sealed class StorySceneText
    {
        public int number, sourceStartPage;
        public string id, title, objective, completion, notes, fullSceneText;
        public StoryUtterance[] dialogue = new StoryUtterance[0];
    }
    [Serializable]
    public sealed class StoryUtterance
    {
        public string speaker, rawText, text;
        public string[] cues = new string[0];
    }
}
