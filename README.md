# SyncScroll

Experiments in synchronized scrolling UIs — exploring how to keep two side-by-side panels in scroll sync when their content has different heights.

## Goal

Build a notes-style interface with two adjacent columns:

- **Left panel** — a compact list (titles + short summaries)
- **Right panel** — full content for each item

Both panels scroll together proportionally. When you scroll the left panel to 50%, the right panel also reaches 50% of its scroll range, even though their total scrollable heights differ. The eventual target is a polished Flutter implementation.

---

## Implementations

### HTML Version (`html/`)

The reference implementation. It gets the synchronization fidelity right and is the clearest demonstration of the intended behavior.

**Stack:** Vanilla JS + Express.js backend + PostgreSQL

**How it works:**

Scroll sync is handled with a percentage-based proportional algorithm. When either column scrolls, it calculates what percentage of its total scrollable height it has traveled, then applies that same percentage to the other column:

```js
const scrollPercentage = sourceScrollTop / (source.scrollHeight - source.clientHeight);
target.scrollTop = scrollPercentage * (target.scrollHeight - target.clientHeight);
```

A `scrollSource` guard variable (cleared via `requestAnimationFrame`) prevents the feedback loop when the target column's scroll triggers the listener again.

**Features:**
- Bidirectional sync — either panel can drive scrolling
- Inline editing via `contentEditable` — notes are always editable in the right panel
- Auto-save on blur with a save indicator flash
- Auto-sizing textareas that grow/shrink with content
- Click a left-panel item to focus and scroll the right panel to it
- REST API with PostgreSQL persistence
- `+ New Note` button

**What works well:** The percentage-based math handles variable content heights correctly. It doesn't assume anything about item heights, so it degrades gracefully regardless of content length.

---

### Flutter Version (`flutter/`)

A visually polished prototype — cleaner UI but the scroll synchronization is less faithful to the goal.

**Stack:** Flutter/Dart, mock data (no backend)

**How it works:**

Sync is driven by item-height ratio. Left panel scroll offset is multiplied by the ratio of right item height to left item height:

```dart
final ratio = rightH / leftH;
final rightOffset = leftOffset * ratio;
_rightScrollController.jumpTo(rightOffset.clamp(...));
```

This also updates the selected note based on which item is at the top of the left panel's visible area.

**Features:**
- Resizable divider between panels (drag to resize)
- Collapsible left panel — narrows to colored dots below a threshold width
- Full-text search across title, summary, and body
- Tap right panel to open a full-screen detail view with a hero transition
- Material Design theming

**Current limitation:** The height-ratio approach assumes fixed item heights, which breaks down when content is variable. This is the main gap compared to the HTML version.

---

## Comparison

| | HTML | Flutter |
|---|---|---|
| Sync algorithm | Percentage-based (scroll %) | Height-ratio (pixel math) |
| Handles variable heights | Yes | No (assumes fixed heights) |
| Bidirectional scroll | Yes | Left drives right only |
| Data | PostgreSQL via REST API | Mock data |
| Editing | Inline contentEditable | Read-only (detail modal) |
| Search | No | Yes |
| Collapse sidebar | No | Yes |
| Visual polish | Functional | Higher |

---

## Next Steps

The goal is to get the HTML version's synchronization fidelity into Flutter. The key is porting the percentage-based algorithm — computing each controller's scroll percentage and applying it to the other — rather than relying on fixed item heights. Flutter's `ScrollController` exposes `offset` and `position.maxScrollExtent`, which map directly to the HTML approach.
