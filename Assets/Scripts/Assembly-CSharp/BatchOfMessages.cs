using System;
using System.Collections.Generic;
using UnityEngine;

[Serializable]
public class BatchOfMessages
{
	public List<GameObject> message;

	public bool replyBatch;

	public bool pendingReply;

	public bool loadReplyOneByOne;

	public bool notDeliveredBatch;

	public int numberOfMessages;

	public bool nextInSomeTime;

	public float timeTillNext;
}
