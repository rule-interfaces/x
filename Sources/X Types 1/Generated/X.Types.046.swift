public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendBroadcastChatResponseData: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var timestamp: String

        public init(success: Bool, timestamp: String) {
            self.success = success
            self.timestamp = timestamp
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBroadcastChatMessageResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}
