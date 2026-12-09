# Brick Clean — easy wins

Status: approved by the owner on 2026-12-09, with every recommended answer accepted (see Decisions). Extended the same day with the owner-approved feature-audit additions (Decisions 5 to 10). Companion to `brick-clean-mvp.md`, which defines the relations R1 to R17 referenced here. Behaviour only; written from platform developer documentation, a format specification and published papers listed under Sources, and for the additions also from the owner-approved feature audit of public store listings, help pages and reviews. No other app was operated or inspected, no app is named, and no algorithm was taken from another implementation.

MUST, SHOULD and MAY are used as in RFC 2119.

## 1. Scope

In scope: the suggestion lists (identical copies, look-alike series, look-alike screen captures, look-alike videos, screen captures, large videos, soft shots), their definitions and tolerances, how groups and suggestions are formed, the suggested best shot, the burst picker, protected and favourite items, compound items, and scans that compute what the lists need.

Out of scope: recognising faces, people, objects, text or scenes; judging aesthetic quality; any automatic removal.

## 2. Principles

1. A list only suggests. Nothing is marked for removal until the user accepts a suggestion, and nothing leaves the library until the user commits the tray (R2).
2. Exact claims are made only when exact: "identical" means equal bytes (R10). Every other list is worded as "may be".
3. A group suggestion always keeps at least one member (R6).
4. Work happens on the device, in the app's own process, while the app is open. Scans can be cancelled and resume without redoing finished items (R11).
5. Inputs are system-decoded previews of at most 256 pixels on the longer side (for videos, previews of single frames) and, for identical copies only, the bytes of originals that are on the device. Full originals are never decoded by the app.
6. Identical copies, screen captures and large videos are free. Look-alike series, look-alike screen captures, look-alike videos, the burst picker and soft shots need the unlock. Without it, `clean.scan.start` and `clean.group.list` return "locked" for the locked kinds only, and the free kinds work in full (R16).
7. What the user protects, and what the system marks favourite, is never suggested remove (R12, B10).

## 3. Workflows

### W1. Scan

1. The user opens the suggestion lists and starts a scan for one or more kinds.
2. The app gathers candidates (B8), then submits each candidate's input. Progress is shown as finished and total counts and can be cancelled.
3. When a kind finishes, its list becomes available. The user can open lists of finished kinds while others are still running.

### W2. Resolve a group

1. A group shows its members with the suggestion: which to keep and which to remove, and why in plain words (same bytes, taken moments apart, softest of the series).
2. The user accepts the suggestion, changes which members to keep, or dismisses the group.
3. Accepting records ordinary keep and remove decisions in a session for that list. The removals join the tray; nothing is removed until the tray is committed.

### W3. Review a single-item list

1. Screen captures, large videos and soft shots are reviewed as a queue in the deck (`review-and-commit.md` W1), ordered as each list specifies.

## 4. Behaviours

### B1. Common rules

1. A list contains only available items (`library-access.md` B4), never hidden or trashed ones.
2. Each list is recomputed from stored fingerprints and metadata when opened. Items synced since the last scan are listed as "not yet scanned" for kinds that need fingerprints.
3. An item may appear in more than one list.
4. A decision already recorded for an item is shown in every list it appears in.
5. A protected item appears in no list and no group. A favourite item appears in no single-item list (screen captures, large videos, soft shots) and, in a group, is always suggested keep (B10).

### B2. Groups and suggestions

1. A group has two or more members. A group that falls to one member (by unavailability or decisions) is closed.
2. A suggestion marks at least one member keep (R6). This MUST hold for every group, including groups where every member is a screen capture, soft or large.
3. Members already decided keep stay keep in the suggestion, and so do favourite members (B10). If the user has already decided remove for every member but one, the suggestion keeps that one.
4. A suggestion is not a decision. Opening, viewing or scrolling a group records nothing.

### B3. Identical copies

1. Two items are identical when their media kind matches and the bytes of every part are equal (R10). For a single-part item, that is the whole file.
2. Candidates are items on the device with a known byte size that is shared by at least one other candidate. Items not on the device are excluded (R8).
3. For each candidate, the platform adapter streams the bytes of each part to the engine in order, in chunks of at most 1 MiB, and the engine computes a content hash over them without holding the file in memory. A chunk out of order or past the size reported for the part ends that item's hashing as undecodable. Items whose hashes are equal are then confirmed equal byte for byte before they are grouped, so a hash collision can never produce a wrong group.
4. Suggestion: keep the member with the earliest capture time; ties keep the one first added to the library; the rest are suggested remove.
5. A file that changes during hashing (size or modification time differs before and after) is recorded as skipped and hashed again in a later scan.

### B4. Look-alike series

1. Two photos are look-alike when they were captured within 120 seconds of each other and their gradient fingerprints differ in at most 10 of 64 bits. A series is a group of photos connected by look-alike pairs, limited to 50 members; a larger connected set is split at its largest time gaps.
2. A gradient fingerprint is computed from the system preview reduced to a small grey grid, recording for each cell whether brightness rises or falls toward its neighbour. It MUST be stable under re-encoding at a lower quality and under resizing, and MUST differ for unrelated images (acceptance checks 1 and 2).
3. Look-alike is a suggestion only (R10). A series is never pre-marked: its suggestion is shown, and decisions are recorded only when the user accepts it.
4. Suggestion: keep the sharpest member by the B6 score; ties keep the earliest. Others are suggested remove. The kept member is labelled as the suggested best shot, and the label says it was chosen for sharpness only. The user can keep any number of members.
5. Videos are grouped by B11, not here.
6. Items with no local preview are excluded and listed as "not yet scanned".
7. Look-alike screen captures: screen captures (B5) are grouped by the same fingerprint distance, at most 10 of 64 bits, with a window of 24 hours instead of 120 seconds, and the same series limit. Their suggestion keeps the most recent member, because a later capture of the same screen usually holds the newer content; ties keep the latest added. Sharpness is not used for them. Screen captures are not mixed into photo series.

### B5. Screen captures

1. An item is a screen capture when the platform marks it as a still screen capture; screen recordings are not included and appear in the large-videos list when large enough. On iOS the platform marks screenshot photos. On Android, where no such mark exists, an item is a screen capture when it sits in the platform's standard screenshots folder; this test reads the folder name only for the test and never stores it.
2. The list is ordered oldest first. It is a single-item list reviewed in the deck; nothing is pre-marked.
3. The list does not need a scan; it is computed from metadata.
4. Screen recordings MAY form their own list, ordered largest first, only on a platform whose public reference documents a mark for them, read without the file name. Neither platform documents one today (`brick-clean-mvp.md` Open questions 2), so the list is not offered and recordings stay in the large-videos list.

### B6. Soft shots

1. A soft shot is a photo whose sharpness score is among the lowest 5% of the user's scanned photos and is also below half the median score of those photos, so a library of uniformly sharp photos yields few or none. The score is a focus measure computed on the system preview: the variance of a second-derivative response over the grey image, normalised for preview size.
2. The score MUST be monotone with blur: a generated image blurred by increasing amounts gets a non-increasing score (acceptance check 4).
3. Screen captures, videos and images with very little texture (almost uniform previews) are excluded, because the score is not meaningful for them.
4. The list is ordered softest first and reviewed in the deck; nothing is pre-marked.
5. The wording says "may be blurry"; the app never claims a photo is out of focus.

### B7. Compound items

A compound item is one thing in the user's eyes but several resources in the library.

| Kind | Where it occurs | Parts |
| --- | --- | --- |
| Paired still and video | iOS | the still and its short video |
| Burst | iOS | all photos sharing one burst key; the platform shows one representative |
| Raw and processed pair | iOS, Android | the raw file and the processed file of one capture |
| Still with embedded video | Android | one file holding a still and an appended video, as defined by the public motion photo format |

1. A compound item takes one decision, appears once in the deck, the tray and a batch, and its size is the sum of its parts' sizes (R9). If any part's size is unknown, the item's size is unknown.
2. On Android, a raw and processed pair is two library entries with the same base name in the same folder captured within one second; the adapter reports them as one compound item. If either entry becomes unavailable, the other is shown alone.
3. A burst is shown by its representative preview with a count of frames. In the deck, the tray and suggestion lists it is one decision, and removing it removes every frame (R9).
4. A still with an embedded video is a single file; it is labelled as such and its size is its file size.
5. For identical copies, a compound item matches another only when both have the same parts and each part's bytes are equal.
6. Burst picker (unlock): from a burst the user MAY open the picker, which shows the burst's frames as one group. The suggestion keeps the sharpest frame by the B6 score, labelled as the suggested best shot; ties keep the representative. Accepting records a decision per frame; frames decided remove join the tray as their own items and are removed in the usual batch, and the burst's remaining frames stay one item. The picker keeps at least one frame (R6). Frame ids are read from the platform when the picker opens and are opaque like any asset id.

### B8. Scans

1. A scan has a set of kinds, a state (running, cancelled, finished) and progress counts.
2. Each candidate's result (fingerprint, hash, score, or "undecodable") is stored as soon as it is computed, with the fingerprint version.
3. Cancelling stops new work; results already stored are kept. Starting a scan again submits only candidates without a stored result for the current fingerprint version (R11). The same holds after the app or engine restarts mid-scan.
4. An input that cannot be decoded is recorded as undecodable for that item and the scan continues. Undecodable items are not retried until their metadata changes.
5. A thumbnail larger than 256 pixels on its longer side, or with pixel data that does not match its stated size, is refused with "too large" or "undecodable" and recorded against the item.
6. A scan never runs in the background or while the app is not in the foreground. Leaving the app pauses it; returning offers to continue.
7. At most one scan runs at a time. Work inside a scan uses a bounded number of items in flight, so memory does not grow with library size.
8. If access is lost mid-scan, the scan stops with "access lost"; stored results are kept.
9. Changing the fingerprint method increments the fingerprint version; results of an older version are ignored and recomputed.

### B9. Large videos

1. A large video is a video whose known size is 100 MB or more, ordered largest first. Videos of unknown size are listed after them, labelled "size unknown".
2. The list is a single-item list reviewed in the deck; nothing is pre-marked.
3. The list does not need a scan; it is computed from metadata.
4. Favourite and protected videos are not listed (B1.5). M7 offers compression from this list (`review-and-commit.md` B12).

### B10. Protected and favourite items

1. A protected item is one the user marked with `clean.protect.set`. The mark lives in the app's store, is never written to the library, and survives syncs while the item exists. If the item becomes unavailable and returns with the same id, its mark returns with it.
2. A favourite item is one the platform marks favourite, read at sync (`library-access.md` B2). The app never changes the platform's favourite mark.
3. Neither is ever suggested remove, in any list or group (R12). A group whose members are all favourite or protected is not shown.
4. Protecting an item that is in the tray returns it to undecided with a notice, because a protected item cannot be removed; to remove it the user first removes the mark.
5. Protecting is free and works with every access state that shows the item.

### B11. Look-alike videos

1. Two videos are look-alike when their durations differ by at most 10% of the longer one and, for each of three sample frames taken at 10%, 50% and 90% of their durations, their gradient fingerprints (B4.2) differ in at most 10 of 64 bits. Series are formed and limited as in B4.1, without a capture-time window.
2. Sample frames are system-decoded previews of at most 256 pixels from videos on the device. Videos not on the device are excluded and listed as "not yet scanned"; no original is fetched (R8).
3. Suggestion: keep the member with the most pixels, then the longest, then the earliest. Others are suggested remove. As with photo series, nothing is pre-marked (R10).
4. Compound items whose parts include a video (paired still and video, still with embedded video) are not in this list; they are photos for B4.

## 5. Commands

| Command | Input | Output | Failures |
| --- | --- | --- | --- |
| `clean.scan.start` | kinds (identical copies, look-alike photos, look-alike screen captures, look-alike videos, soft shots) | scan id, candidate count, progress stream of finished and total counts per kind | locked (locked kinds only), no access, scan already running |
| `clean.scan.submit` | scan, item, and either preview pixels (grey or colour, at most 256 px, with the sample position for a video frame) or the next chunk of one part of an original (at most 1 MiB, with its offset and whether it is the last) | accepted | unknown scan, scan cancelled, undecodable (recorded, not fatal), too large |
| `clean.scan.cancel` | scan | stopped, finished count | unknown scan |
| `clean.group.list` | list kind | groups with members, suggestion and best-shot label, or single items in list order, and the count not yet scanned | locked (locked kinds only), scan not run |
| `clean.burst.open` | session, burst item, and the frame ids read from the platform; frame previews follow through `clean.scan.submit` as for any photo | a group of frames with its suggestion | locked, not a burst, item unavailable |
| `clean.protect.set` | items, protected or not | count changed | unknown item |

## 6. Data (proposal, human-locked)

Fingerprint, group, group member and scan, as listed in `brick-clean-mvp.md` section 7, and the protect mark and favourite flag added there. Fingerprints are keyed by asset, kind and version, so a restart or cancel never loses or duplicates work; look-alike videos add one fingerprint kind per sample position. Burst frames chosen in the picker are recorded as asset records of their own, with the burst key, so they can be decided and batched (proposal, human-locked). No preview pixels are stored.

## 7. Acceptance checks

Run on generated fixture images and a fake library adapter, never on photos from the internet.

1. Similarity: a generated image, its re-encoding at a lower quality, and its copy resized to half size fall in one look-alike series when captured within the window.
2. Separation: a set of unrelated generated images (different shapes and gradients) yields no look-alike series.
3. R10: two files equal in size that differ in one byte are never in one identical group; two equal files always are.
4. Sharpness: a generated image blurred by increasing amounts receives non-increasing scores; the sharpest member of a generated series is the one suggested keep.
5. R6: for every group produced from any fixture library, at least one member is suggested keep, including groups made only of screen captures or soft shots.
6. R8: items the fake marks not on the device receive no content hash and never appear in identical groups.
7. R9: a fixture paired still and video, a burst of five, and a raw and processed pair each appear once, take one decision, and report the summed size of their parts.
8. R11: cancelling a scan halfway and starting it again submits only the unfinished half; the final groups equal those of an uninterrupted scan; the same after an engine restart.
9. Bounded work: during a scan of 50,000 fixture items, the number of items in flight never exceeds the configured bound.
10. R12: with random protect marks and favourite flags on fixture libraries, no protected item is in any list or group, no favourite is in a single-item list, and every favourite group member is suggested keep.
11. R16: with the unlock absent, identical copies, screen captures and large videos return results, and every locked kind returns "locked".
12. Look-alike screen captures: generated screen-like images re-encoded within 24 hours fall in one group whose suggested keep is the most recent; the same images more than 24 hours apart do not.
13. Look-alike videos: a generated video and its re-encoding at lower quality fall in one series; two generated videos with different content or durations differing by more than 10% do not.
14. Burst picker: for a fixture burst of five frames of increasing blur, the picker suggests keeping the sharpest; accepting puts exactly the other four in the tray as separate items, and the burst still shows as one item with one frame.
15. Best shot: in every look-alike photo series, the member labelled best shot is the one suggested keep.

## 8. Decisions

The owner accepted the recommended answers on 2026-12-09.

1. Defaults: look-alike window 120 seconds, distance at most 10 of 64 bits, series limit 50, large video 100 MB or more, soft shots as in B6.1.
2. Screen recordings are not in the screen-capture list (B5.1).
3. A burst is one decision (B7.3).
4. Identical copies are offered on both platforms. On iOS the adapter streams the bytes as in B3.3, or uses a private temporary copy deleted right after hashing (`brick-clean-mvp.md` Decisions 3).

The owner approved the feature-audit additions on 2026-12-09:

5. Identical copies, screen captures and large videos are free; the other lists need the unlock (principle 6). This replaces "the lists need the unlock".
6. Protected and favourite items are never suggested remove (B10).
7. Look-alike screen captures with a 24-hour window, keeping the most recent (B4.7). The window is our own default and MAY be tuned on fixture results.
8. Look-alike videos from three sample frames (B11), replacing the MVP's "videos are not grouped".
9. A best-shot label on the kept member, and a burst picker; the burst remains one decision everywhere else (B4.4, B7.3, B7.6).
10. Screen recordings get a list only where a platform documents their mark (B5.4).

## 9. Sources

| Source | URL | Date read |
| --- | --- | --- |
| Apple: PHAssetMediaSubtype (screenshot, paired still and video) | https://developer.apple.com/documentation/photos/phassetmediasubtype | 2026-12-08 |
| Apple: PHAsset representsBurst | https://developer.apple.com/documentation/photos/phasset/representsburst | 2026-12-08 |
| Apple: PHAsset burstIdentifier | https://developer.apple.com/documentation/photokit/phasset/1624770-burstidentifier | 2026-12-08 |
| Android: Motion Photo format 1.0 | https://developer.android.com/media/platform/motion-photo-format | 2026-12-08 |
| Android: MediaStore.MediaColumns reference | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-08 |
| Android: MediaStore.MediaColumns reference, IS_FAVORITE | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-09 |
| Apple: PHAsset reference, isFavorite | https://developer.apple.com/documentation/photos/phasset | 2026-12-09 |
| Apple: PHAssetMediaSubtype, no screen-recording subtype listed | https://developer.apple.com/documentation/photos/phassetmediasubtype | 2026-12-09 |
| Owner-approved feature audit (public store listings, help pages and published reviews; app names withheld) | owner document | 2026-12-09 |
| Android: Access media files from shared storage | https://developer.android.com/training/data-storage/shared/media | 2026-12-08 |
| Venkatesan, Koon, Jakubowski, Moulin, "Robust image hashing", Proc. ICIP 2000 | https://doi.org/10.1109/ICIP.2000.899541 | 2026-12-08 |
| Zauner, "Implementation and Benchmarking of Perceptual Image Hash Functions", master's thesis, 2010 | thesis, cited for evaluation method only | 2026-12-08 |
| Pech-Pacheco, Cristóbal, Chamorro-Martínez, Fernández-Valdivia, "Diatom autofocusing in brightfield microscopy: a comparative study", Proc. ICPR 2000 | https://doi.org/10.1109/ICPR.2000.903548 | 2026-12-08 |
| Pertuz, Puig, García, "Analysis of focus measure operators for shape-from-focus", Pattern Recognition 46(5), 2013 | https://doi.org/10.1016/j.patcog.2012.11.011 | 2026-12-08 |
