using System;
using System.Collections.Generic;
using System.Linq;

namespace Sendero.Story
{
    public enum StoryMode { Solo, Cooperative }
    public enum StoryPhase
    {
        Lobby, Travel, Breakdown, Detour, Gate, Parking, FrontGather, FrontDoor,
        Apology, Invitation, Follow, HallGather, Rooms, Beds, AssignTasks, Tasks,
        LivingGather, Phone, Barbecue, Retire, Complete
    }

    public static class StoryTasks
    {
        public const int Luggage = 1;
        public const int Drink = 2;
        public const int Bathroom = 4;
        public const int All = Luggage | Drink | Bathroom;
    }

    [Serializable]
    public sealed class StoryActorProgress
    {
        public int id, room = -1, bed = -1, tasks, completedTasks, taskStep, personalLine;
        public bool bedMade, bagPicked, bagDelivered, drinkConsumed, fridgeScared,
            bathFinished, bathScared, drinkDialogueDone, atFront, atHall, atLiving, exitedRoom;
    }

    [Serializable]
    public sealed class StoryProgress
    {
        public int version = 1, step, revision, gateKeeper = -1, driver = -1;
        public StoryMode mode;
        public StoryPhase phase;
        public bool gateOpen, parked, radioFinished, dialogueActive;
        public List<StoryActorProgress> actors = new List<StoryActorProgress>();
    }

    /// <summary>
    /// Pure authoritative bookkeeping. The Unity director owns physical checks,
    /// time measurement, cinematics and every phase transition. No Unity dependency.
    /// </summary>
    public sealed class StoryProgression
    {
        public const int Luggage = StoryTasks.Luggage;
        public const int Drink = StoryTasks.Drink;
        public const int Bathroom = StoryTasks.Bathroom;
        public StoryProgress State { get; private set; }
        bool tasksAssigned;
        float minimumBedHoldSeconds = 3f;

        public float MinimumBedHoldSeconds
        {
            get { return minimumBedHoldSeconds; }
            set
            {
                if (float.IsNaN(value) || float.IsInfinity(value) || value <= 0)
                    throw new ArgumentOutOfRangeException("value");
                minimumBedHoldSeconds = value;
            }
        }

        public StoryProgression(StoryMode mode, int[] ids)
        {
            if (ids == null) throw new ArgumentNullException("ids");
            if (ids.Length < 1 || ids.Length > 4 || (mode == StoryMode.Solo && ids.Length != 1))
                throw new ArgumentException("Solo needs one actor; a cooperative lobby supports one to four.", "ids");
            if (mode != StoryMode.Solo && mode != StoryMode.Cooperative)
                throw new ArgumentOutOfRangeException("mode");
            if (ids.Any(id => id < 0) || ids.Distinct().Count() != ids.Length)
                throw new ArgumentException("Actor IDs must be nonnegative and unique.", "ids");
            State = new StoryProgress { mode = mode, phase = StoryPhase.Lobby };
            foreach (int id in ids) State.actors.Add(new StoryActorProgress { id = id });
            UpdateRoles();
        }

        public StoryActorProgress Get(int id) { return State.actors.Find(a => a.id == id); }
        public StoryActorProgress FindActor(int id) { return Get(id); }
        public int ActorCount { get { return State.actors.Count; } }
        public int RoomCapacity { get { return ActorCount <= 2 ? 1 : 2; } }
        public bool AllBedsReady
        {
            get
            {
                return ActorCount > 0 && State.actors.All(a => a.room >= 0 && a.room < 2 &&
                    a.bed >= 0 && a.bed < 2 && a.bedMade) &&
                    State.actors.Select(a => a.room * 2 + a.bed).Distinct().Count() == ActorCount;
            }
        }
        public bool AllActorsExitedRooms { get { return ActorCount > 0 && State.actors.All(a => a.exitedRoom); } }
        public bool AllTasksComplete
        {
            get { return ActorCount > 0 && State.actors.All(a => a.tasks != 0 && (a.completedTasks & a.tasks) == a.tasks); }
        }
        public bool allTasksComplete { get { return AllTasksComplete; } }

        public bool TryAssignBed(int id, int room, int bed)
        {
            var actor = Get(id);
            if (actor == null || room < 0 || room > 1 || bed < 0 || bed > 1 || actor.bed >= 0 || actor.bedMade)
                return false;
            if (State.actors.Any(a => a.id != id && a.room == room && a.bed == bed)) return false;
            if (State.actors.Count(a => a.id != id && a.room == room) >= RoomCapacity) return false;
            actor.room = room;
            actor.bed = bed;
            actor.exitedRoom = false;
            State.revision++;
            return true;
        }

        public bool MarkBedMade(int id, float heldSeconds)
        {
            var actor = Get(id);
            if (actor == null || actor.room < 0 || actor.room > 1 || actor.bed < 0 || actor.bed > 1 ||
                actor.bedMade || float.IsNaN(heldSeconds) || float.IsInfinity(heldSeconds) ||
                heldSeconds < MinimumBedHoldSeconds) return false;
            actor.bedMade = true;
            State.revision++;
            return true;
        }

        /// <summary>Call once at the director's assignment stage. Does not advance any phase.</summary>
        public bool AssignTasks()
        {
            if (tasksAssigned || ActorCount == 0 || State.actors.Any(a => a.tasks != 0)) return false;
            if (State.mode == StoryMode.Solo) State.actors[0].tasks = StoryTasks.All;
            else if (ActorCount == 1) State.actors[0].tasks = Luggage | Drink; // A continued session after a departure.
            else if (ActorCount == 2)
            {
                State.actors[0].tasks = Luggage;
                State.actors[1].tasks = Drink;
            }
            else
            {
                State.actors[0].tasks = Luggage;
                State.actors[1].tasks = Luggage;
                State.actors[2].tasks = Drink;
                if (ActorCount == 4) State.actors[3].tasks = Bathroom;
            }
            tasksAssigned = true;
            State.revision++;
            return true;
        }

        public bool CanCompleteTask(int id, int task)
        {
            var actor = Get(id);
            if (actor == null || !IsSingleTask(task) || (actor.tasks & task) == 0 ||
                (actor.completedTasks & task) != 0 || !actor.atLiving) return false;
            if (task == Luggage) return actor.bagDelivered;
            if (task == Drink) return actor.drinkConsumed && actor.fridgeScared;
            return actor.bathFinished;
        }

        public bool TryCompleteTask(int id, int task)
        {
            if (!CanCompleteTask(id, task)) return false;
            Get(id).completedTasks |= task;
            State.revision++;
            return true;
        }

        /// <summary>
        /// Removes the actor from every barrier/bed query and redistributes all unfinished task types.
        /// Pending work is a bitmask union, never an assignment that overwrites earlier orphaned work.
        /// Physical carried-object ownership is deliberately handled by the Unity director.
        /// </summary>
        public bool RemoveActor(int id)
        {
            var actor = Get(id);
            if (actor == null) return false;
            int unfinished = actor.tasks & ~actor.completedTasks & StoryTasks.All;
            State.actors.Remove(actor);
            foreach (int task in new[] { Luggage, Drink, Bathroom })
            {
                if ((unfinished & task) == 0 || ActorCount == 0) continue;
                var recipient = State.actors.OrderBy(a => CountBits(a.tasks & ~a.completedTasks))
                    .ThenBy(a => CountBits(a.tasks)).ThenBy(a => a.id).First();
                bool alreadyPending = (recipient.tasks & task) != 0 && (recipient.completedTasks & task) == 0;
                recipient.tasks |= task;
                recipient.completedTasks &= ~task;
                if (!alreadyPending)
                {
                    if (task == Luggage) { recipient.bagPicked = actor.bagPicked; recipient.bagDelivered = actor.bagDelivered; }
                    else if (task == Drink) { recipient.drinkConsumed = actor.drinkConsumed; recipient.fridgeScared = actor.fridgeScared; recipient.drinkDialogueDone=actor.drinkDialogueDone; }
                    else {recipient.bathFinished = actor.bathFinished;recipient.bathScared=actor.bathScared;}
                }
                // taskStep/personalLine belong to the active personal presentation; do not reset a
                // different task already in progress. The director chooses its next unfinished task.
            }
            UpdateRoles();
            State.revision++;
            return true;
        }

        static bool IsSingleTask(int task) { return task == Luggage || task == Drink || task == Bathroom; }
        static int CountBits(int mask)
        {
            int count = 0;
            for (int bits = mask & StoryTasks.All; bits != 0; bits &= bits - 1) count++;
            return count;
        }
        void UpdateRoles()
        {
            if (Get(State.driver) == null) State.driver = ActorCount == 0 ? -1 : State.actors[0].id;
            if (Get(State.gateKeeper) == null || (ActorCount > 1 && State.gateKeeper == State.driver))
                State.gateKeeper = ActorCount == 0 ? -1 : State.actors.First(a => ActorCount == 1 || a.id != State.driver).id;
        }
    }
}
