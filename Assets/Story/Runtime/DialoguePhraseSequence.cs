using System;
using System.Collections.Generic;
using System.Text;

namespace Sendero.Story
{
    /// <summary>
    /// Presentation-only phrase boundaries. Every segment belongs to the same authored
    /// utterance; the director must finish them all before changing the speaker or firing its callback.
    /// No length-only hard cuts and no changes to the source catalogue.
    /// </summary>
    public static class DialoguePhraseSequence
    {
        static readonly HashSet<string> Abbreviations = new HashSet<string>(StringComparer.OrdinalIgnoreCase)
        {
            "sr", "sra", "srta", "dr", "dra", "ud", "uds", "prof", "profa", "lic", "ing", "av", "avda",
            "etc", "aprox", "p", "ej", "p.ej", "a.m", "p.m", "ee.uu", "u.s.a", "tel", "nro", "núm", "art", "pág", "págs"
        };

        public static string[] Split(string text)
        {
            text = NormalizeWhitespace(text);
            if (text.Length == 0) return new[] { "" };
            var sentences = new List<string>();
            int start = 0;
            for (int i = 0; i < text.Length; i++)
            {
                char c = text[i];
                bool ending = c == '.' || c == '?' || c == '!' || c == '…' || c == ';';
                bool colon = c == ':' && WordCount(text.Substring(start, i - start)) >= 5 &&
                    WordCount(text.Substring(i + 1)) >= 3;
                if (!ending && !colon) continue;
                if (c == '.' && (IsDecimal(text, i) || IsAbbreviation(text, i))) continue;
                int end = i;
                if (ending) while (end + 1 < text.Length && IsEndMark(text[end + 1])) end++;
                bool ellipsis = c == '…' || c == '.' && end > i;
                string spoken = text.Substring(start, end - start + 1).Trim();
                // A leading silence or a one-word hesitation stays attached to its thought.
                // "Qué raro..." and "No, la puta madre..." are complete short thoughts.
                if (!HasLetterOrDigit(spoken) || ellipsis && WordCount(spoken) < 2 && end + 1 < text.Length)
                { i = end; continue; }
                while (end + 1 < text.Length && IsClosingMark(text[end + 1])) end++;
                // Trimming/rejoining with one space must reproduce the normalized original.
                if (end + 1 < text.Length && !char.IsWhiteSpace(text[end + 1])) { i = end; continue; }
                sentences.Add(text.Substring(start, end - start + 1).Trim());
                start = end + 1; i = end;
            }
            if (start < text.Length) sentences.Add(text.Substring(start).Trim());
            var phrases = new List<string>();
            foreach (string sentence in sentences) SplitLongClause(sentence, phrases);
            return phrases.Count == 0 ? new[] { text } : phrases.ToArray();
        }

        static void SplitLongClause(string text, List<string> phrases)
        {
            // Only an authored comma can split a very long sentence. Short list items,
            // vocatives and two-word fragments are never manufactured to meet a character cap.
            if (text.Length > 105)
            {
                int best = -1, difference = int.MaxValue;
                for (int i = 0; i < text.Length; i++)
                {
                    if (text[i] != ',' || IsDecimal(text, i) || i + 1 >= text.Length || !char.IsWhiteSpace(text[i + 1])) continue;
                    string left = text.Substring(0, i + 1), right = text.Substring(i + 1).Trim();
                    if (WordCount(left) < 5 || WordCount(right) < 5) continue;
                    int score = Math.Abs(i - text.Length / 2);
                    if (score < difference) { difference = score; best = i; }
                }
                if (best >= 0)
                {
                    SplitLongClause(text.Substring(0, best + 1).Trim(), phrases);
                    SplitLongClause(text.Substring(best + 1).Trim(), phrases);
                    return;
                }
            }
            if (text.Length > 0) phrases.Add(text);
        }

        public static string NormalizeWhitespace(string text)
        {
            if (string.IsNullOrEmpty(text)) return "";
            var result = new StringBuilder(text.Length); bool space = false;
            foreach (char c in text)
            {
                if (char.IsWhiteSpace(c)) { if (result.Length > 0) space = true; continue; }
                if (space) { result.Append(' '); space = false; }
                result.Append(c);
            }
            return result.ToString();
        }

        static bool IsEndMark(char c) { return c == '.' || c == '?' || c == '!' || c == '…'; }
        static bool IsClosingMark(char c) { return c == '"' || c == '\'' || c == '”' || c == '’' || c == '»' || c == ')' || c == ']'; }
        static bool IsDecimal(string text, int i) { return i > 0 && i + 1 < text.Length && char.IsDigit(text[i - 1]) && char.IsDigit(text[i + 1]); }
        static bool HasLetterOrDigit(string text) { foreach (char c in text) if (char.IsLetterOrDigit(c)) return true; return false; }
        static int WordCount(string text) { int count = 0; bool inWord = false; foreach (char c in text) { if (char.IsLetterOrDigit(c)) { if (!inWord) count++; inWord = true; } else if (char.IsWhiteSpace(c)) inWord = false; } return count; }
        static bool IsAbbreviation(string text, int dot)
        {
            int start = dot - 1;
            while (start >= 0 && (char.IsLetter(text[start]) || text[start] == '.')) start--;
            string token = text.Substring(start + 1, dot - start - 1).Trim('.');
            if (Abbreviations.Contains(token)) return true;
            // Keep initials in a name, but not a one-character interjection at the end of the utterance.
            if (token.Length == 1 && char.IsUpper(token[0]))
            {
                int next = dot + 1; while (next < text.Length && char.IsWhiteSpace(text[next])) next++;
                if (next < text.Length && char.IsUpper(text[next])) return true;
            }
            return dot + 1 < text.Length && char.IsLetter(text[dot + 1]);
        }
    }
}
