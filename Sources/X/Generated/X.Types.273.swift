public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Community: Hashable, Sendable, JSON.Coded {
        public var access: String?
        public var createdAt: String?
        public var description: String?
        public var id: String?
        public var joinPolicy: String?
        public var memberCount: Int64?
        public var name: String?

        public init(access: String? = nil, createdAt: String? = nil, description: String? = nil, id: String? = nil, joinPolicy: String? = nil, memberCount: Int64? = nil, name: String? = nil) {
            self.access = access
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.joinPolicy = joinPolicy
            self.memberCount = memberCount
            self.name = name
        }
    }
}
