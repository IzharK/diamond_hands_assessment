# Diamond Hands – Stock Watchlist

A Flutter application that lets users manage a personalised stock watchlist with smooth drag-and-drop reordering, built on the BLoC (Business Logic Component) state-management pattern.

---

## Table of Contents

1. [Overview & Design Decisions](#overview--design-decisions)
2. [Project Structure](#project-structure)
3. [BLoC Implementation](#bloc-implementation)
4. [Running the Project](#running-the-project)
5. [Assumptions & Limitations](#assumptions--limitations)

---

## Overview & Design Decisions

### Approach
The goal was to build a production-quality watchlist screen rather than a minimal proof-of-concept.  Key decisions:

| Decision | Rationale |
|---|---|
| **Dark finance theme** | Matches the reference video; high contrast makes price data easy to scan at a glance |
| **ReorderableListView** | Flutter's built-in widget handles all drag physics and accessibility; no third-party drag library needed |
| **In-memory repository** | Keeps the demo self-contained; the `WatchlistRepository` abstraction makes it trivial to swap in a SQLite/network implementation |
| **`part`/`part of` for BLoC files** | Keeps events and states co-located with the BLoC while each living in its own file for readability |
| **Equatable everywhere** | Prevents redundant re-renders |

---

## Project Structure

```
lib/
├── main.dart                          # Entry point; system UI chrome setup
├── app.dart                           # Root widget; wires BlocProvider + MaterialApp
│
├── core/
│   └── theme/
│       └── app_theme.dart             # Centralised dark-theme colours & ThemeData
│
└── features/
    └── watchlist/
        ├── domain/                    # Pure Dart – no Flutter/framework imports
        │   ├── entities/
        │   │   └── stock.dart         # Stock value object (Equatable)
        │   └── repositories/
        │       └── watchlist_repository.dart   # Abstract contract
        │
        ├── data/                      # Framework-aware; talks to data sources
        │   ├── models/
        │   │   └── stock_model.dart   # JSON (de)serialisation; extends Stock
        │   └── repositories/
        │       └── watchlist_repository_impl.dart  # In-memory impl + seed data
        │
        └── presentation/
            ├── bloc/
            │   ├── watchlist_bloc.dart    # Business logic; event → state mapping
            │   ├── watchlist_event.dart   # (part of watchlist_bloc.dart)
            │   └── watchlist_state.dart   # (part of watchlist_bloc.dart)
            │
            ├── pages/
            │   └── watchlist_page.dart   # Screen;
            │   └── edit_watchlist_page.dart # Screen;
            └── widgets/
                └── stock_list_item.dart      # Full stock row card
```

The three-layer split (`domain` / `data` / `presentation`) follows Clean Architecture principles:
- **Domain** knows nothing about Flutter or any framework.
- **Data** knows about serialisation and data sources, but not about widgets.
- **Presentation** knows about Flutter widgets and the BLoC, but not about the database or network.

---

## BLoC Implementation

### Events

| Event | Trigger | Payload |
|---|---|---|
| `LoadWatchlistEvent` | App startup (fired from `DiamondHandsApp.create`) | — |
| `ReorderStocksEvent` | User finishes a drag gesture | `oldIndex`, `newIndex` |
| `RefreshWatchlistEvent` | User taps the ↻ app-bar button | — |

### States

| State | Meaning |
|---|---|
| `WatchlistInitialState` | BLoC created; no data requested yet |
| `WatchlistLoadingState` | Async fetch in progress |
| `WatchlistLoadedState` | Ordered `List<Stock>` ready to display; `isReordering` flag available |
| `WatchlistErrorState` | Repository threw an exception; `message` carries the description |

### Key Implementation Notes
- **Optimistic UI**: `ReorderStocksEvent` immediately emits the reordered state before the async `saveWatchlist` call completes, keeping the animation snappy.
- **Order preservation on refresh**: `RefreshWatchlistEvent` re-fetches fresh market data but re-applies the user's custom ordering rather than resetting it.
- **`ReorderableListView` index correction**: Flutter increments `newIndex` by 1 when an item is moved downward. The BLoC applies `newIndex - 1` in that case, matching the framework's own convention.

---

## Assumptions & Limitations

| Item | Detail |
|---|---|
| **Static data** | Prices and changes are seed values; there is no live market feed |
| **No persistence across restarts** | The in-memory repository resets when the app process is killed; a production version would use Hive or SQLite |
| **No add/remove stock** | The watchlist is fixed at 10 stocks; adding/removing was out of scope for this assessment |
| **Single watchlist** | Only one watchlist is supported; multi-watchlist support would require a new domain concept |
