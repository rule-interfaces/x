public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBotResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLiveCategoriesResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChatModeratorResponseData: Hashable, Sendable, JSON.Coded {
        public var moderatorUserIds: [String]

        public init(moderatorUserIds: [String]) {
            self.moderatorUserIds = moderatorUserIds
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveChatModeratorResponseData: Hashable, Sendable, JSON.Coded {
        public var moderatorUserIds: [String]

        public init(moderatorUserIds: [String]) {
            self.moderatorUserIds = moderatorUserIds
        }
    }
}
