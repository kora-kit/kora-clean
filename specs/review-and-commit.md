# Brick Clean — review and commit

Status: approved by the owner on 2026-12-09, with every recommended answer accepted (see Decisions). Extended the same day with the owner-approved feature-audit additions (Decisions 4 to 9). Companion to `brick-clean-mvp.md`, which defines the relations R1 to R17 referenced here. Behaviour only; written from platform developer documentation listed under Sources, and for the additions also from the owner-approved feature audit of public store listings, help pages and reviews. No other app was operated or inspected, and no app is named.

MUST, SHOULD and MAY are used as in RFC 2119.

## 1. Scope

In scope: review sessions and their queues, the keep, remove and skip decisions, grid selection of many items, undo, the removal tray, choosing a batch size, preparing a batch, handing it to the system confirmation, settling the batch from what the system and the library report, review streaks, the home-screen widget, and the M7 conversions.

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

1. A session belongs to one queue kind and filter. Queue kinds: all items newest first, all items oldest first, largest first, one calendar month, this day in earlier years, one album, set aside for later, and one suggestion list. Filters: photos only, videos only, or both.
   - One calendar month: items captured in that month, oldest first. The home screen lists months newest first with the count left to review in each, so the user can work month by month.
   - This day in earlier years: items captured on today's month and day in any earlier year, in the device's current time zone, oldest first. On 29 February the queue holds 29 February items only; on other days it never borrows a neighbouring day. The day is fixed when the session starts, so a session that spans midnight keeps its queue.
   - One album: available items that belong to one system album the user picks, in the album's order. The adapter reads the album list and the album's member ids from the platform when the session starts and when it resumes; the album's name is shown but never stored, and its platform id is stored opaque on the session. If the album no longer exists on resume, the session closes with a notice.
   - Set aside for later: items whose current decision in any session is skip, oldest skip first. Keep or remove here replaces the skip; skip leaves the item set aside.
7. A protected item (`easy-wins.md` B10) is in no queue (R12). Favourites stay in ordinary queues.
2. The queue holds available items in the chosen order that have no current decision in this session. Items decided in an earlier closed session MAY appear again; items with a current keep decision in any open session MUST NOT appear in another open session's queue.
3. A session records its position. Resuming returns to the same position and the same next items, minus items that became unavailable.
4. Starting a session for a queue that is empty returns "empty queue", which the screen shows as an empty state, not an error.
5. A session is closed when the user ends it, or when it has been inactive and its tray is empty after a settled batch. Closing a session keeps its decisions and statistics.
6. At most one session per queue kind and filter is open at a time; starting one that exists resumes it.

### B2. Decisions

1. A decision is keep, remove or skip, recorded for one item in one session with an increasing sequence number.
2. Keep: the user wants the item. It is never in a batch (R1).
3. Remove: the item enters the tray. Nothing happens to the library (R2).
4. Skip: the user sets the item aside. It leaves this session's queue and is never in a batch (R1); it appears in the set-aside queue (B1.1) and may appear in a later session.
5. Recording a decision for an item that already has one in this session replaces the current decision; the earlier one stays in history for undo.
6. A decision for an item in a pending batch is refused with "item locked in a pending batch" until the batch is settled.
7. A compound item takes one decision for all its parts (R9).

### B3. Undo

1. Undo reverses the most recent decision in the session that is not part of a settled batch, whether it was recorded in the deck, the tray or a group.
2. After undo, the item's decision is exactly what it was before that decision, including "undecided", and the session position is exactly where it was before that decision (R4).
3. Undo is a stack: n undos after n decisions restore the state before those n decisions.
4. Undo cannot cross a settled batch. Items that the system removed cannot be restored by the app; the result screen says they can be restored from the system trash.
5. With nothing to undo, `clean.decision.undo` returns "nothing to undo" and the undo control is disabled.
6. A bulk action (B9) is one undo step: one undo reverses every decision the action recorded, and nothing else (R13).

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
7. Batch size: before committing, the user MAY choose a batch size n instead of the whole tray. The batch then holds the first n tray items in tray order (oldest decision first); the other tray items keep their remove decisions, stay in the tray and stay unlocked (R14). The screen shows the count and known size of the chosen batch and of what stays behind. A size of zero or below is refused as invalid; a size above the tray count takes the whole tray. The app SHOULD offer a few round sizes and the whole tray, and MUST NOT preselect more than the whole tray.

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
4. Space returned by conversions (B12) is shown on its own line and included in the total.

### B9. Grid selection

1. Any queue MAY be shown as a grid of previews instead of the deck. The grid shows the same items in the same order.
2. The user selects items by tapping them or by dragging across the grid, which selects every item the drag passes over; dragging back over selected items deselects them. Every selection is also possible without dragging (tap, keyboard, screen-reader actions), and a select-all for the visible queue is offered.
3. With items selected, the user applies keep, remove, skip or protect to all of them at once. Keep, remove and skip record one ordinary decision per item, sharing one action id, so the tray, R1 and statistics treat them as ordinary decisions. Protect uses `easy-wins.md` B10.
4. A bulk action is checked for every item before any is recorded: if one item is locked in a pending batch or unknown, nothing is recorded and the failure names the count of such items. Unavailable items are dropped from the selection with a notice, as in `library-access.md` B4.
5. A bulk action holds at most 1,000 items; a larger selection is refused with "too many items" and the screen says to select fewer.
6. A selection is ephemeral UI state and is not stored. Leaving the grid clears it without recording anything.

### B10. Streaks

1. A review day is a calendar day, in the device's current time zone, on which the user recorded at least one decision that was not later undone.
2. The current streak is the number of consecutive review days ending today, or ending yesterday if today has no decision yet. The longest streak is the longest such run ever.
3. Streaks are derived from decision times; nothing extra is stored. A change of time zone may shift which day a past decision falls on; the figures are recomputed and never shown as lost progress with blame.
4. The app MUST NOT use streaks to pressure the user: no notifications about a streak, no penalty and nothing locked by a streak.

### B11. Home-screen widget

1. The widget shows the current month, how many items captured in it are left to review, and how many were reviewed this month, plus the current streak. Opening it opens the current month's queue.
2. The figures come from `clean.widget.snapshot` and are written for the widget when the app leaves the foreground and after each settled batch. The widget never reads the encrypted store and never shows previews.
3. The snapshot holds those four figures only: no asset id, preview, file name or album name (R17). It is written to the platform's widget-shared storage, the one narrow exception to rule 34 (`brick-clean-mvp.md` Decision 19). The app MUST NOT write anything else there.
4. When the snapshot is older than the current month, the widget shows a neutral "open the app to update" state rather than stale figures.
5. The widget is free and works under every access state; under none, denied or restricted it shows the neutral state.
6. Android ships the widget in M6. The iOS widget is deferred until app signing and an app group shared between the app and the widget are set up; until then the app writes no iOS snapshot.

### B12. Conversions (M7)

Two conversions write a new item and send the original to the system trash. Both use only the platform's own encoder and library APIs; the engine decides, records and settles, and the platform adapter does the media work.

| Kind | Platform | Input | New item |
| --- | --- | --- | --- |
| Video compression | iOS, Android | a video on the device | the same video re-encoded by the system encoder at a smaller size, keeping its duration, orientation, audio and capture time |
| Paired still to still | iOS | a paired still-and-video item on the device | a still photo made from the item's still part only, keeping its capture time |

1. Planning: `clean.conversion.plan` checks that the item is available and on the device, and that it is convertible, then returns an estimated size after conversion. Videos whose estimate is not at least 20% smaller are refused as "not convertible: little to gain". Items not on the device are refused; no original is fetched (R8).
2. The screen states the estimate and that the original will go to the system trash through the usual confirmation. The user confirms or cancels; cancelling records nothing.
3. Writing: the adapter encodes and adds the new item to the library with the platform's own APIs, then reports the new item's platform id and size, or a failure code. Encoding runs off the UI thread, reports progress and can be cancelled; a cancelled or failed conversion leaves no new item (the adapter removes any partial output from the app's private storage) and changes no decision.
4. Recording: `clean.conversion.record` confirms through a fresh library read that the new item exists and is smaller than the original. Only then is the original marked remove in the current session, joining the tray (R15). If the new item is missing or not smaller, the conversion is recorded as failed and the original is untouched.
5. The original leaves the library only through B5 and B6, with the system's own confirmation. If that confirmation is cancelled, both items stay in the library; the new item is never removed by the app.
6. Space returned by a conversion is the original's size minus the new item's size, counted only when the original's batch item result is removed (R5).
7. A protected or favourite original MAY be converted, because the user chose it; the new item is not protected automatically, and the screen offers to protect it.
8. At most one conversion runs at a time. Converting needs free space for the new item; when the platform reports too little, the plan is refused with "not enough space".
9. Paired still to still is not offered on Android, which has no paired items of that kind; a still with an embedded video is not converted in M7.
10. The new item's metadata MUST NOT add a location or caption the original did not have. Whether location and other metadata carry over from the original follows the platform encoder's defaults and MUST be stated on the plan screen.

## 5. Commands

| Command | Input | Output | Failures |
| --- | --- | --- | --- |
| `clean.session.start` | queue kind, filter | session, first items | empty queue, no access |
| `clean.session.resume` | session | position, next items | not found, closed |
| `clean.decision.record` | session, item, keep or remove or skip | next items, tray count, tray known size, tray unknown-size count | session closed, unknown item, item unavailable, item locked in a pending batch |
| `clean.decision.undo` | session | restored item, its restored decision, restored position | nothing to undo |
| `clean.batch.prepare` | session, optional batch size | batch id, item ids in order, count, known size, number of system requests needed, and the count and known size left in the tray | empty tray, batch already pending, invalid batch size |
| `clean.batch.settle` | batch, ids now gone or trashed, outcome kind | per-item results, space freed, dropped items with reasons, updated statistics | unknown batch, already settled |
| `clean.stats.read` | none | totals and per-session figures, current and longest streak, space returned by conversions | none |
| `clean.session.start` (queues) | queue kind (adds this day, album with its member ids, set aside), filter | as above | empty queue, no access, album not found |
| `clean.decision.record_many` | session, items (at most 1,000), keep or remove or skip | action id, tray count, tray known size, tray unknown-size count | session closed, unknown items, items locked in a pending batch, too many items |
| `clean.widget.snapshot` | none | month, left to review this month, reviewed this month, current streak | none |
| `clean.conversion.plan` | item, kind | plan id, estimated size after | unknown item, item unavailable, not on device, not convertible (with reason), not enough space |
| `clean.conversion.record` | plan, new item's platform id and size, or failure code | conversion state, original's decision when written | unknown plan, new item not found, new item not smaller, already recorded |

## 6. Data (proposal, human-locked)

Session, decision, batch and batch item, as listed in `brick-clean-mvp.md` section 7, with the additions listed there: album id and this-day date on the session, action id on the decision, requested size on the batch, and the conversion record. A decision row is never deleted while its session is open; undo marks the reversed decision as superseded rather than deleting it, so history and export stay complete. Grid selections, streaks and widget figures are not stored.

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
10. R13: a bulk action over k items followed by one undo restores every one of the k items to its previous decision and changes no other item; a bulk action containing one item locked in a pending batch records nothing.
11. R14: for a tray of t items and each n from 1 to t + 1, the prepared batch holds min(n, t) items in tray order and the rest keep their decisions, unlocked.
12. This day: for a fixture library spanning several years and a fake clock set to each day of a leap year, the this-day queue holds exactly the items captured on that month and day in earlier years, and none from the current year.
13. Album: an album queue holds only available members of the fixture album; an album deleted between start and resume closes the session with a notice and no error.
14. Set aside: every item skipped in any session appears in the set-aside queue until it is decided keep or remove.
15. Streaks: for generated decision histories with a fake clock, the current and longest streaks equal the lengths of runs of distinct review days, and undone decisions do not count.
16. R15: a conversion whose new item the fake library does not hold, or holds at an equal or larger size, leaves the original undecided; a confirmed one puts the original in the tray; cancelling the system confirmation leaves both items in the library and adds no space.
17. Conversion space: space returned for a settled conversion equals the original's size minus the new item's size, and is zero when the original's batch was cancelled.
18. R17: widget snapshots for fixture libraries contain none of the fixture asset ids or album names.

## 8. Decisions

The owner accepted the recommended answers on 2026-12-09.

1. Skipped items return in a later session of the same queue in their normal queue order.
2. The tray belongs to one session, as specified in B4.
3. Decisions and undo history are stored, so undo works after the app restarts, within the limits of B3.

The owner approved the feature-audit additions on 2026-12-09:

4. This-day, album and set-aside queues join the month queue (B1.1).
5. Grid selection with drag, one undo step per bulk action, at most 1,000 items (B9).
6. Batch size chosen before commit (B5.7).
7. Streaks without notifications or pressure (B10).
8. A home-screen widget fed by a counts-only snapshot (B11); where the snapshot is kept is `brick-clean-mvp.md` Open questions 1.
9. Video compression and paired still to still in M7, free (`brick-clean-mvp.md` Decision 18), using only the system encoder, through the same confirmation (B12). The 20% minimum gain in B12.1 is our own default and MAY be tuned.

## 9. Sources

| Source | URL | Date read |
| --- | --- | --- |
| Android: MediaStore API reference, trash requests | https://developer.android.com/reference/android/provider/MediaStore | 2026-12-08 |
| Android: MediaStore.MediaColumns reference, trashed state and expiry | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-08 |
| Android: Access media files from shared storage | https://developer.android.com/training/data-storage/shared/media | 2026-12-08 |
| Apple: PHPhotoLibrary reference, performing changes | https://developer.apple.com/documentation/photos/phphotolibrary | 2026-12-08 |
| Apple: App Store Review Guidelines | https://developer.apple.com/app-store/review/guidelines/ | 2026-12-08 |
| Apple: PHAssetCollection reference, albums | https://developer.apple.com/documentation/photos/phassetcollection | 2026-12-09 |
| Apple: PHAssetCreationRequest | https://developer.apple.com/documentation/photos/phassetcreationrequest | 2026-12-09 |
| Apple: PHAssetResourceType.pairedVideo | https://developer.apple.com/documentation/photos/phassetresourcetype/pairedvideo | 2026-12-09 |
| Apple: AVFoundation export presets | https://developer.apple.com/documentation/avfoundation/export-presets | 2026-12-09 |
| Android: MediaStore.MediaColumns reference, BUCKET_ID | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-09 |
| Android: Best practices for sharing video (re-encoding) | https://developer.android.com/media/optimize/sharing | 2026-12-09 |
| Android Developers Blog: media processing with Jetpack Media3 Transformer | https://android-developers.googleblog.com/2025/03/media-processing-performance-jetpack-media3-transformer.html | 2026-12-09 |
| Owner-approved feature audit (public store listings, help pages and published reviews; app names withheld) | owner document | 2026-12-09 |
