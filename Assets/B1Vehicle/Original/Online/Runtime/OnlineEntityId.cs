using System;
using UnityEngine;
namespace HorrorGame.Online
{
    [DisallowMultipleComponent]
    public sealed class OnlineEntityId : MonoBehaviour
    {
        [SerializeField] public string persistentId;
        [NonSerialized] public uint runtimeId;
    }
}
