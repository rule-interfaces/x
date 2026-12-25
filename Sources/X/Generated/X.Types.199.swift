public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BroadcastChatMute: Hashable, Sendable, JSON.Coded {
        public var endAtMs: String?
        public var userId: String?

        public init(endAtMs: String? = nil, userId: String? = nil) {
            self.endAtMs = endAtMs
            self.userId = userId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteChatUserResponseData: Hashable, Sendable, JSON.Coded {
        public var muted: Bool

        public init(muted: Bool) {
            self.muted = muted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteChatUserResponseData: Hashable, Sendable, JSON.Coded {
        public var muted: Bool

        public init(muted: Bool) {
            self.muted = muted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteBroadcastChatUserResponseData: Hashable, Sendable, JSON.Coded {
        public var muted: Bool

        public init(muted: Bool) {
            self.muted = muted
        }
    }
}
