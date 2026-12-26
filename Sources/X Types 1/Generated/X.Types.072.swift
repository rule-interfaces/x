public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatGroupAdminRequestResponseData: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApproveChatGroupAdminRequestResponseData: Hashable, Sendable, JSON.Coded {
        public var approved: Bool

        public init(approved: Bool) {
            self.approved = approved
        }
    }
}
