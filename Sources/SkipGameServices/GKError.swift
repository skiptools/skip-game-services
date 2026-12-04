// Copyright 2026 Skip

#if !SKIP_BRIDGE
#if SKIP
import Foundation

/// Compact errors for SkipGameKit-style APIs. Use ``init(_:)`` at `throw` sites instead of verbose ``NSError`` literals.
public struct GKError: Error {
    public let message: String

    public init(_ message: String) {
        self.message = message
    }
}

extension GKError: LocalizedError {
    public var errorDescription: String? { message }
}

#endif
#endif
