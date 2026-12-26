public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveChatConversationResponseData: Hashable, Sendable, JSON.Coded {
        public var archived: Bool

        public init(archived: Bool) {
            self.archived = archived
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnarchiveChatConversationLegacyResponseData: Hashable, Sendable, JSON.Coded {
        public var archived: Bool

        public init(archived: Bool) {
            self.archived = archived
        }
    }
}
