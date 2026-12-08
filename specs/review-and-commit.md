# Brick Clean — review and commit

Status: draft; the owner accepted every recommended answer to its open questions on 2026-12-09 (see Decisions). Awaiting final approval. Companion to `brick-clean-mvp.md`, which defines the relations R1 to R11 referenced here. Behaviour only; written from platform developer documentation listed under Sources. No other app was operated or inspected.

MUST, SHOULD and MAY are used as in RFC 2119.

## 1. Scope

In scope: review sessions and their queues, the keep, remove and skip decisions, undo, the removal tray, preparing a batch, handing it to the system confirmation, and settling the batch from what the system and the library report.

Out of scope: how suggestion lists are built (`easy-wins.md`), access states (`library-access.md`), and anything after items reach the system trash.

## 2. Principles

1. Deciding is cheap and reversible; removing is deliberate and goes through two confirmations: the user's commit of the tray, then the system's own dialog.
2. The library is the source of truth for what was removed. The app believes an item removed only when the system says so or the library no longer holds it.
3. An interrupted commit (app closed, process killed, device restarted) is recovered on next launch without guessing.

## 3. Workflows

### W1. Review

1. The user starts or resumes a session for a queue (B1).
2. The deck shows the current item with its kind, capture date, size when known, and labels (not on this device, part of a group, compound).
3. The user decides with a gesture or the matching button: keep, remove or skip. A screen-reader user has the same three actions on the item.
4. The deck advances. The tray count and size update.
5. At the end of the queue, the deck shows the end state with the tray summary.

### W2. Undo

1. The user taps undo. The last decision is reversed and its item returns to the deck at its previous position.
2. Undo is available while there is a decision to reverse (B3).

### W3. Tray

1. The tray lists items whose current decision is remove, with total count and known size, and a count of items of unknown size.
2. The user can return any item to keep or to undecided, or open the item.
3. The user commits (W4).

### W4. Commit

1. The user chooses to remove the tray's items. The app states the count, the known size, and that the items go to the system trash, from where the system can still restore them for a time the system decides.
2. The app prepares a batch (B5) and hands its items to the system, which shows its own confirmation.
3. The system returns. The app settles the batch (B6) and shows the result.

## 4. Behaviours

### B1. Sessions and queues

1. A session belongs to one queue kind and filter. Queue kinds: all items newest first, all items oldest first, largest first, one calendar month, and one suggestion list. Filters: photos only, videos only, or both.
2. The queue holds available items in the chosen order that have no current decision in this session. Items decided in an earlier closed session MAY appear again; items with a current keep decision in any open session MUST NOT appear in another open session's queue.
3. A session records its position. Resuming returns to the same position and the same next items, minus items that became unavailable.
4. Starting a session for a queue that is empty returns "empty queue", which the screen shows as an empty state, not an error.
5. A session is closed when the user ends it, or when it has been inactive and its tray is empty after a settled batch. Closing a session keeps its decisions and statistics.
6. At most one session per queue kind and filter is open at a time; starting one that exists resumes it.

### B2. Decisions

1. A decision is keep, remove or skip, recorded for one item in one session with an increasing sequence number.
2. Keep: the user wants the item. It is never in a batch (R1).
3. Remove: the item enters the tray. Nothing happens to the library (R2).
4. Skip: the user defers. The item leaves this session's queue and is never in a batch (R1); it may appear in a later session.
5. Recording a decision for an item that already has one in this session replaces the current decision; the earlier one stays in history for undo.
6. A decision for an item in a pending batch is refused with "item locked in a pending batch" until the batch is settled.
7. A compound item takes one decision for all its parts (R9).

### B3. Undo

1. Undo reverses the most recent decision in the session that is not part of a settled batch, whether it was recorded in the deck, the tray or a group.
2. After undo, the item's decision is exactly what it was before that decision, including "undecided", and the session position is exactly where it was before that decision (R4).
3. Undo is a stack: n undos after n decisions restore the state before those n decisions.
4. Undo cannot cross a settled batch. Items that the system removed cannot be restored by the app; the result screen says they can be restored from the system trash.
5. With nothing to undo, `clean.decision.undo` returns "nothing to undo" and the undo control is disabled.

### B4. Tray

1. The tray is the set of available items whose current decision in the session is remove and which are not in a settled batch.
2. Tray size is the sum of known sizes of its items; items of unknown size are counted separately and never added as zero or as an estimate.
3. An item that becomes unavailable leaves the tray with a notice (R7, `library-access.md` B4).
4. Editing the tray records ordinary decisions, so undo works on tray edits.

### B5. Prepare

1. Preparing a batch takes the tray as it is now and freezes it: every item in it is locked until the batch is settled.
2. A batch contains only items whose current decision is remove (R1). An empty tray returns "empty tray".
3. Only one batch per session may be pending. Preparing another returns "batch already pending".
4. Every supported platform version offers a system trash request (`brick-clean-mvp.md` B1.2).
5. Preparing changes nothing in the library (R2). Only after prepare returns does the app hand the batch's ids to the system.
6. If the platform limits how many items one system request may hold, the app splits the batch into consecutive requests of at most that many items, each with its own system confirmation, and settles the batch once all have returned. The user is told how many confirmations to expect before the first one.

### B6. Settle

After the system returns, the platform adapter reports which of the batch's ids are now gone from the library or in the system trash, by asking the library rather than inferring from the dialog result alone. The app settles the batch with that list and an outcome kind.

| Outcome | Condition | Effect |
| --- | --- | --- |
| All removed | Every id in the batch is gone or trashed. | Each item's result is removed; their decisions become final; statistics add their known sizes. |
| Some removed | Some ids are gone or trashed, others are still present. | Removed items as above. Items still present keep their remove decision and return to the tray, unlocked. Items that became unavailable for another reason are dropped with a notice. |
| Cancelled | The user dismissed the system confirmation and no id is gone. | No decision and no statistic changes (R3). All items return to the tray, unlocked. |
| Failed | The system reported an error and no id is gone. | As cancelled, and the screen shows that removal failed with a reason code. |

1. Space freed by a batch is the sum of known sizes of items whose result is removed (R5). It is never computed from items marked or from the batch's size at preparation.
2. Settling a batch twice returns "already settled" and changes nothing. Settling an unknown batch returns "unknown batch".
3. If the system's answer and the library disagree (for example the dialog was accepted but an item is still present), the library wins.

### B7. Interrupted commit

1. On launch, before showing any session, the app looks for pending batches.
2. For each, it asks the library which of the batch's ids are gone or trashed, then settles the batch as in B6. No system dialog is shown again automatically.
3. If access is now none, denied or restricted, the batch stays pending and its items stay locked; the screen says the commit will be finished when access returns. Nothing is guessed.

### B8. Statistics

1. Statistics are derived from settled batches only: items removed, space freed (known sizes), items of unknown size removed, items kept, items reviewed, per session and in total.
2. Cancelled and failed batches add nothing (R3).
3. Space freed is labelled as moved to the system trash, returning when the system trash is emptied.

## 5. Commands

| Command | Input | Output | Failures |
| --- | --- | --- | --- |
| `clean.session.start` | queue kind, filter | session, first items | empty queue, no access |
| `clean.session.resume` | session | position, next items | not found, closed |
| `clean.decision.record` | session, item, keep or remove or skip | next items, tray count, tray known size, tray unknown-size count | session closed, unknown item, item unavailable, item locked in a pending batch |
| `clean.decision.undo` | session | restored item, its restored decision, restored position | nothing to undo |
| `clean.batch.prepare` | session | batch id, item ids in order, count, known size, number of system requests needed | empty tray, batch already pending |
| `clean.batch.settle` | batch, ids now gone or trashed, outcome kind | per-item results, space freed, dropped items with reasons, updated statistics | unknown batch, already settled |
| `clean.stats.read` | none | totals and per-session figures | none |

## 6. Data (proposal, human-locked)

Session, decision, batch and batch item, as listed in `brick-clean-mvp.md` section 7. A decision row is never deleted while its session is open; undo marks the reversed decision as superseded rather than deleting it, so history and export stay complete.

## 7. Acceptance checks

1. R1: over random sequences of decisions, undos and tray edits on a fixture queue, every prepared batch holds only items whose current decision is remove.
2. R2: the fake library records no change until a batch is handed to its confirmation and accepted.
3. R3: decisions and statistics before prepare equal those after settling as cancelled, and after settling as failed.
4. R4: n decisions followed by n undos restore the previous decision state and position, for every n up to the session length.
5. R5: for all, some, none and failed outcomes, space freed equals the sum of known sizes of the ids the fake reports gone.
6. Some removed: items the fake leaves present are back in the tray, unlocked, with their remove decision.
7. Interrupted commit: killing the engine after prepare and restarting it settles the batch from the fake library's state on launch, with the same result as an uninterrupted settle.
8. A decision on an item in a pending batch is refused, and accepted again after the batch settles.
9. A batch larger than the fake's per-request limit is split into the expected number of requests and settled once.

## 8. Decisions

The owner accepted the recommended answers on 2026-12-09.

1. Skipped items return in a later session of the same queue in their normal queue order.
2. The tray belongs to one session, as specified in B4.
3. Decisions and undo history are stored, so undo works after the app restarts, within the limits of B3.

## 9. Sources

| Source | URL | Date read |
| --- | --- | --- |
| Android: MediaStore API reference, trash requests | https://developer.android.com/reference/android/provider/MediaStore | 2026-12-08 |
| Android: MediaStore.MediaColumns reference, trashed state and expiry | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-08 |
| Android: Access media files from shared storage | https://developer.android.com/training/data-storage/shared/media | 2026-12-08 |
| Apple: PHPhotoLibrary reference, performing changes | https://developer.apple.com/documentation/photos/phphotolibrary | 2026-12-08 |
| Apple: App Store Review Guidelines | https://developer.apple.com/app-store/review/guidelines/ | 2026-12-08 |
