#if UNITY_EDITOR
// TEMPORARY QA: install outside Assets/Editor, add to the CAR ROOT in Play, discard Play state.
// Requires an already seated player. Never changes transforms, velocity, terrain or wheel forces.
using System;
using System.Collections.Generic;
using System.IO;
using UnityEngine;
using HorrorGame.Vehicles;

[DefaultExecutionOrder(-950)]
public sealed class SenderoVehicleRouteProbe : MonoBehaviour
{
    public float targetSpeedKph = 17f, lookAhead = 5.5f, timeoutSeconds = 180f;
    public bool Finished { get; private set; }
    public bool Passed { get; private set; }
    [Serializable] public sealed class Sample
    {
        public float seconds, routeMetres, travelled, speed, steering, throttle, brake, crossTrack, sideClearance;
        public int groundedWheels, dustParticles, collisions;
        public bool flat, decelerating, armed, engine, kinematic;
        public string driveBlock;
        public Vector3 position;
    }
    [Serializable] public sealed class Report
    {
        public string mode, scope, result;
        public bool finished, passed, reachedEnd, eventObserved, gateOpenedByApi, gateETested;
        public float elapsed, totalRouteMetres, startRouteMetres, remaining, travelled, peakSpeed;
        public float maxCrossTrack, minSideClearance = 3f, triggerRouteMetres = -1f, triggerSpeed, finalSpeed;
        public int minGroundedWheels = 4, maxDustParticles, collisions, obstacleContacts;
        public List<Sample> samples = new List<Sample>();
        public List<string> contacts = new List<string>();
    }
    Peugeot504VehicleController car;
    VehicleBlowoutSequence blowout;
    Peugeot504FlatTire tire;
    Peugeot504DirtDust dust;
    SenderoDoor gate;
    Vector3[] route;
    float[] cumulative;
    readonly RaycastHit[] sideHits = new RaycastHit[32];
    Report report;
    string output;
    int segment;
    uint initialSequence;
    float began, nextSample, progress, previousProgress, progressTime, startProgress, firedAt;
    float steer, throttle, brake, wheelbase, travelled;
    Vector3 previousPosition;
    bool begun, testBlowout, driverBefore, gateWasOpen, gateTouched, controlsOwned, settingsCaptured;
    bool oldPointTrigger;
    Vector3 oldTriggerCenter, oldTriggerForward;
    float oldTriggerWidth;

    public void Begin(Peugeot504VehicleController vehicle, Vector3[] points, bool blowoutMode,
        SenderoDoor entryGate = null, string outputDirectory = null)
    {
        if (begun) throw new InvalidOperationException("Route probe already started");
        begun = true; car = vehicle; gate = entryGate; testBlowout = blowoutMode;
        began = Time.realtimeSinceStartup; nextSample = began; progressTime = began;
        report = new Report { mode = testBlowout ? "blowout-90m" : "healthy-full-route",
            scope = "Editor-only controlled input, original car torque/friction/PhysX. Initial pose belongs to caller. Gate uses its existing API, NOT E. Side clearance is approximate: 3m lateral rays minus coarse hull half width, physical obstacles only. No transform/velocity writes. Discard Play state after QA." };
        string folder = string.IsNullOrEmpty(outputDirectory) ? Path.GetFullPath(Path.Combine(Application.dataPath, "../Evidence")) : outputDirectory;
        Directory.CreateDirectory(folder); output = Path.Combine(folder, "peugeot-route-" + report.mode + ".json");
        if (!Application.isPlaying || !car || !car.body || car.body.isKinematic) { Finish(false, "Requires Play and dynamic original car"); return; }
        var occupancy = car.GetComponent<Peugeot504OccupantSystem>();
        if (!occupancy || occupancy.LocalSeatIndex != 0) { Finish(false, "Player must already occupy driver seat"); return; }
        if (gameObject != car.gameObject) { Finish(false, "Add probe to car root so collision callbacks are measured"); return; }
        if (points == null || points.Length < 2) { Finish(false, "At least two route points required"); return; }
        route = (Vector3[])points.Clone(); cumulative = new float[route.Length];
        for (int i = 1; i < route.Length; i++) cumulative[i] = cumulative[i - 1] + FlatDistance(route[i], route[i - 1]);
        report.totalRouteMetres = cumulative[cumulative.Length - 1];
        if (report.totalRouteMetres < 20f) { Finish(false, "Route too short for this probe"); return; }
        Project(car.transform.position, true); startProgress = progress; report.startRouteMetres = startProgress;
        if (testBlowout && report.totalRouteMetres - startProgress < 120f) { Finish(false, "Blowout mode needs at least120m remaining"); return; }
        blowout = car.GetComponent<VehicleBlowoutSequence>(); tire = car.GetComponent<Peugeot504FlatTire>();
        dust = car.GetComponent<Peugeot504DirtDust>();
        if (!blowout || !tire || tire.IsFrontRightFlat) { Finish(false, "Requires healthy original wheel and blowout system"); return; }
        oldPointTrigger = blowout.useRoadPointTrigger; oldTriggerCenter = blowout.roadTriggerCenter;
        oldTriggerForward = blowout.roadTriggerForward; oldTriggerWidth = blowout.roadTriggerHalfWidth; settingsCaptured = true;
        initialSequence = blowout.EventSequence;
        if (testBlowout)
        {
            if (car.SpeedKph > .5f) { Finish(false, "Arm needs stationary car; caller must position before Begin"); return; }
            // Exercise the saved destination trigger instead of inventing a QA-only point.
            blowout.useRoadPointTrigger = true;
            if (!blowout.Arm()) { Finish(false, "Original Arm rejected current wheel/service state"); return; }
        }
        else blowout.Cancel(); // Healthy-only geometry trial; no puncture/heal state is fabricated.
        gateWasOpen = gate && gate.isOpen;
        wheelbase = car.frontLeftCollider && car.rearLeftCollider
            ? Vector3.Distance(car.frontLeftCollider.transform.position, car.rearLeftCollider.transform.position) : 2.7f;
        driverBefore = car.DriverActive; car.SetDriverActive(false); controlsOwned = true;
        car.StartEngine(); // Must follow SetDriverActive(false), avoiding a frozen automatic clutch shift.
        if (!car.engineRunning) { Finish(false, "Original ignition rejected start: " + car.GetDriveBlockReason()); return; }
        previousPosition = car.transform.position; previousProgress = progress;
        car.SetExternalManualInput(0f, 0f, 0f, 0f, 1, false);
    }

    void FixedUpdate()
    {
        if (!begun || Finished || !controlsOwned) return;
        if (!car || !car.body) { Finish(false, "Car disappeared"); return; }
        float now = Time.realtimeSinceStartup;
        travelled += Vector3.Distance(previousPosition, car.transform.position); previousPosition = car.transform.position;
        float crossTrack = Project(car.transform.position, false);
        report.travelled = travelled; report.remaining = Mathf.Max(0f, report.totalRouteMetres - progress);
        report.peakSpeed = Mathf.Max(report.peakSpeed, car.SpeedKph); report.maxCrossTrack = Mathf.Max(report.maxCrossTrack, crossTrack);
        int grounded = Grounded(); report.minGroundedWheels = Mathf.Min(report.minGroundedWheels, grounded);
        if (dust) report.maxDustParticles = Mathf.Max(report.maxDustParticles, dust.LiveParticleCount);
        if (progress > previousProgress + .5f) { previousProgress = progress; progressTime = now; }
        if (now - began > timeoutSeconds) { Finish(false, "Timed out before required endpoint/event"); return; }
        if (now - progressTime > 15f) { Finish(false, "No route progress for15s: " + car.GetDriveBlockReason()); return; }
        if (crossTrack > 12f || Vector3.Dot(car.transform.up, Vector3.up) < .3f) { Finish(false, "Left route corridor or overturned"); return; }
        if (testBlowout && blowout.EventSequence != initialSequence && !report.eventObserved)
        {
            report.eventObserved = true; report.triggerRouteMetres = progress - startProgress;
            report.triggerSpeed = blowout.InitialSpeed; firedAt = now; Capture(crossTrack);
        }
        if (testBlowout && report.eventObserved && now - firedAt >= blowout.decelerationSeconds + 2f)
        {
            bool slowed = tire.IsFrontRightFlat && car.SpeedKph <= tire.flatMaxSpeedKph + 1.5f
                && report.triggerSpeed >= 12f && car.SpeedKph < report.triggerSpeed - 2f;
            Finish(slowed, slowed ? "Original point trigger and deceleration observed; full route not tested in this mode"
                : "Event observed but required source deceleration was not verified"); return;
        }
        if (testBlowout && !report.eventObserved && progress - startProgress > 108f) { Finish(false, "Passed90m trigger without event"); return; }
        if (!testBlowout && report.remaining < 3f && FlatDistance(car.transform.position, route[route.Length - 1]) < 4.5f)
        {
            report.reachedEnd = true; Finish(true, "Reached route endpoint using original car physics; review contacts/clearance separately"); return;
        }
        if (gate && !gateTouched && report.remaining <= 26f)
        {
            gateTouched = true;
            if (!gate.isOpen && !gate.moving) report.gateOpenedByApi = gate.Toggle();
        }
        Vector3 tangent, rear = RearAxle();
        Vector3 target = PointAt(Mathf.Min(report.totalRouteMetres, progress + Mathf.Clamp(lookAhead, 4f, 6f)), out tangent);
        Vector3 toTarget = Vector3.ProjectOnPlane(target - rear, Vector3.up);
        float alpha = Vector3.SignedAngle(Vector3.ProjectOnPlane(car.transform.forward, Vector3.up), toTarget, Vector3.up) * Mathf.Deg2Rad;
        float angle = Mathf.Atan2(2f * wheelbase * Mathf.Sin(alpha), Mathf.Max(1f, toTarget.magnitude)) * Mathf.Rad2Deg;
        steer = Mathf.Clamp(angle / Mathf.Max(1f, car.maxSteerAngle) - car.body.angularVelocity.y * .08f, -1f, 1f);
        float wanted = Mathf.Lerp(Mathf.Clamp(targetSpeedKph, 15f, 18f), 15f, Mathf.Abs(steer));
        float error = wanted - car.SpeedKph;
        throttle = Mathf.Clamp01(.25f + error * .12f); brake = error < -1f ? Mathf.Clamp01((-error - 1f) * .08f) : 0f;
        if (testBlowout && report.eventObserved) { throttle = .3f; brake = 0f; } // Source speed cap must produce the measured deceleration.
        car.SetExternalManualInput(steer, brake > 0f ? 0f : throttle, brake, 0f, 1, false);
        if (now >= nextSample) { Capture(crossTrack); nextSample = now + 5f; }
    }

    float Project(Vector3 p, bool initial)
    {
        float best = float.PositiveInfinity, bestProgress = progress; int bestSegment = segment;
        int first = initial ? 0 : Mathf.Max(0, segment - 1), last = initial ? route.Length - 2 : Mathf.Min(route.Length - 2, segment + 5);
        for (int i = first; i <= last; i++)
        {
            Vector3 a = route[i], d = route[i + 1] - a, delta = p - a; d.y = delta.y = 0f;
            float t = Mathf.Clamp01(Vector3.Dot(delta, d) / Mathf.Max(.000001f, d.sqrMagnitude));
            float distance = (delta - d * t).sqrMagnitude;
            if (distance >= best) continue;
            best = distance; bestSegment = i; bestProgress = cumulative[i] + t * (cumulative[i + 1] - cumulative[i]);
        }
        segment = bestSegment; progress = initial ? bestProgress : Mathf.Max(progress, bestProgress);
        return Mathf.Sqrt(best);
    }
    Vector3 PointAt(float distance, out Vector3 tangent)
    {
        int i = 0; while (i < route.Length - 2 && cumulative[i + 1] < distance) i++;
        tangent = Vector3.ProjectOnPlane(route[i + 1] - route[i], Vector3.up).normalized;
        return Vector3.Lerp(route[i], route[i + 1], Mathf.InverseLerp(cumulative[i], cumulative[i + 1], distance));
    }
    Vector3 RearAxle() => car.rearLeftCollider && car.rearRightCollider
        ? (car.rearLeftCollider.transform.position + car.rearRightCollider.transform.position) * .5f : car.transform.position;
    static float FlatDistance(Vector3 a, Vector3 b) { a.y = b.y = 0f; return Vector3.Distance(a, b); }
    int Grounded()
    {
        int n = 0;
        if (car.frontLeftCollider && car.frontLeftCollider.isGrounded) n++;
        if (car.frontRightCollider && car.frontRightCollider.isGrounded) n++;
        if (car.rearLeftCollider && car.rearLeftCollider.isGrounded) n++;
        if (car.rearRightCollider && car.rearRightCollider.isGrounded) n++;
        return n;
    }
    float SideClearance()
    {
        float nearest = 3f; var shell = car.GetComponent<BoxCollider>();
        float half = shell ? shell.size.x * Mathf.Abs(car.transform.lossyScale.x) * .5f : .8f;
        Vector3 origin = car.body.worldCenterOfMass + Vector3.up * .25f;
        for (int side = -1; side <= 1; side += 2)
        {
            int n = Physics.RaycastNonAlloc(origin, car.transform.right * side, sideHits, 3f + half, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                Collider c = sideHits[i].collider;
                if (!c || c.transform.IsChildOf(car.transform) || c.GetComponent<CharacterController>() || sideHits[i].normal.y > .6f) continue;
                nearest = Mathf.Min(nearest, sideHits[i].distance - half);
            }
        }
        return nearest;
    }
    void Capture(float crossTrack)
    {
        if (!car || !car.body) return;
        float clearance = SideClearance(); report.minSideClearance = Mathf.Min(report.minSideClearance, clearance);
        report.samples.Add(new Sample { seconds = Time.realtimeSinceStartup - began, routeMetres = progress - startProgress,
            travelled = travelled, speed = car.SpeedKph, steering = steer, throttle = throttle, brake = brake,
            crossTrack = crossTrack, sideClearance = clearance, groundedWheels = Grounded(),
            dustParticles = dust ? dust.LiveParticleCount : 0, collisions = report.collisions, position = car.transform.position,
            flat = tire && tire.IsFrontRightFlat, decelerating = blowout && blowout.Decelerating,
            armed = blowout && blowout.Armed, engine = car.engineRunning, kinematic = car.body.isKinematic,
            driveBlock = car.GetDriveBlockReason() });
        WriteReport();
    }
    void OnCollisionEnter(Collision collision)
    {
        if (!begun || Finished || !car || collision.collider.transform.IsChildOf(car.transform)) return;
        report.collisions++; bool obstacle = false;
        foreach (ContactPoint contact in collision.contacts) if (Mathf.Abs(contact.normal.y) < .6f) obstacle = true;
        if (obstacle) report.obstacleContacts++;
        if (report.contacts.Count < 80) report.contacts.Add((Time.realtimeSinceStartup - began).ToString("F2") + "s "
            + collision.collider.name + " relativeSpeed=" + collision.relativeVelocity.magnitude.ToString("F2") + " sideContact=" + obstacle);
    }
    void Finish(bool passed, string reason)
    {
        if (Finished) return;
        Finished = true; Passed = passed; report.finished = true; report.passed = passed;
        report.result = reason; report.elapsed = Time.realtimeSinceStartup - began;
        if (car) { report.finalSpeed = car.SpeedKph; if (controlsOwned) Capture(report.maxCrossTrack); }
        Restore(); WriteReport(); Debug.Log("Vehicle route QA " + report.mode + ": " + passed + " — " + reason);
    }
    void Restore()
    {
        if (controlsOwned && car) { car.SetExternalManualInput(0f, 0f, 1f, 0f, 1, true); car.ClearExternalInput(); car.SetDriverActive(driverBefore); }
        controlsOwned = false;
        if (settingsCaptured && blowout)
        { blowout.useRoadPointTrigger = oldPointTrigger; blowout.roadTriggerCenter = oldTriggerCenter; blowout.roadTriggerForward = oldTriggerForward; blowout.roadTriggerHalfWidth = oldTriggerWidth; }
        if (gateTouched && gate && gate.isOpen != gateWasOpen) gate.ApplyImmediate(gateWasOpen);
        settingsCaptured = false;
    }
    void WriteReport() { if (!string.IsNullOrEmpty(output)) File.WriteAllText(output, JsonUtility.ToJson(report, true)); }
    void OnDisable() { if (begun && !Finished) Finish(false, "Probe interrupted before completion"); else Restore(); }
}
#endif
