public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectChatGroupJoinRequestsResponseData: Hashable, Sendable, JSON.Coded {
        public var rejected: Bool

        public init(rejected: Bool) {
            self.rejected = rejected
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatGroupJoinRequestResponseData: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}
