# Flutter Desktop State Architecture – Conversation Summary

## Purpose
Design a Flutter-focused, desktop-oriented state management system to:
- Deepen understanding of Flutter internals and Flutter-as-a-library
- Practice system design beyond mobile assumptions
- Support long-lived applications without global state
- Model ownership, lifetime, and disposal explicitly
- Learn by building a custom state management approach

---

## Core Design Principles

### 1. Clear Separation of Responsibilities
- **Widgets**
  - Pure rendering
  - Own only ephemeral UI state (hover, focus, text input)
  - Never own domain state or business logic

- **Stores**
  - Own mutable domain state
  - Provide mutation methods
  - No Flutter imports
  - No direct knowledge of widgets
  - Do not notify widgets directly

- **Selectors**
  - Pull-based semantic projections of store state
  - Define *meaning*, not events
  - Have identity (instance matters)
  - Perform change detection
  - Are store-adjacent, not widget-owned

- **Sessions**
  - Own stores and selectors
  - Define lifetime boundaries
  - Plain Dart objects
  - Long-lived but scoped (hours, not global)
  - Explicit `dispose()`

- **Roots**
  - Flutter widgets that own exactly one session
  - Control session creation and disposal
  - Never create sessions in `build()`

---

## State Categories

### Ephemeral State
- Short-lived, UI-only
- Examples: hover, focus, text editing
- Owned by widgets (`StatefulWidget`)

### Semantic / Persistent State
- Meaningful application state
- Examples: open documents, active document, undo history
- Owned by stores inside sessions

---

## Ownership & Lifetime Hierarchy

AppRoot
└─ AppSession
└─ WindowRoot
└─ WindowSession
└─ WorkspaceRoot
└─ WorkspaceSession
└─ Stores + Selectors


### Invariants
- Each layer owns the one below it
- Disposal flows downward
- No session or store is truly global
- A WorkspaceSession must never outlive its WindowSession

---

## Sessions

### Characteristics
- Plain Dart objects
- No Flutter dependencies
- Own:
  - Stores
  - Selectors
- Explicit lifetime via `dispose()`

### Examples
- AppSession – app-wide services
- WindowSession – window-scoped state (menus, shortcuts, dialogs)
- WorkspaceSession – workspace/document state

---

## Stores

### Responsibilities
- Hold mutable state
- Encapsulate domain logic
- Mutated via explicit methods
- Signal that “state changed” (without semantic meaning)

### Examples
- WorkspaceStore – documents, active document
- UndoStore – undo/redo history

Stores do NOT:
- Know about widgets
- Emit UI-specific notifications

---

## Selectors (Critical Concept)

### What a Selector Is
- A semantic projection of store state
- Pull-based (evaluated when needed)
- Performs change detection
- Has identity (shared instance = shared dependency)

### Key Rules
- Two widgets using the same selector instance update together
- Different selector instances update independently
- Selectors do not know about observers or widgets

Selectors answer questions like:
- “What is the active document?”
- “How many documents are open?”

---

## Observation Model (High-Level)

1. Store mutates state
2. Store signals “state changed”
3. Observation layer:
   - Re-evaluates selectors
   - Compares previous vs next semantic values
   - Notifies only affected dependents
4. Widgets rebuild only when selected meaning changes

This mirrors Flutter’s own Element rebuild logic.

---

## SessionRoot Pattern (Reusable)

### Problem Solved
- Prevents session creation in `build()`
- Avoids `late final` lifecycle bugs
- Centralizes session ownership logic
- Guarantees atomic creation and disposal

### Pattern
- `SessionRoot<T>`
  - Creates session in `initState`
  - Disposes session in `dispose`
  - Passes fully-initialized session to view

Used for:
- WorkspaceRoot
- WindowRoot
- AppRoot

---

## Workspace Implementation (Current State)

- WorkspaceRoot uses `SessionRoot<WorkspaceSession>`
- WorkspaceView:
  - Stateless
  - Receives WorkspaceSession
  - Uses selectors via a SelectorBuilder
- View no longer reads store state directly
- Breaking changes to WorkspaceStore were intentional and correct

---

## Desktop-Specific Considerations

- Long-lived windows (hours or days)
- High-frequency input (keyboard, mouse)
- Stable processes, rare full resets
- Need for non-global but long-lived state
- Window-level concerns live in WindowSession, not AppSession

---

## Key Architectural Decisions Made

- Ephemeral state stays in widgets
- Semantic state lives in stores
- Selectors define UI meaning
- Sessions define lifetime boundaries
- Roots manage session lifecycle
- WindowRoot is a first-class root (not skipped)

---

## Possible Next Steps

Choose one to continue:

1. Selector ownership and lifetime rules
2. Observation layer implementation details
3. Command pattern (Window → Workspace → Store)
4. Undo/redo design (snapshots vs commands)
5. Workspace switching within a window
6. Multi-window support and isolation
7. Cross-store selectors (Workspace + Undo)

---

## Resume Prompt (One Sentence)

> We designed a Flutter desktop architecture using explicit Roots → Sessions → Stores, selector-based semantic observation, a reusable SessionRoot pattern, and window/workspace scoping to avoid global state while supporting long-lived desktop apps.
