# Brick Clean MVP — behavioural specification

Status: approved by the owner on 2026-12-09, with every recommended answer accepted (see Decisions). Extended the same day with the additions the owner approved from the feature audit (Decisions 11 to 17, milestones in section 10). Written with the `brick-clean-room-spec` skill. This document describes behaviour only. It contains no code, no algorithm taken from another implementation, and no wording, artwork or names from another product. No other photo-cleaning or library-review app was installed, operated or inspected to write it. The first version drew only on platform developer documentation, store policy pages and published papers. The additions also draw on the owner-approved feature audit, which read other apps' public store listings, help pages and published reviews, never the apps themselves (owner decision 7 of the audit); no app is named here and nothing is copied from those pages. See Sources.

MUST, SHOULD and MAY are used as in RFC 2119.

This is the umbrella spec. Detailed behaviour lives in companion specs, which win where they are more specific:

| Spec | Covers |
| --- | --- |
| `library-access.md` | Access states, re-selection, library changes during a session, items not on the device, item metadata |
| `review-and-commit.md` | Session state machine, queues, decisions, bulk selection, undo, removal tray, batch size, batches and the outcomes of the system confirmation, streaks, the home-screen widget, and conversions (M7) |
| `easy-wins.md` | The suggestion lists, their definitions and tolerances, groups, compound items, scans, protected and favourite items |

## 1. Scope

In scope: reviewing the device photo and video library one item at a time with keep, remove and skip; queues by month, by this day in earlier years, by one album, and of items set aside for later; selecting many items in a grid; undoing any decision before removal; a removal tray that the user commits explicitly, all at once or in a batch size they choose; removal only through the operating system's own confirmation into the system trash; suggestion lists that gather likely clutter (identical copies, look-alike series including look-alike screen captures and look-alike videos, screen captures, large videos, soft shots); a protect label and the system favourite mark, both keeping items out of every suggestion; statistics of space returned and review streaks; a home-screen widget; a versioned JSON export; full and partial library access; every feature free, with any paid tier deferred (B2); and, from milestone M7, two conversions that write a new item and send the original to the system trash through the same confirmation: compressing a video with the system encoder, and turning a paired still-and-video item into a still photo (iOS only).

Out of scope: cloud libraries and any network use, editing media other than the two M7 conversions (no trimming, speed change, enhancement or filters), creating, renaming or changing albums, contacts, app caches or other storage, background or scheduled scans, face, person, topic or content recognition, maps of photo places, a private vault, removal of any item without the user reviewing it, and emptying the system trash.

## 2. Principles

1. Everything works with the network off. The app MUST NOT make a network request in the MVP, and MUST NOT ask the platform to download an original from a cloud service.
2. The photos and videos stay in the system library. The app's encrypted store holds only sessions, decisions, opaque asset identifiers, fingerprints, sizes needed for statistics, and statistics. It MUST NOT store copies of media, thumbnails, file names, locations or captions.
3. Nothing in the library changes until the user commits a batch, and then only through the system's own confirmation (relation R2).
4. Removal moves items to the system trash, from which the user can still restore them through the system. The app MUST say that space returns when the system trash is emptied.
5. Figures shown to the user count only what the system confirmed (relation R5). The app MUST NOT claim space it has not been told was freed.
6. Every operation is a command on the Command Bus, so it can be automated and tested without the UI.
7. Every screen is usable with a screen reader, by switch and keyboard, at double text size, right to left, and in light and dark themes. Every gesture has a visible button with the same effect.
8. Everything is free: no purchase, daily limit, waiting period, advertisement or account. A paid tier may come much later; until the owner specifies one, nothing is locked (B2).

## 3. Jobs

- J1. When I scroll past hundreds of photos I no longer want, I want to judge them one at a time with a single gesture, so that clearing them takes minutes, not an afternoon.
- J2. When my library holds copies, near-repeats, screen captures and huge videos, I want them gathered for me, so that I can act on the obvious clutter first.
- J3. When I change my mind, I want to reverse any choice before anything is removed, so that I am never afraid to go fast.
- J4. When I finish, I want to see how much space I actually got back, so that I know the effort was worth it.
- J5. When I have given the app access to only some photos, I want it to work on those, so that I do not have to hand over my whole library.
- J6. When some photos matter to me, I want to mark them so the app never suggests removing them, so that a fast clean-up cannot cost me the only copy of something I love.
- J7. When my library feels too big to face, I want to take it a month, a day or an album at a time, and to set hard items aside for later, so that each sitting is short and finishable.
- J8. When a few huge videos fill my phone, I want to shrink them instead of losing them, so that I keep the memory and get the space back.

## 4. Workflows

### W1. Grant access

1. On first launch, the app explains in plain words what it reads (the list of photos and videos and small previews), what it never does (upload, change without confirmation), and that removal always goes through the system confirmation.
2. The user chooses to continue. The app asks the system for library access at that moment, never earlier.
3. The outcome is one of the access states in `library-access.md`. Every state leads to a usable screen: full access starts a sync; partial access starts a sync of the selected items and shows a banner offering to change the selection; denied or restricted access shows how to change it in system settings, and the export and statistics screens stay reachable.

### W2. Review a queue

1. From the home screen the user picks a queue: everything, newest first, oldest first, largest first, one month, this day in earlier years, one album, set aside for later, photos only or videos only, or a suggestion list (W5). Queues are listed in `review-and-commit.md` B1.
2. The app starts or resumes a session for that queue and shows one item at a time, with its kind, capture date, size when known and a label when it is not on the device.
3. The user decides keep, remove or skip, by gesture or by button. The next item appears. Skip sets the item aside for later. The user MAY switch the queue to a grid and select many items at once (`review-and-commit.md` B9).
4. The tray count and the total size of items marked for removal update after each decision.
5. The user can undo the last decision at any time (W3). The user can leave and later resume at the same position.
6. When the queue is exhausted, the app shows an end-of-queue state with the tray summary and the choice to open the tray.

### W3. Undo and edit the tray

1. Undo reverses the most recent decision in the session and shows that item again in its previous position.
2. Repeated undo walks back further, one decision at a time, down to the start of the session or the last committed batch.
3. In the tray, the user sees every item marked for removal and can return any of them to keep or to undecided.

### W4. Commit the tray

1. The user opens the tray and chooses to remove the items in it, either all of them or a batch size they choose (`review-and-commit.md` B5.7). The app states how many items and how much space, and that they go to the system trash.
2. The app hands the batch to the system, which shows its own confirmation.
3. Outcomes: all removed; some removed; cancelled; failed. Each is described in `review-and-commit.md`. Only items the system reports or the library shows as removed count as removed.
4. The app shows the result: items removed, space that will return when the system trash is emptied, and any items dropped from the batch with the reason.

### W5. Find easy wins

1. The user opens the suggestion lists and starts a scan for one or more kinds. Every list is free.
2. The scan reports progress and can be cancelled. A cancelled or interrupted scan resumes later without redoing finished items.
3. Each list shows its groups or items with a suggestion. The user resolves a group by accepting the suggestion, changing it, or dismissing the group. Accepting records ordinary remove and keep decisions; nothing is removed until W4.

### W6. Statistics and export

1. The statistics screen shows items reviewed, kept and removed, and space returned, in total and per session, and the current and longest review streaks (`review-and-commit.md` B10).
2. The user exports their data as one JSON file to a place they choose. Export is never locked.
3. The user MAY add a home-screen widget that shows how many items of the current month are left to review (`review-and-commit.md` B11).

### W8. Protect items

1. From the deck, a group or the grid, the user marks one or many items protected, or removes the mark. Protecting is never locked.
2. Protected items and items the system marks favourite are never suggested for removal (R12). Protected items leave every queue; favourites stay in ordinary queues, where the user can still decide on them.
3. Settings list the protected items, so the user can remove the mark.

### W9. Convert to save space (M7)

1. From a large video, or from a paired still-and-video item on iOS, the user chooses to compress the video or keep only the still.
2. The app states the estimated size after conversion, then writes the new item into the library with the system's own tools.
3. When the new item is confirmed present, the original is marked for removal and joins the tray; it leaves the library only through W4. Detailed in `review-and-commit.md` B12.

### W7. Unlock and restore (deferred)

1. While everything is free, the app ships no unlock screen, purchase or restore flow, and no screen mentions a price or a paid tier.
2. If the owner later adds a paid tier, this workflow and what the tier covers are specified then, as a spec change the owner approves.

## 5. Behaviours

Detailed behaviour is in the companion specs. The relations below are the contract every implementation is tested against; their numbers are referenced by the milestones and MUST NOT be renumbered.

| # | Relation | Detailed in |
| --- | --- | --- |
| R1 | An item decided keep or skip never appears in a removal batch. | `review-and-commit.md` B2, B5 |
| R2 | No library item changes before the user commits a batch, and then only through the system confirmation. | `review-and-commit.md` B5 |
| R3 | Cancelling the system confirmation changes no decision and no statistic. | `review-and-commit.md` B6 |
| R4 | Undo restores exactly the previous decision state and queue position. | `review-and-commit.md` B3 |
| R5 | Space freed equals the summed sizes of items the system confirmed removed, never items merely marked. | `review-and-commit.md` B6, B8 |
| R6 | A group suggestion never marks every member of the group for removal. | `easy-wins.md` B2 |
| R7 | An item that vanished or lost access is dropped from the tray with a notice, and is never an error. | `library-access.md` B4, `review-and-commit.md` B4 |
| R8 | No original is fetched from the network; items not on the device are labelled and excluded from byte hashing. | `library-access.md` B5, `easy-wins.md` B3 |
| R9 | A compound item is one decision, and its size is the sum of its parts. | `easy-wins.md` B7 |
| R10 | Identical means equal bytes; look-alike is a suggestion only. | `easy-wins.md` B3, B4 |
| R11 | Scans survive cancel and restart without redoing finished items. | `easy-wins.md` B8 |
| R12 | A protected item or an item the system marks favourite is never suggested remove, and a protected item appears in no queue. | `easy-wins.md` B10, `review-and-commit.md` B1 |
| R13 | One undo reverses one bulk action exactly, for every item it touched. | `review-and-commit.md` B3, B9 |
| R14 | A batch prepared with a size of n holds at most n items, and the tray items left out are unchanged. | `review-and-commit.md` B5 |
| R15 | A converted item's original enters the tray only after the new item is confirmed present in the library, and leaves the library only through the system confirmation. | `review-and-commit.md` B12 |
| R16 | Every feature works without any purchase, and no command returns "locked". | B2 |
| R17 | The widget and the export never contain an asset identifier, a preview or a file name. | B3, `review-and-commit.md` B11 |

### B1. Platform floor

1. Review, undo, tray and statistics MUST work on every supported OS version.
2. Removal requires a system trash request with its own confirmation. The minimum Android version is Android 11, the first that offers it. The app MUST NOT fall back to a permanent delete.
3. The app MUST NOT request the Android permission that lets an app skip the system confirmation for media changes.

### B2. Free, paid tier deferred

The owner decided on 2026-12-09 that every feature is free, and that a paid tier may come much later (Decision 18).

1. Every feature in this spec and its companions is free: every queue and list, the burst picker, soft shots, conversions, statistics, streaks, the widget and export. No feature checks a purchase or entitlement, and no command returns "locked" (R16).
2. The app MUST NOT impose daily limits, waiting periods, advertisements or an account on any feature.
3. The shared purchase abstraction MAY stay in the code, but no screen or command depends on it, and the app makes no store request.
4. A later paid tier is a spec change the owner approves first. Whatever it covers, the user's own data never fails closed: decisions, the tray, commit, statistics and export keep working without a purchase.

### B3. Export

1. Export writes one UTF-8 JSON file with a top-level format name and integer format version, the app version that wrote it, and the time it was written.
2. It contains sessions, decisions, batches with their outcomes, protect marks, conversions with their sizes and outcomes, and totals. It contains opaque asset identifiers only: no media, thumbnails, file names, paths, locations, captions or album names (R17).
3. Every number in it is finite. A reader of this format MUST refuse a file whose format version is newer than it knows, naming the writing app version.
4. Export MUST NOT be locked behind the unlock and MUST work offline.

### B4. Privacy

1. Logs MUST NOT contain asset identifiers, file names, paths, sizes of individual items, or decision history. Errors are logged by code only.
2. Thumbnails and fingerprint inputs live only in memory for the duration of their use and in no cache readable outside the app.

## 6. Commands

Names follow `clean.<noun>.<verb>`. Inputs and outputs are described, not typed. Every failure is a stable code that the UI handles in an exhaustive switch.

| Command | Input | Output | Failures |
| --- | --- | --- | --- |
| `clean.library.sync` | one page of item metadata, the access level, a sync generation and whether this page is the last | counts of items added, changed and now unavailable | invalid page (too large, duplicate ids, impossible values), stale generation |
| `clean.session.start` | queue kind and filter | session and the first items of its queue | empty queue, no access |
| `clean.session.resume` | session | position and the next items | not found, closed |
| `clean.decision.record` | session, item, keep or remove or skip | next items, tray count and tray size | session closed, unknown item, item unavailable, item locked in a pending batch |
| `clean.decision.undo` | session | the restored item, its previous decision and position | nothing to undo |
| `clean.batch.prepare` | session | batch id, item ids to hand to the system, item count and known size | empty tray, batch already pending |
| `clean.batch.settle` | batch, ids the system reports removed or the ids the library still holds, outcome kind | items removed, space freed, items dropped with reasons, updated statistics | unknown batch, already settled |
| `clean.scan.start` | kinds of list | scan id and a progress stream | no access, scan already running |
| `clean.scan.submit` | scan, item, and either preview pixels or the next chunk of one part of an original with its offset and whether it is the last | accepted | unknown scan, scan cancelled, undecodable (recorded against the item, not fatal), too large |
| `clean.scan.cancel` | scan | stopped, with the count of finished items | unknown scan |
| `clean.group.list` | list kind | groups or items, each with its suggestion | scan not run |
| `clean.stats.read` | none | totals and per-session figures | none |
| `clean.data.export` | target location | file written, with its size | storage full, location not writable |
| `clean.protect.set` | items (at most 1,000) and protected or not | count changed | unknown item |
| `clean.protect.list` | page | protected items | none |
| `clean.decision.record_many` | session, items (at most 1,000), keep or remove or skip | action id, tray count and size | as `clean.decision.record`, checked for every item before any is recorded |
| `clean.widget.snapshot` | none | month, items left to review this month, items reviewed this month, current streak | none |
| `clean.conversion.plan` | item, conversion kind | estimated size after, or not convertible with a reason | unknown item, item unavailable, not on device, not convertible |
| `clean.conversion.record` | plan, new item's platform id and size, or failure code | conversion settled as written, original marked remove in the session | unknown plan, new item not found, new item not smaller, already recorded |

Changed in place: `clean.session.start` takes the new queue kinds (this day, album with the album's member ids, set aside for later); `clean.batch.prepare` takes an optional batch size; `clean.library.sync` pages carry the favourite flag; `clean.stats.read` adds streaks and conversion savings; `clean.scan.start` and `clean.group.list` no longer return "locked". Details are in the companion specs.

## 7. Data (proposal, human-locked)

Only the owner writes schema. This is a proposal at the level of entities, for the owner to lock as numbered migrations. Identifiers are UUIDv7 unless noted. Times are UTC integers.

- Asset record: platform asset id (opaque text, unique), media kind (photo, video), compound kind (single, live pair, burst, raw pair, motion photo), part count, capture time, pixel width and height, duration for video, byte size or unknown, on-device flag, screen-capture flag, burst key (opaque, optional), availability (available, unavailable), last seen sync generation, first seen time. Never a file name, path, location or caption.
- Fingerprint: asset, kind (content hash, gradient fingerprint, sharpness score), value, fingerprint version, computed time, state (done, undecodable, skipped not on device). Unique per asset, kind and version.
- Session: id, queue kind, filter, created time, last active time, position, state (open, closed).
- Decision: session, asset, value (keep, remove, skip), sequence number within the session, recorded time, superseded flag. The latest unsuperseded decision per asset and session is current; history is kept for undo until the session closes.
- Batch: id, session, created time, state (pending, settled), outcome (all removed, some removed, cancelled, failed), settled time.
- Batch item: batch, asset, size at preparation, result (removed, still present, dropped unavailable).
- Group: id, list kind, scan id, created time, state (open, resolved, dismissed); group member: group, asset, suggested (keep or remove), rank.
- Scan: id, kinds, state (running, cancelled, finished), started time, finished count, total count.

- Additions (proposal, human-locked, each a new numbered migration; committed migrations are never edited):
  - Asset record: favourite flag, as the platform reports it at sync.
  - Protect mark: asset, created time. One row per protected asset; removing the mark deletes the row.
  - Session: album platform id (opaque, only for album queues; never the album name), and the this-day month and day for this-day queues.
  - Decision: action id (UUIDv7, optional), shared by every decision of one bulk action so one undo reverses them together.
  - Batch: requested batch size, optional.
  - Burst frame: an asset record of compound kind "burst frame" with the burst's asset id, created only for non-representative frames when the burst picker opens. Its platform id is the frame's own, so it never clashes with the burst's record; the representative never gets a frame record (R9). Decisions, tray and batch items refer to it like any asset (`easy-wins.md` B7.6, B7.7).
  - Conversion: id, kind (video compression, paired still to still), original asset, new asset (once written), original size, new size, estimated size, state (planned, written, failed, settled), failure code, created and settled times.
- Streaks and the widget figures are derived from decision times and are not stored.

Statistics are derived from batches and batch items; they are not stored separately. Space freed is the sum of batch item sizes whose result is removed. For a removed original of a settled conversion, the space returned is its size minus the new item's size (`review-and-commit.md` B12).

## 8. Acceptance checks

Each is a relation, checked through a fake library adapter on generated fixture libraries, not a value we chose.

| Relation | Check |
| --- | --- |
| R1 | For a random sequence of keep, skip, remove and undo over a fixture queue, no prepared batch contains an item whose current decision is keep or skip. |
| R2 | Through the fake adapter, the library is unchanged after any sequence of decisions, undos and tray edits; it changes only after a batch is handed to the fake system confirmation and accepted. |
| R3 | Decisions and statistics read before preparing a batch equal those read after settling it as cancelled. |
| R4 | After any sequence of decisions, n decisions followed by n undos yields the same decision state and position as before the n decisions. |
| R5 | Space freed equals the sum of sizes of the ids the fake confirmation removed, for all, some, none and failed outcomes; items of unknown size are counted apart and never added as zero-or-guess. |
| R6 | For every generated group of two or more members, at least one member is suggested keep. |
| R7 | Removing an item from the fake library, or withdrawing access to it, after it was marked removes it from the tray with a notice and makes no command return an error. |
| R8 | With the fake network-backed items, no request for an original allows the network, and those items never receive a content hash. |
| R9 | A compound fixture item takes one decision; its recorded size is the sum of its part sizes; it appears once in the tray and once in a batch. |
| R10 | Items in an identical group have equal bytes; two files differing in one byte are never in the same identical group; look-alike groups are never pre-marked without the user accepting a suggestion. |
| R11 | Cancelling a scan midway and starting it again submits only items without a finished fingerprint; a restart of the engine between the two gives the same result. |
| Similarity | A fixture image, its re-encoded copy at lower quality and its resized copy fall in one look-alike group; unrelated generated images do not. |
| R12 | Over any fixture library with random protect marks and favourite flags, no list, group suggestion or queue suggests remove for a protected or favourite item, and no queue contains a protected item. |
| R13 | For any bulk action over k items followed by one undo, every one of the k items has exactly its previous decision, and items outside the action are unchanged. |
| R14 | For a tray of t items and every n from 1 to t, the prepared batch holds min(n, t) items in tray order and the other items keep their decisions and stay unlocked. |
| R15 | With the fake library, a conversion whose new item is never confirmed leaves the original's decision unchanged; a confirmed one puts the original in the tray and nothing in the library changes until the batch is accepted. |
| R16 | With no purchase recorded and the store unreachable, every list, the burst picker and both conversions return results, and no command returns "locked". |
| R17 | Export files and widget snapshots of fixture libraries contain none of the fixture asset ids, file names or album names. |
| Scale | A synthetic sync of 50,000 items in pages completes; peak memory during it is within 25% of peak memory during a 5,000-item sync with the same page size, and peak memory above idle stays below 64 MB on the reference device. |

## 9. Decisions

The owner accepted the recommended answer to each open question on 2026-12-09.

1. Minimum Android version: Android 11. Earlier versions are not supported (B1.2).
2. Hashing input: the platform adapter streams an original's bytes to the engine in ordered chunks of at most 1 MiB. No path outside the app's own storage is passed to or opened by the engine, so rule 61 holds without an exception.
3. iOS hashing: the adapter streams the locally available bytes of each part the same way. If the platform cannot stream a part, the adapter MAY write it to the app's private temporary storage, stream it from there, and MUST delete the copy as soon as hashing ends or fails, including on cancel and on the next launch after a crash.
4. Memory ceiling for the 50,000-item sync: 64 MB above idle on the reference device.
5. Byte sizes the platform does not report are "unknown" until a scan has read the item. Space figures that include such items are shown as "at least" the known sum.
6. Superseded by Decision 18: no list is locked.
7. A burst is one decision in the MVP (R9).
8. Screen recordings are not in the screen-capture list; large ones appear in the large-videos list.
9. Tolerance defaults are as proposed in `easy-wins.md`: look-alike window 120 seconds, distance at most 10 of 64 bits, series limit 50, large video 100 MB or more, soft shots as defined in `easy-wins.md` B6.
10. Google Play: the app submits the broad-access declaration as a library manager, and partial access remains the working fallback.

The owner approved the feature audit's recommendations on 2026-12-09. They add:

11. Tier split: identical copies, screen captures and large videos are free; look-alikes, soft shots, look-alike videos and conversions need the unlock. Superseded by Decision 18.
12. No daily limits, waits, advertisements or account (B2.3).
13. The protect label and favourites are kept out of every suggestion (R12).
14. Month, this-day, album and set-aside queues; grid selection; batch size before commit (`review-and-commit.md` B1, B5, B9).
15. Look-alike screen captures, look-alike videos, a labelled best shot and a burst picker (`easy-wins.md` B4, B11, B7).
16. Streaks and a home-screen widget (`review-and-commit.md` B10, B11).
17. A new milestone M7 for video compression and paired still-and-video to still, using only the system encoder, through the same confirmation (`review-and-commit.md` B12). This narrows the earlier "editing or compressing media" exclusion to these two conversions.
18. Everything is free (owner, 2026-12-09: a paid tier possibly much later; for now everything that exists is free). No feature is locked, no purchase flow ships, and a future paid tier needs its own approved spec change (B2, W7).
19. Widget storage, resolved with the recommended answer: the widget runs outside the app and cannot open the encrypted store, so the app writes the four derived figures of `clean.widget.snapshot` (month, items left to review this month, items reviewed this month, current streak) to the platform's widget-shared storage, when it leaves the foreground and after each settled batch. This is a narrow exception to rule 34 for those four counts only: nothing else, and never an identifier, leaves the encrypted store this way (R17). The Android widget ships first; the iOS widget is deferred until app signing and an app group shared with the widget are set up (`review-and-commit.md` B11).
20. Screen recordings: neither platform's public reference documents a mark for screen recordings, and guessing from file or folder names is not allowed (`library-access.md` B2.1). So there is no screen-recordings list in 1.0; recordings keep appearing in the large-videos list when large enough (Decision 8). If a platform later documents such a mark, the list is added as `easy-wins.md` B5.4 describes.
21. Saved-from-messaging queue: left out of 1.0. It would depend on the folder names messaging apps choose, which no platform documents and which the app may not read or store (`library-access.md` B2.1), and it would exist only on Android. It may be reconsidered after 1.0 as its own spec.

## 10. Milestones

Relations stay numbered as above. The additions land in these milestones. M2 to M4 had already landed when the additions were approved, so their additions are follow-up work on those milestones, done before M5 closes.

| Milestone | Original scope | Added scope |
| --- | --- | --- |
| M0 | Specs | These spec updates, with R12 to R17 as testable relations |
| M1 | Scaffold and primitives | None |
| M2 | Access and sync | Favourite flag in sync; protect label and favourites excluded from every suggestion (R12) |
| M3 | Review, undo, tray, commit | This-day, album and set-aside queues (month exists); grid selection with one-step undo (R13); batch size before commit (R14) |
| M4 | Identical copies, screen captures, large videos | No list locked (R16); no screen-recordings list in 1.0 (Decision 20) |
| M5 | Look-alike series, soft shots | Labelled best shot in each series; look-alike screen captures; look-alike videos from three frames each (Android; iOS videos stay "not yet scanned") |
| M6 | Statistics, export; the unlock store is deferred (Decision 18) | Streaks; home-screen widget on Android (iOS widget deferred until signing and an app group exist, Decision 19) |
| M7 (new) | None | Video compression and paired still-and-video to still (iOS), each writing a new item and sending the original through the same system confirmation (R15); native iOS adapters for the burst picker and for look-alike video frames (`easy-wins.md` B7.6, B11.6) |

## 11. Open questions

1. Resolved (Decision 19): widget storage.
2. Resolved (Decision 20): screen recordings.
3. Resolved (Decision 21): saved-from-messaging queue.

No open questions remain.

## 12. Sources

| Source | URL | Date read |
| --- | --- | --- |
| Approved owner plan "Brick apps plan", section B | owner document | 2026-12-08 |
| Android: MediaStore API reference | https://developer.android.com/reference/android/provider/MediaStore | 2026-12-08 |
| Android: MediaStore.MediaColumns reference | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-08 |
| Android: Access media files from shared storage | https://developer.android.com/training/data-storage/shared/media | 2026-12-08 |
| Android: Grant partial access to photos and videos | https://developer.android.com/about/versions/14/changes/partial-photo-video-access | 2026-12-08 |
| Android: Manifest.permission reference | https://developer.android.com/reference/android/Manifest.permission | 2026-12-08 |
| Android: Motion Photo format 1.0 | https://developer.android.com/media/platform/motion-photo-format | 2026-12-08 |
| Google Play: Photo and Video Permissions policy, required actions | https://support.google.com/googleplay/android-developer/answer/15800983 | 2026-12-08 |
| Google Play: Permissions and APIs that access sensitive information | https://support.google.com/googleplay/android-developer/answer/16558241 | 2026-12-08 |
| Apple: Delivering an enhanced privacy experience in your photos app | https://developer.apple.com/documentation/photokit/delivering-an-enhanced-privacy-experience-in-your-photos-app | 2026-12-08 |
| Apple: PHPhotoLibrary reference | https://developer.apple.com/documentation/photos/phphotolibrary | 2026-12-08 |
| Apple: PHAuthorizationStatus.limited | https://developer.apple.com/documentation/photos/phauthorizationstatus/limited | 2026-12-08 |
| Apple: Handle the Limited Photos Library in your app, WWDC20 | https://developer.apple.com/videos/play/wwdc2020/10641/ | 2026-12-08 |
| Apple: PHAssetMediaSubtype | https://developer.apple.com/documentation/photos/phassetmediasubtype | 2026-12-08 |
| Apple: PHAsset representsBurst | https://developer.apple.com/documentation/photos/phasset/representsburst | 2026-12-08 |
| Apple: App Store Review Guidelines | https://developer.apple.com/app-store/review/guidelines/ | 2026-12-08 |
| Venkatesan, Koon, Jakubowski, Moulin, "Robust image hashing", Proc. ICIP 2000 | https://doi.org/10.1109/ICIP.2000.899541 | 2026-12-08 |
| Zauner, "Implementation and Benchmarking of Perceptual Image Hash Functions", master's thesis, 2010 | thesis, cited for evaluation method only | 2026-12-08 |
| Pech-Pacheco, Cristóbal, Chamorro-Martínez, Fernández-Valdivia, "Diatom autofocusing in brightfield microscopy: a comparative study", Proc. ICPR 2000 | https://doi.org/10.1109/ICPR.2000.903548 | 2026-12-08 |
| Pertuz, Puig, García, "Analysis of focus measure operators for shape-from-focus", Pattern Recognition 46(5), 2013 | https://doi.org/10.1016/j.patcog.2012.11.011 | 2026-12-08 |
| Owner-approved feature audit (public store listings, help pages and published reviews of other apps; names withheld under its decision 7) | owner document | 2026-12-09 |
| Android: MediaStore reference, favourite requests | https://developer.android.com/reference/android/provider/MediaStore | 2026-12-09 |
| Android: MediaStore.MediaColumns reference, IS_FAVORITE and BUCKET_ID | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-09 |
| Apple: PHAssetResourceType.pairedVideo | https://developer.apple.com/documentation/photos/phassetresourcetype/pairedvideo | 2026-12-09 |
| Apple: PHAssetCreationRequest | https://developer.apple.com/documentation/photos/phassetcreationrequest | 2026-12-09 |
| Apple: AVFoundation export presets | https://developer.apple.com/documentation/avfoundation/export-presets | 2026-12-09 |
| Android: Best practices for sharing video | https://developer.android.com/media/optimize/sharing | 2026-12-09 |
