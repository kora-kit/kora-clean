# Brick Clean — easy wins

Status: draft; the owner accepted every recommended answer to its open questions on 2026-12-09 (see Decisions). Awaiting final approval. Companion to `brick-clean-mvp.md`, which defines the relations R1 to R11 referenced here. Behaviour only; written from platform developer documentation, a format specification and published papers listed under Sources. No other app was operated or inspected, and no algorithm was taken from another implementation.

MUST, SHOULD and MAY are used as in RFC 2119.

## 1. Scope

In scope: the five suggestion lists (identical copies, look-alike series, screen captures, large videos, soft shots), their definitions and tolerances, how groups and suggestions are formed, compound items, and scans that compute what the lists need.

Out of scope: recognising faces, people, objects, text or scenes; judging aesthetic quality; any automatic removal.

## 2. Principles

1. A list only suggests. Nothing is marked for removal until the user accepts a suggestion, and nothing leaves the library until the user commits the tray (R2).
2. Exact claims are made only when exact: "identical" means equal bytes (R10). Every other list is worded as "may be".
3. A group suggestion always keeps at least one member (R6).
4. Work happens on the device, in the app's own process, while the app is open. Scans can be cancelled and resume without redoing finished items (R11).
5. Inputs are system-decoded previews of at most 256 pixels on the longer side and, for identical copies only, the bytes of originals that are on the device. Full originals are never decoded by the app.
6. The lists need the unlock. Without it, `clean.scan.start` and `clean.group.list` return "locked".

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

### B2. Groups and suggestions

1. A group has two or more members. A group that falls to one member (by unavailability or decisions) is closed.
2. A suggestion marks at least one member keep (R6). This MUST hold for every group, including groups where every member is a screen capture, soft or large.
3. Members already decided keep stay keep in the suggestion. If the user has already decided remove for every member but one, the suggestion keeps that one.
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
4. Suggestion: keep the sharpest member by the B6 score; ties keep the earliest. Others are suggested remove. The user can keep any number of members.
5. Videos are not grouped as look-alike in the MVP.
6. Items with no local preview are excluded and listed as "not yet scanned".

### B5. Screen captures

1. An item is a screen capture when the platform marks it as a still screen capture; screen recordings are not included and appear in the large-videos list when large enough. On iOS the platform marks screenshot photos. On Android, where no such mark exists, an item is a screen capture when it sits in the platform's standard screenshots folder; this test reads the folder name only for the test and never stores it.
2. The list is ordered oldest first. It is a single-item list reviewed in the deck; nothing is pre-marked.
3. The list does not need a scan; it is computed from metadata.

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
3. A burst is shown by its representative preview with a count of frames. Removing it removes every frame.
4. A still with an embedded video is a single file; it is labelled as such and its size is its file size.
5. For identical copies, a compound item matches another only when both have the same parts and each part's bytes are equal.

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

## 5. Commands

| Command | Input | Output | Failures |
| --- | --- | --- | --- |
| `clean.scan.start` | kinds | scan id, candidate count, progress stream of finished and total counts per kind | locked, no access, scan already running |
| `clean.scan.submit` | scan, item, and either preview pixels (grey or colour, at most 256 px) or the next chunk of one part of an original (at most 1 MiB, with its offset and whether it is the last) | accepted | unknown scan, scan cancelled, undecodable (recorded, not fatal), too large |
| `clean.scan.cancel` | scan | stopped, finished count | unknown scan |
| `clean.group.list` | list kind | groups with members and suggestion, or single items in list order, and the count not yet scanned | locked, scan not run |

## 6. Data (proposal, human-locked)

Fingerprint, group, group member and scan, as listed in `brick-clean-mvp.md` section 7. Fingerprints are keyed by asset, kind and version, so a restart or cancel never loses or duplicates work. No preview pixels are stored.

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

## 8. Decisions

The owner accepted the recommended answers on 2026-12-09.

1. Defaults: look-alike window 120 seconds, distance at most 10 of 64 bits, series limit 50, large video 100 MB or more, soft shots as in B6.1.
2. Screen recordings are not in the screen-capture list (B5.1).
3. A burst is one decision (B7.3).
4. Identical copies are offered on both platforms. On iOS the adapter streams the bytes as in B3.3, or uses a private temporary copy deleted right after hashing (`brick-clean-mvp.md` Decisions 3).

## 9. Sources

| Source | URL | Date read |
| --- | --- | --- |
| Apple: PHAssetMediaSubtype (screenshot, paired still and video) | https://developer.apple.com/documentation/photos/phassetmediasubtype | 2026-12-08 |
| Apple: PHAsset representsBurst | https://developer.apple.com/documentation/photos/phasset/representsburst | 2026-12-08 |
| Apple: PHAsset burstIdentifier | https://developer.apple.com/documentation/photokit/phasset/1624770-burstidentifier | 2026-12-08 |
| Android: Motion Photo format 1.0 | https://developer.android.com/media/platform/motion-photo-format | 2026-12-08 |
| Android: MediaStore.MediaColumns reference | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-08 |
| Android: Access media files from shared storage | https://developer.android.com/training/data-storage/shared/media | 2026-12-08 |
| Venkatesan, Koon, Jakubowski, Moulin, "Robust image hashing", Proc. ICIP 2000 | https://doi.org/10.1109/ICIP.2000.899541 | 2026-12-08 |
| Zauner, "Implementation and Benchmarking of Perceptual Image Hash Functions", master's thesis, 2010 | thesis, cited for evaluation method only | 2026-12-08 |
| Pech-Pacheco, Cristóbal, Chamorro-Martínez, Fernández-Valdivia, "Diatom autofocusing in brightfield microscopy: a comparative study", Proc. ICPR 2000 | https://doi.org/10.1109/ICPR.2000.903548 | 2026-12-08 |
| Pertuz, Puig, García, "Analysis of focus measure operators for shape-from-focus", Pattern Recognition 46(5), 2013 | https://doi.org/10.1016/j.patcog.2012.11.011 | 2026-12-08 |
