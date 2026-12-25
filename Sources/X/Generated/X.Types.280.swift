public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesByConversationIdResponseData: Hashable, Sendable, JSON.Coded {
        public var dmConversationId: String
        public var dmEventId: String

        public init(dmConversationId: String, dmEventId: String) {
            self.dmConversationId = dmConversationId
            self.dmEventId = dmEventId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDirectMessagesEventsResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LikeComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var delete: X.UnlikeComplianceSchema

        public init(delete: X.UnlikeComplianceSchema) {
            self.delete = delete
        }
    }
}
