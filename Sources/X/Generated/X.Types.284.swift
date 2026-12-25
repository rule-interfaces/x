public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateListsResponseData: Hashable, Sendable, JSON.Coded {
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
    public struct List: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var description: String?
        public var followerCount: Int64?
        public var id: String?
        public var memberCount: Int64?
        public var name: String?
        public var ownerId: String?
        public var `private`: Bool?

        public init(
            createdAt: String? = nil,
            description: String? = nil,
            followerCount: Int64? = nil,
            id: String? = nil,
            memberCount: Int64? = nil,
            name: String? = nil,
            ownerId: String? = nil,
            private: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.followerCount = followerCount
            self.id = id
            self.memberCount = memberCount
            self.name = name
            self.ownerId = ownerId
            self.`private` = `private`
        }
    }
}
