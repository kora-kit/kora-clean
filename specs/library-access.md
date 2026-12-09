# Brick Clean — library access

Status: approved by the owner on 2026-12-09, with every recommended answer accepted (see Decisions). Companion to `brick-clean-mvp.md`, which defines the relations R1 to R17 referenced here. Extended on 2026-12-09 with the favourite flag and album reading that the owner-approved feature-audit additions need (Decision 3). Behaviour only; written from platform developer documentation and store policy pages listed under Sources. No other app was operated or inspected.

MUST, SHOULD and MAY are used as in RFC 2119.

## 1. Scope

In scope: the states of the app's access to the system photo and video library, how each state is reached and left, the user re-selecting items under partial access, keeping the app's view of the library current, items whose original is not on the device, and the metadata the app reads for each item.

Out of scope: any library other than the system one, cloud services, creating or changing albums, and reading media content beyond what `easy-wins.md` and the M7 conversions need.

## 2. Principles

1. Access is asked for at the moment of use, after a plain explanation, never at launch before the user has seen why.
2. Every access state leads to a usable screen. Statistics, export, settings and the unlock screen are always reachable.
3. Partial access is a first-class mode, not an error. Everything the app does works on the items the user selected.
4. The app reads metadata and small previews. It never downloads an original from a cloud service (R8).
5. The platform asset identifier is opaque. The app never derives meaning from it, never shows it, and never logs it.

## 3. Workflows

### W1. First access

1. The user reaches a screen that needs the library (home, a queue, a scan).
2. If access has never been asked for, the app shows its explanation and a button to continue.
3. The app asks the system. On iOS it asks for read and write access; on Android it asks for the photo and video read permissions, together with the selected-items permission on versions that offer it.
4. The resulting state is recorded and the screen updates. Full or partial access starts a sync (B3).

### W2. Change the selection under partial access

1. Under partial access the home screen shows a banner saying the app sees only some items, with a button to change the selection.
2. The button opens the system's own selection screen. On iOS the app presents it itself, because it suppresses the system's automatic reminder. On Android the app asks for the read permissions again, which shows the system's selection screen.
3. When the user returns, the app syncs. Newly selected items appear; items no longer selected become unavailable (B4).

### W3. Access denied or restricted

1. The screen states that the app cannot see the library and why that matters, without blame.
2. If the platform allows asking again, the app offers to ask. Otherwise it offers to open the app's page in system settings.
3. Statistics, export, settings and the unlock screen stay usable. Past decisions and statistics are kept.

### W4. Access changes while the app is open or in the background

1. When the app returns to the foreground, it reads the current access state before doing anything else.
2. A move to a narrower state (full to partial, any to denied) makes the affected items unavailable at once (B4). A move to a wider state starts a sync.

## 4. Behaviours

### B1. Access states

| State | Meaning | What the user can do |
| --- | --- | --- |
| None | The app has never asked. | Read the explanation and continue to the system request. |
| Denied | The user refused. | Use statistics, export and settings; open system settings or ask again where the platform allows. |
| Partial | The user chose some items. | Everything, on the selected items; change the selection. |
| Full | The app can see the whole library. | Everything. |
| Restricted | A device policy (for example parental controls) prevents access, and the user cannot grant it. | Use statistics, export and settings; read why access is unavailable. No offer to ask again. |

1. The state MUST be read from the platform each time the app comes to the foreground and before each sync. A cached state MUST NOT be trusted across a foreground transition.
2. On Android versions before the selected-items permission exists, the states are none, denied and full.
3. On Android, access granted only to selected items MAY expire on the platform's terms. The app MUST treat a refused read of a previously selected item as that item becoming unavailable (B4), not as an error.
4. Removal needs write access to the item. On iOS the app asks for read and write access in one request; if the platform grants read only, commit is refused with a typed failure that the screen explains.
5. Under partial access on iOS, the system's automatic reminder to change the selection SHOULD be suppressed, and the app MUST offer the selection screen itself (W2).

### B2. Item metadata

For each item the platform adapter reads, without downloading anything:

- platform asset id, opaque;
- media kind: photo or video;
- capture time, or the time it was added when capture time is absent;
- pixel width and height, and duration for videos;
- byte size, when the platform reports it without reading the data; otherwise "unknown";
- whether the original is on the device (B5);
- compound information: whether it is a paired still-and-video item, a burst member and its burst key, a raw-and-processed pair, or a still with an embedded video (`easy-wins.md` B7);
- whether the platform marks it as a screen capture (`easy-wins.md` B5);
- whether the platform marks it as a favourite (`easy-wins.md` B10). On Android this is the media store's favourite flag; on iOS the asset's favourite property. A change of the mark is a "changed" item at the next sync.

1. The app MUST NOT read or store file names, folder names other than as a transient input to the screen-capture test, locations, captions or people.
2. Hidden items and items in the system trash MUST NOT be read or offered for review.
3. Items are read in pages. A page MUST hold no more than 1,000 items. A page with duplicate ids, a negative size or dimension, a duration that is not a finite non-negative number, or more items than the limit is refused whole with "invalid page", and nothing in it is applied.

### B3. Sync

1. A sync reads the library in pages and applies them to the app's store through `clean.library.sync`. Each sync has a generation number that increases by one per sync.
2. A page from an older generation than the one in progress is refused with "stale generation".
3. When the last page of a generation is applied, every item not seen in that generation becomes unavailable (B4).
4. A sync reports items added, changed and now unavailable. "Changed" means any field in B2 differs from the stored value.
5. A sync MUST NOT change any decision. A changed item keeps its decision; if its byte size changed and it is in the tray, the tray size uses the new size.
6. Sync runs when access is first granted, on return to the foreground, after a selection change, and when the platform reports a library change while the app is open. It never runs in the background.
7. Memory used by a sync MUST NOT grow with library size beyond the stored records themselves: pages are applied and released one at a time (acceptance check "Scale" in `brick-clean-mvp.md`).

### B4. Items that vanish or lose access

An item is unavailable when a completed sync did not see it, when the platform reports it deleted, when the user removed it from a partial selection, or when a read of it is refused.

1. An unavailable item MUST NOT appear in any queue, list or group. If it is on screen in the review deck, the deck moves to the next item and shows a short notice.
2. An unavailable item in the tray MUST be dropped from the tray with a notice that says how many items were dropped and why (R7). Its remove decision is kept in history but no longer counts toward the tray.
3. An unavailable item in a group is removed from the group. A group left with one member is closed.
4. None of this is an error. No command returns a failure because an item became unavailable, except `clean.decision.record` on an item that is unavailable at that moment, which returns "item unavailable" so the UI can move on.
5. If the item becomes available again, it returns with its previous decision and its protect mark.

### B6. Albums

1. For the album queue (`review-and-commit.md` B1.1), the adapter lists the system's albums with their names and member counts, read live from the platform. On iOS these are the user's albums and the system's smart albums; on Android they are the media store's buckets, the folders the system groups items by.
2. Album names are shown to the user and never stored, logged or exported. An album's platform id is stored opaque, only on a session that reviews it.
3. Under partial access an album lists only selected items; an album with no selected items is shown with a count of zero, not hidden.
4. The app never creates, renames, reorders or deletes an album, and never adds or removes an item from one.

### B5. Items not on the device

1. An item whose original is held only by a cloud service is labelled "not on this device" wherever it is shown.
2. The app MUST NOT allow the platform to fetch the original or a larger preview from the network (R8). Preview requests are made with network access off; when no local preview exists, a neutral placeholder is shown with the label.
3. Such an item can be reviewed and removed like any other; the system confirmation decides what happens to it.
4. Such an item MUST NOT receive a content hash and MUST NOT appear in the identical-copies list. It MAY appear in other lists only if a local preview exists.
5. Its byte size counts toward space freed only when the platform reported a size for it. The removal result SHOULD say that space for items not on this device may not be freed on this device.

## 5. Commands

| Command | Role here |
| --- | --- |
| `clean.library.sync` | Applies one page of metadata for a generation, with the access level. Output: counts added, changed and now unavailable. Failures: invalid page, stale generation. |
| `clean.session.start` | Returns "no access" when the state is none, denied or restricted. |
| `clean.decision.record` | Returns "item unavailable" for an item that is unavailable now (B4.4). |

## 6. Data (proposal, human-locked)

The asset record in `brick-clean-mvp.md` section 7 holds availability and the last sync generation that saw the item. The access state itself is not stored in the database; it is read from the platform each time (B1.1).

## 7. Acceptance checks

1. For each access state of the fake adapter, the home screen renders a usable screen with statistics and export reachable.
2. Narrowing the fake selection so that a tray item is no longer selected, then syncing, drops it from the tray with a notice and no command fails (R7).
3. A sync of the same library twice reports zero added, changed and unavailable the second time, and changes no decision.
4. Removing an item from the fake library and completing a sync makes it unavailable; adding it back with the same id restores its previous decision.
5. A page with a duplicate id, a negative size, or 1,001 items is refused whole and leaves the store unchanged.
6. For items the fake marks as not on the device, the fake records no request with network allowed and no content hash is computed (R8).

## 8. Decisions

The owner accepted the recommended answers on 2026-12-09.

1. When Android access to previously selected items expires, the items become unavailable with the tray notice of B4.2, and the home screen shows the partial-access banner inviting the user to change the selection (W2).
2. Denied and restricted access share one screen with different wording; only denied offers to ask again or open settings.
3. The favourite mark and album membership are read from the platform; the app never writes them (B2, B6).

## 9. Sources

| Source | URL | Date read |
| --- | --- | --- |
| Apple: Delivering an enhanced privacy experience in your photos app | https://developer.apple.com/documentation/photokit/delivering-an-enhanced-privacy-experience-in-your-photos-app | 2026-12-08 |
| Apple: PHPhotoLibrary reference | https://developer.apple.com/documentation/photos/phphotolibrary | 2026-12-08 |
| Apple: PHAuthorizationStatus.limited | https://developer.apple.com/documentation/photos/phauthorizationstatus/limited | 2026-12-08 |
| Apple: Handle the Limited Photos Library in your app, WWDC20 | https://developer.apple.com/videos/play/wwdc2020/10641/ | 2026-12-08 |
| Android: Grant partial access to photos and videos | https://developer.android.com/about/versions/14/changes/partial-photo-video-access | 2026-12-08 |
| Android: Access media files from shared storage | https://developer.android.com/training/data-storage/shared/media | 2026-12-08 |
| Android: Manifest.permission reference | https://developer.android.com/reference/android/Manifest.permission | 2026-12-08 |
| Android: MediaStore.MediaColumns reference | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-08 |
| Google Play: Photo and Video Permissions policy, required actions | https://support.google.com/googleplay/android-developer/answer/15800983 | 2026-12-08 |
| Android: MediaStore.MediaColumns reference, IS_FAVORITE, BUCKET_ID, BUCKET_DISPLAY_NAME | https://developer.android.com/reference/android/provider/MediaStore.MediaColumns | 2026-12-09 |
| Apple: PHAsset reference, isFavorite | https://developer.apple.com/documentation/photos/phasset | 2026-12-09 |
| Apple: PHAssetCollection reference, albums | https://developer.apple.com/documentation/photos/phassetcollection | 2026-12-09 |
