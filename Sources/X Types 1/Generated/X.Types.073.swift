public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectChatGroupAdminRequestResponseData: Hashable, Sendable, JSON.Coded {
        public var rejected: Bool

        public init(rejected: Bool) {
            self.rejected = rejected
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatGroupAdminSettingsResponseData: Hashable, Sendable, JSON.Coded {
        public var updated: Bool

        public init(updated: Bool) {
            self.updated = updated
        }
    }
}
