# Brick Clean MVP — behavioural specification

Status: draft for owner review. Written with the `brick-clean-room-spec` skill. This document describes behaviour only. It contains no code, no algorithm taken from another implementation, and no wording, artwork or names from another product. No other photo-cleaning or library-review app was installed, operated, searched for or inspected to write it. Sources are platform developer documentation, store policy pages and published papers; see Sources.

MUST, SHOULD and MAY are used as in RFC 2119.

This is the umbrella spec. Detailed behaviour lives in companion specs, which win where they are more specific:

| Spec | Covers |
| --- | --- |
| `library-access.md` | Access states, re-selection, library changes during a session, items not on the device, item metadata |
| `review-and-commit.md` | Session state machine, decisions, undo, removal tray, batches and the outcomes of the system confirmation |
| `easy-wins.md` | The five suggestion lists, their definitions and tolerances, groups, compound items, scans |

## 1. Scope

In scope: reviewing the device photo and video library one item at a time with keep, remove and skip; undoing any decision before removal; a removal tray that the user commits explicitly; removal only through the operating system's own confirmation into the system trash; five suggestion lists that gather likely clutter (identical copies, look-alike series, screen captures, large videos, soft shots); statistics of space returned; a versioned JSON export; full and partial library access; a one-time lifetime unlock.

Out of scope: cloud libraries and any network use, editing or compressing media, albums, contacts, app caches or other storage, background or scheduled scans, face, person or content recognition, removal of any item without the user reviewing it, and emptying the system trash.

## 2. Principles

1. Everything works with the network off. The app MUST NOT make a network request in the MVP, and MUST NOT ask the platform to download an original from a cloud service.
2. The photos and videos stay in the system library. The app's encrypted store holds only sessions, decisions, opaque asset identifiers, fingerprints, sizes needed for statistics, and statistics. It MUST NOT store copies of media, thumbnails, file names, locations or captions.
3. Nothing in the library changes until the user commits a batch, and then only through the system's own confirmation (relation R2).
4. Removal moves items to the system trash, from which the user can still restore them through the system. The app MUST say that space returns when the system trash is emptied.
5. Figures shown to the user count only what the system confirmed (relation R5). The app MUST NOT claim space it has not been told was freed.
6. Every operation is a command on the Command Bus, so it can be automated and tested without the UI.
7. Every screen is usable with a screen reader, by switch and keyboard, at double text size, right to left, and in light and dark themes. Every gesture has a visible button with the same effect.
8. One-time lifetime unlock. Reviewing, undoing, committing, statistics and export are never locked. The five suggestion lists need the unlock.

## 3. Jobs

- J1. When I scroll past hundreds of photos I no longer want, I want to judge them one at a time with a single gesture, so that clearing them takes minutes, not an afternoon.
- J2. When my library holds copies, near-repeats, screen captures and huge videos, I want them gathered for me, so that I can act on the obvious clutter first.
- J3. When I change my mind, I want to reverse any choice before anything is removed, so that I am never afraid to go fast.
- J4. When I finish, I want to see how much space I actually got back, so that I know the effort was worth it.
- J5. When I have given the app access to only some photos, I want it to work on those, so that I do not have to hand over my whole library.

## 4. Workflows

### W1. Grant access

1. On first launch, the app explains in plain words what it reads (the list of photos and videos and small previews), what it never does (upload, change without confirmation), and that removal always goes through the system confirmation.
2. The user chooses to continue. The app asks the system for library access at that moment, never earlier.
3. The outcome is one of the access states in `library-access.md`. Every state leads to a usable screen: full access starts a sync; partial access starts a sync of the selected items and shows a banner offering to change the selection; denied or restricted access shows how to change it in system settings, and the export and statistics screens stay reachable.

### W2. Review a queue

1. From the home screen the user picks a queue: everything, newest first, oldest first, largest first, one month, photos only or videos only, or a suggestion list (W5).
2. The app starts or resumes a session for that queue and shows one item at a time, with its kind, capture date, size when known and a label when it is not on the device.
3. The user decides keep, remove or skip, by gesture or by button. The next item appears.
4. The tray count and the total size of items marked for removal update after each decision.
5. The user can undo the last decision at any time (W3). The user can leave and later resume at the same position.
6. When the queue is exhausted, the app shows an end-of-queue state with the tray summary and the choice to open the tray.

### W3. Undo and edit the tray

1. Undo reverses the most recent decision in the session and shows that item again in its previous position.
2. Repeated undo walks back further, one decision at a time, down to the start of the session or the last committed batch.
3. In the tray, the user sees every item marked for removal and can return any of them to keep or to undecided.

### W4. Commit the tray

1. The user opens the tray and chooses to remove the items in it. The app states how many items and how much space, and that they go to the system trash.
2. The app hands the batch to the system, which shows its own confirmation.
3. Outcomes: all removed; some removed; cancelled; failed. Each is described in `review-and-commit.md`. Only items the system reports or the library shows as removed count as removed.
4. The app shows the result: items removed, space that will return when the system trash is emptied, and any items dropped from the batch with the reason.

### W5. Find easy wins

1. With the unlock, the user opens the suggestion lists and starts a scan for one or more kinds. Without the unlock, the lists show what they are and how to unlock; the rest of the app is unaffected.
2. The scan reports progress and can be cancelled. A cancelled or interrupted scan resumes later without redoing finished items.
3. Each list shows its groups or items with a suggestion. The user resolves a group by accepting the suggestion, changing it, or dismissing the group. Accepting records ordinary remove and keep decisions; nothing is removed until W4.

### W6. Statistics and export

1. The statistics screen shows items reviewed, kept and removed, and space returned, in total and per session.
2. The user exports their data as one JSON file to a place they choose. Export is never locked.

### W7. Unlock and restore

1. The unlock screen explains what the unlock adds, its one-time price, and that nothing already free becomes paid.
2. Restoring a previous purchase is always reachable from the unlock screen and from settings.
3. Once granted, the unlock works offline.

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

### B1. Platform floor

1. Review, undo, tray and statistics MUST work on every supported OS version.
2. Removal requires a system trash request with its own confirmation. On Android this exists from Android 11. On an older Android version the commit MUST return the typed failure "removal not supported on this version" and the screen MUST say so; it MUST NOT fall back to a permanent delete.
3. The app MUST NOT request the Android permission that lets an app skip the system confirmation for media changes.

### B2. Unlock

1. Locked features fail closed: without the unlock a suggestion list shows a locked state, never partial or placeholder results.
2. The user's own data never fails closed: decisions, the tray, commit, statistics and export work without the unlock and after a failed purchase check.

### B3. Export

1. Export writes one UTF-8 JSON file with a top-level format name and integer format version, the app version that wrote it, and the time it was written.
2. It contains sessions, decisions, batches with their outcomes, and totals. It contains opaque asset identifiers only: no media, thumbnails, file names, paths, locations or captions.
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
| `clean.batch.prepare` | session | batch id, item ids to hand to the system, item count and known size | empty tray, batch already pending, removal not supported |
| `clean.batch.settle` | batch, ids the system reports removed or the ids the library still holds, outcome kind | items removed, space freed, items dropped with reasons, updated statistics | unknown batch, already settled |
| `clean.scan.start` | kinds of list | scan id and a progress stream | locked, no access, scan already running |
| `clean.scan.submit` | scan, item, thumbnail pixels or a local file reference | accepted | unknown scan, scan cancelled, undecodable (recorded against the item, not fatal), too large |
| `clean.scan.cancel` | scan | stopped, with the count of finished items | unknown scan |
| `clean.group.list` | list kind | groups or items, each with its suggestion | locked, scan not run |
| `clean.stats.read` | none | totals and per-session figures | none |
| `clean.data.export` | target location | file written, with its size | storage full, location not writable |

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

Statistics are derived from batches and batch items; they are not stored separately. Space freed is the sum of batch item sizes whose result is removed.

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
| Scale | A synthetic sync of 50,000 items in pages completes; peak memory during it is within 25% of peak memory during a 5,000-item sync with the same page size, and below the ceiling the owner sets (open question 4). |

## 9. Open questions

1. Minimum Android version: support Android 8 to 10 for review only, with commit refused (B1.2), or set the minimum to Android 11?
2. Hashing input on Android: the plan passes a local file path to Rust, but rule 61 says never follow a path outside the app's own storage, and library files are outside it. Accept a path the platform adapter obtained from the system library as an exception, or have the adapter stream bytes to Rust in bounded chunks instead?
3. Hashing input on iOS: library items have no public file path. Accept writing the locally available original into the app's private temporary storage for hashing and deleting it immediately after, or hash only on Android and use the gradient fingerprint for identical copies on iOS?
4. Memory ceiling for the 50,000-item sync on a reference device (proposal: 64 MB above idle).
5. Byte sizes on iOS are not exposed by a documented API without reading the data. Accept "size unknown" for those items until a scan has read them, with space figures shown as "at least"?
6. Suggestion lists without the unlock: show the item count of each list as a preview, or show nothing until unlocked?
7. Bursts: one decision for the whole burst in the MVP (as R9 implies), or let the user keep one frame and remove the rest, which would make burst members separate items?
8. Screen recordings: include them in the screen-capture list where the platform marks them, or leave them to the large-videos list?
9. Defaults for tolerances in `easy-wins.md`: the look-alike time window, the look-alike distance, the large-video threshold and the soft-shot threshold.
10. Google Play: confirm the broad-access declaration as a library manager, with partial access as the fallback, before M2.

## 10. Sources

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
