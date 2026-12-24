// NEW recovery correction, not an original game component.
// Keep the recovered controller from auto-stepping into the parked RV's thin
// exterior wall corners. Original movement, colliders and vehicle physics remain.
using UnityEngine;

[DefaultExecutionOrder(-500)]
public sealed class RecoveryRVContactGuard : MonoBehaviour
{
    CharacterController controller;
    float originalStep;
    RVController vehicle;
    BoxCollider[] body;
    public bool limitingStep { get; private set; }

    void Awake()
    {
        controller=GetComponent<CharacterController>();
        if(controller)originalStep=controller.stepOffset;
    }
    void Update()
    {
        if(!controller||!GameManager.instance)return;
        var rv=GameManager.instance.rVController;
        // Apply to the actual parked arrival too. A natural Space/FadeToFPS exit
        // must receive the same corner protection as the earlier study entry.
        if(!GameManager.instance.trailStartManager||!rv||rv.rvState!=RVController.RVState.GotUp){Restore();return;}
        if(vehicle!=rv){vehicle=rv;body=rv.GetComponents<BoxCollider>();}
        bool nearBody=false;
        foreach(var collider in body)
            if(collider&&collider.enabled&&!collider.isTrigger&&collider.bounds.SqrDistance(transform.position)<.64f){nearBody=true;break;}
        // Preserve the original step height at the actual open doorway so the
        // player can use the RV steps and retrieve the original bag.
        bool doorway=rv.isDoorOpen&&rv.door&&Vector3.ProjectOnPlane(transform.position-rv.door.position,Vector3.up).sqrMagnitude<2.25f;
        limitingStep=nearBody&&!doorway;
        float wanted=limitingStep?0f:originalStep;
        if(!Mathf.Approximately(controller.stepOffset,wanted))controller.stepOffset=wanted;
    }
    void Restore(){limitingStep=false;if(controller&&!Mathf.Approximately(controller.stepOffset,originalStep))controller.stepOffset=originalStep;}
    void OnDisable(){Restore();}
}
