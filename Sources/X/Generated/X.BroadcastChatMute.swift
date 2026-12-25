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
