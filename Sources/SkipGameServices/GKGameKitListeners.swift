// Copyright 2026 Skip

#if !SKIP_BRIDGE
#if SKIP
import Foundation

// MARK: - Stub types (signatures only; Play Games does not implement these GameKit features on Android)

open class GKChallenge {}
open class GKGameActivity {}
open class GKInvite {}
open class GKTurnBasedMatch {}

// MARK: - Listener protocols

/// On Android, Play Games Services does not deliver Game Center–style push notifications when another device updates a cloud save (see GameKit’s ``GKSavedGameListener/player(_:didModifySavedGame:)``). Snapshots sync when your app calls the API; to detect remote changes, refresh on resume (e.g. ``GKLocalPlayer/fetchSavedGames()``) and compare ``GKSavedGame/modificationDate`` to your last-seen state. ``fetchSavedGames()`` can return multiple ``GKSavedGame`` entries for the same save name when Play Games reports a conflict (one per branch). Pass those conflicted entries to ``GKLocalPlayer/resolveConflictingSavedGames(_:with:)``; they carry internal state required for ``SnapshotsClient/resolveConflict``. If a nested conflict remains, ``resolveConflictingSavedGames`` returns the saves still in conflict (like GameKit) for another merge pass.
public protocol GKSavedGameListener {}

public extension GKSavedGameListener {
    func player(_ player: GKPlayer, didModifySavedGame savedGame: GKSavedGame) {}

    func player(_ player: GKPlayer, hasConflictingSavedGames savedGames: [GKSavedGame]) {}
}

/// Marker only on Android: GameKit’s challenge / invite / turn-based listener methods are not modeled here because Kotlin cannot represent the overlapping `player(_:…)` overloads from separate protocol extensions. Use ``GKLocalPlayer/register(_:)`` with a type that also conforms to ``GKSavedGameListener`` for saved games.
public protocol GKChallengeListener {}

/// Marker only; see note on ``GKChallengeListener``.
public protocol GKGameActivityListener {}

/// Marker only; see note on ``GKChallengeListener``.
public protocol GKInviteEventListener {}

/// Marker only; see note on ``GKChallengeListener``.
public protocol GKTurnBasedEventListener {}

public protocol GKLocalPlayerListener: GKChallengeListener, GKGameActivityListener, GKInviteEventListener, GKSavedGameListener, GKTurnBasedEventListener {}

#endif
#endif
