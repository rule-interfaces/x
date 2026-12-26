public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteBroadcastChatUserResponseData: Hashable, Sendable, JSON.Coded {
        public var muted: Bool

        public init(muted: Bool) {
            self.muted = muted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteBroadcastChatUserResponseData: Hashable, Sendable, JSON.Coded {
        public var muted: Bool

        public init(muted: Bool) {
            self.muted = muted
        }
    }
}
