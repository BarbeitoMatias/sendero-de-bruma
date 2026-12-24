using System;
using UnityEngine;

namespace HorrorGame.Online
{
    [Serializable]
    public sealed class OnlineSteamSettings
    {
        [Tooltip("480 (Spacewar) sólo para pruebas en Editor o Development Build.")]
        public uint appId = 480;
        public string gameKey = "sendero-bruma-story";
        [Min(1)] public int protocolVersion = 2;
        public string buildTag = "sendero-story-v1";
        [Range(2, 4)] public int maxPlayers = 4;
        public bool allowSpacewarDevelopment = true;

        public bool Validate(bool development, out string error)
        {
            if (appId == 0) error = "Falta configurar el App ID de Steam.";
            else if (appId == 480 && (!development || !allowSpacewarDevelopment))
                error = "Spacewar (480) sólo está habilitado para pruebas de desarrollo; la versión publicada necesita su propio App ID.";
            else if (string.IsNullOrWhiteSpace(gameKey) || gameKey.Length > 64)
                error = "La identificación del juego de Steam no es válida.";
            else if (protocolVersion < 1) error = "La versión del protocolo de Steam no es válida.";
            else if (string.IsNullOrWhiteSpace(buildTag) || buildTag.Length > 128)
                error = "La identificación de esta compilación de Steam no es válida.";
            else if (maxPlayers < 2 || maxPlayers > 4) error = "La sala admite entre dos y cuatro jugadores.";
            else { error = null; return true; }
            return false;
        }
    }
}




