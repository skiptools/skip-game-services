// Copyright 2026 Skip

#if !SKIP_BRIDGE
#if SKIP
import Foundation

open class GKBasePlayer: NSObject/*, NSCopying */ {

    @available(*, unavailable)
    open var playerID: String? { get { fatalError() } }
}

#endif
#endif
